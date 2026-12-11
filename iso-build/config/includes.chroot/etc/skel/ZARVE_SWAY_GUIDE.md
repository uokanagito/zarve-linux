# Zarve Linux Sway Edition 단축키 및 화면 분할 가이드

* 참고: `Mod` 키는 기본적으로 `Super(Win)` 키입니다.

## 1. 화면 쪼개기 (Split) & 레이아웃 전환
- `Mod + b` : 가로 분할 (다음 여는 창을 오른쪽에 배치)
- `Mod + v` : 세로 분할 (다음 여는 창을 아래쪽에 배치)
- `Mod + e` : 기본 분할 방향 토글 (가로 <-> 세로)
- `Mod + w` : 탭(Tabbed) 모드 전환
- `Mod + s` : 스태킹(Stacking) 모드 전환
- `Mod + f` : 전체 화면 (Fullscreen) 토글
- `Mod + Shift + Space` : 플로팅(Floating) 창 전환

## 2. 포커스 이동 & 창 위치 바꾸기
- `Mod + 방향키` (또는 `h/j/k/l`) : 포커스 이동
- `Mod + Shift + 방향키` (또는 `h/j/k/l`) : 창 위치 이동
- `Mod + a` : 부모/자식 분할 컨테이너 전체 선택

## 3. 작업 공간 (Workspace) 전환
- `Mod + 1 ~ 0` : 작업 공간 이동
- `Mod + Shift + 1 ~ 0` : 현재 창을 지정한 작업 공간으로 이동

## 4. 창 크기 조절 (Resize 모드)
- `Mod + r` : 크기 조절 모드 진입
- `방향키` (또는 `h/j/k/l`) : 경계선 늘리기/줄이기
- `Enter` 또는 `Esc` : 크기 조절 모드 종료

## 5. 필수 시스템 단축키
- `Mod + Enter` : 터미널(foot) 열기
- `Mod + D` : 앱 런처(wofi) 열기
- `Mod + Shift + q` : 현재 창 닫기
- `Mod + Shift + c` : Sway 설정(~/.config/sway/config) 즉시 재적용
- `Mod + Shift + e` : Sway 세션 종료(로그아웃)
