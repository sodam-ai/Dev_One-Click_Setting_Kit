# icon16/32/48/64/256.png 다섯 장을 담아 devkit.ico 와 devkit_ico.b64 (embed.py 가 bat 끝 ::IC: 줄로 넣는 글자) 를 만든다.
# 사용: python -I -X utf8 tools/dashboard/make_ico.py   그다음 embed.py 실행
import base64
import os
import struct
from pathlib import Path

HERE = os.path.dirname(os.path.abspath(__file__))
SIZES = (16, 32, 48, 64, 256)
pngs = [Path(HERE, f"icon{s}.png").read_bytes() for s in SIZES]
for s, p in zip(SIZES, pngs):
    assert p[:8] == b"\x89PNG\r\n\x1a\n", f"icon{s}.png is not a PNG"
    assert struct.unpack(">II", p[16:24]) == (s, s), f"icon{s}.png must be {s}x{s}"
off = 6 + 16 * len(pngs)
entries = b""
for s, p in zip(SIZES, pngs):
    entries += struct.pack("<BBBBHHII", s % 256, s % 256, 0, 0, 1, 32, len(p), off)  # 256 은 0 으로 적는 것이 .ico 규칙
    off += len(p)
ico = struct.pack("<HHH", 0, 1, len(pngs)) + entries + b"".join(pngs)
Path(HERE, "devkit.ico").write_bytes(ico)
Path(HERE, "devkit_ico.b64").write_bytes(base64.b64encode(ico))
print("devkit.ico", len(ico), "bytes,", len(pngs), "images")
