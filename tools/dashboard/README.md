# 설치 창(대시보드) 원본 소스

사용하시는 분은 이 폴더가 필요 없습니다. 배포하는 것은 `dev-one-click-setting-kit.bat` 하나이고,
설치 창의 화면 · 서버 · 바탕화면 아이콘은 그 파일 맨 끝의 `::HT:` · `::DB:` · `::IC:` 줄에 이미 들어 있습니다.
이 폴더는 그 줄들을 고쳐서 다시 넣을 때 쓰는 원본입니다.

| 파일 | 내용 | bat 에 들어가는 곳 |
|---|---|---|
| `dashboard.html` | 설치 창 화면 | `::HT:` |
| `dash_server.ps1` | 이 PC 안(127.0.0.1)에서만 도는 작은 서버 | `::DB:` |
| `icon_mark.svg` | 아이콘 원본 그림 | - |
| `icon16.png` ~ `icon256.png` | 위 그림을 브라우저(Edge · Chrome) 캔버스로 16 · 32 · 48 · 64 · 256 크기로 그린 것 | - |
| `make_ico.py` | PNG 다섯 장으로 `devkit.ico` · `devkit_ico.b64` 를 만듦 | - |
| `devkit.ico` · `devkit_ico.b64` | 아이콘 파일과 그 글자판(base64) | `::IC:` |
| `embed.py` | 위 원본들을 bat 끝에 다시 넣음 | - |

## 고치는 순서

1. `dashboard.html` 또는 `dash_server.ps1` 을 고칩니다. 아이콘을 바꿀 때는 PNG 다섯 장을 다시 그린 뒤 `python -I -X utf8 tools/dashboard/make_ico.py`
2. `python -I -X utf8 tools/dashboard/embed.py` — 여러 번 돌려도 결과가 같고, 바뀐 게 없으면 bat 을 다시 쓰지 않습니다.
3. 시험으로 확인한 뒤 커밋합니다.

## 꼭 지킬 것

- bat 은 **CP949 + CRLF** 입니다. `embed.py` 가 지켜 주니, bat 끝의 내장 줄을 메모장 등으로 직접 고치지 마세요.
- 내장 줄은 **영문자 코드만** 들어가야 합니다(한글이 든 긴 줄이 있으면 cmd 가 멈춤). `embed.py` 가 화면의 한글을 코드로 바꾸고 검사합니다. 단, `<style>` 안과 `dash_server.ps1` 에는 한글을 쓰지 마세요(서버의 한글 문자열은 base64 로 넣음).
- 시험을 돌리는 도중에는 `embed.py` 를 실행하지 마세요(시험이 쓰는 bat 이 중간에 바뀜).
- 시험 도구(가짜 winget · 가짜 Edge 등)는 아직 이 저장소에 없습니다.
