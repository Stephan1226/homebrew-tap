# homebrew-tap

```bash
brew install --cask stephan1226/tap/daily-report
brew install --cask stephan1226/tap/device-preview
brew install --cask stephan1226/tap/jshow
```

| cask | 설명 |
| --- | --- |
| daily-report | 업무 보고서(일지)를 쓰고 서명해서 PDF·docx로 저장하는 맥 앱 |
| device-preview | 웹 페이지를 갤럭시 폴드·아이폰·아이패드 등 여러 기기 화면으로 나란히 띄우고, 한 기기 조작을 모든 기기에 반영하는 맥 앱 |
| [jshow](https://github.com/Stephan1226/jshow) | 화면을 녹화하고 자막을 편집하는 맥 앱. Apple Silicon과 macOS 14 이상이 필요합니다. |

## jshow 설치 및 업데이트

Homebrew는 전체 이름을 지정해 설치할 때 jshow 항목을 자동으로 신뢰할 수 있습니다. 먼저 [설치 스크립트](Casks/jshow.rb)를 확인하고 신뢰한다면 위 명령 중 jshow 항목만 실행하세요. `untrusted tap` 오류가 나면 `brew trust --cask stephan1226/tap/jshow`로 이 앱에만 신뢰를 허용한 뒤 다시 설치하세요.

ZIP으로 직접 설치한 `/Applications/jshow.app`이 있으면 앱을 종료하고 기존 앱 본체를 다른 폴더로 옮긴 뒤 설치하세요. 녹화 파일과 프로젝트는 옮길 필요가 없습니다.

Homebrew로 jshow를 설치했다면 `brew upgrade --cask stephan1226/tap/jshow`로 업데이트하세요.

3.0.1은 빌드할 때 임시 서명(ad hoc)했습니다. Apple Developer ID 서명과 공증을 받지 않아 macOS가 첫 실행을 차단할 수 있습니다. [가상 Mac에서 설치한 뒤 확인한 결과](https://github.com/Stephan1226/homebrew-tap/actions/runs/50195401385)에서도 Gatekeeper가 실행을 거부했습니다. 설치 과정에서 다운로드 격리 속성을 제거하지 않습니다. [공개 소스와 배포 파일](https://github.com/Stephan1226/jshow/releases/tag/v3.0.1)을 확인하고 신뢰하는 경우에만 [Apple의 앱별 열기 안내](https://support.apple.com/ko-kr/guide/mac-help/mh40616/mac)를 따르세요.

`brew uninstall --cask stephan1226/tap/jshow`는 앱을 제거하며 녹화 파일과 프로젝트는 보존합니다.

### jshow 배포 검증

[수동 설치 검사](https://github.com/Stephan1226/homebrew-tap/actions/workflows/jshow-install.yml)에서 검토한 탭 브랜치를 선택하고 해당 커밋의 40자리 SHA를 `expected_sha`에 입력합니다.

- 새로 설치할 때는 `upgrade_from_sha`를 비워 둡니다.
- 기존 버전에서 업데이트하려면 `upgrade_from_sha`에 이전 버전을 배포한 **탭 저장소**의 검토된 커밋 SHA 40자리를 입력합니다. 현재 커밋이 이 커밋을 이력에 포함해야 합니다. 가상 Mac에서 이전 버전을 설치하고 버전과 설치 기록을 확인한 뒤 탭을 새 커밋으로 바꾸고 `brew upgrade --cask stephan1226/tap/jshow`를 실행합니다.

두 버전이 모두 공개되어 있어야 업데이트를 검사할 수 있습니다. 첫 배포인 3.0.0에서 이후 버전으로 올릴 때는 이전 탭 커밋 [`ab882e75a3b104fec2c5eeaf35b2abe86108da12`](https://github.com/Stephan1226/homebrew-tap/commit/ab882e75a3b104fec2c5eeaf35b2abe86108da12)을 사용할 수 있습니다.

두 경우 모두 별도 macOS VM에서 최종 버전, 체크섬, 코드 서명, 다운로드 격리 속성, 소스 태그와 제거 결과를 확인합니다. Gatekeeper 판정은 실행 결과에 별도로 표시합니다. 앱을 열거나 macOS의 실행 승인 설정을 바꾸지 않습니다.
