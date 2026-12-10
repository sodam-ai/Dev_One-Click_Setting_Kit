# bat 맨 끝의 ::DB: (서버) / ::HT: (화면) / ::IC: (아이콘) 블록을 dash_server.ps1 / dashboard.html / devkit_ico.b64 로 다시 만든다.
# 사용: python -I -X utf8 tools/dashboard/embed.py   (여러 번 돌려도 같은 결과, 바뀐 게 없으면 bat 을 다시 쓰지 않음)
import hashlib
import os
from pathlib import Path

HERE = os.path.dirname(os.path.abspath(__file__)) + os.sep
BAT = os.path.normpath(os.path.join(HERE, "..", "..", "dev-one-click-setting-kit.bat"))
raw = Path(BAT).read_bytes()
text = raw.decode("cp949")
lines = text.split("\r\n")
if lines and lines[-1] == "":
    lines.pop()
keep = [l for l in lines if not l.startswith(("::DB:", "::HT:", "::IC:", ":: [대시보드 내장 코드]"))]
while keep and keep[-1] == "":
    keep.pop()
srv = Path(HERE + "dash_server.ps1").read_text(encoding="utf-8").replace("\r\n", "\n").rstrip("\n").split("\n")
pg = Path(HERE + "dashboard.html").read_text(encoding="utf-8").replace("\r\n", "\n").rstrip("\n").split("\n")
BS = chr(92)


def to_ascii_page(html):
    """cmd 는 한글(2바이트 글자)이 든 512바이트 넘는 줄이 있으면 goto 의 label 탐색이 멈춘다(실측).
    그래서 내장 화면은 순수 ASCII 로 넣는다. script 안은 백슬래시u숫자, 그 밖(본문)은 &#x숫자; 로 바꾼다. 브라우저가 풀어서 보여 주므로 화면은 같다."""
    def js(m):
        out = []
        for c in m:
            cp = ord(c)
            if cp < 128:
                out.append(c)
            elif cp > 0xFFFF:
                cp -= 0x10000
                out.append(f"{BS}u{0xD800 + (cp >> 10):04x}{BS}u{0xDC00 + (cp & 0x3FF):04x}")
            else:
                out.append(f"{BS}u{cp:04x}")
        return "".join(out)

    def ht(m):
        return "".join(c if ord(c) < 128 else f"&#x{ord(c):x};" for c in m)
    a = html.find("<script")
    b = html.rfind("</script>")
    assert 0 <= a < b, "script block not found"
    head, mid, tail = html[:a], html[a:b], html[b:]
    st0, st1 = head.find("<style"), head.find("</style>")
    assert 0 <= st0 < st1, "style block not found"
    assert all(ord(c) < 128 for c in head[st0:st1]), "non-ASCII inside <style>"
    return ht(head) + js(mid) + ht(tail)


pg = to_ascii_page("\n".join(pg)).split("\n")
b64 = Path(HERE + "devkit_ico.b64").read_text(encoding="ascii").strip()
ic = [b64[i:i + 1000] for i in range(0, len(b64), 1000)]
assert ic and all(all(c.isalnum() or c in "+/=" for c in l) for l in ic), "icon data must be base64"
assert all(all(ord(c) < 128 for c in l) for l in srv + pg + ic), "embedded blocks must be pure ASCII"
assert all(len(l) < 1500 for l in srv + pg + ic), "line too long"
assert not any(l.rstrip().endswith("^") for l in srv), "server line ends with ^"
out = keep + [
    "",
    ":: [대시보드 내장 코드] 아래 ::DB: 줄은 화면 서버, ::HT: 줄은 화면 모양, ::IC: 줄은 바탕화면 아이콘 그림입니다. 실행되지 않는 줄이며 위 DASH_TRY 와 서버가 읽어 갑니다. 직접 고치지 마세요.",
] + ["::DB:" + l for l in srv] + ["::HT:" + l for l in pg] + ["::IC:" + l for l in ic]
data = ("\r\n".join(out) + "\r\n").encode("cp949")
assert data.count(b"\n") == data.count(b"\r\n") and b"\r\r" not in data
if data == raw:
    print("no change; bat left as is", hashlib.sha256(data).hexdigest()[:16])
    raise SystemExit(0)
tmp = BAT + ".tmp"
Path(tmp).write_bytes(data)
os.replace(tmp, BAT)
print("embedded: server", len(srv), "lines, page", len(pg), "lines, icon", len(ic), "lines; bat", len(raw), "->", len(data), hashlib.sha256(data).hexdigest()[:16])
