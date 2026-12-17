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

이미 이 탭을 사용 중이면 `brew upgrade --cask stephan1226/tap/jshow`로 업데이트하세요.

3.0.0은 빌드할 때 임시 서명(ad hoc)했습니다. Apple 공증을 받지 않아 macOS에서 처음 열 때 차단될 수 있습니다. 설치 과정에서 다운로드 격리 속성을 제거하지 않습니다. [공개 소스와 배포 파일](https://github.com/Stephan1226/jshow/releases/tag/v3.0.0)을 확인하고 신뢰하는 경우에만 [Apple의 앱별 열기 안내](https://support.apple.com/guide/mac-help/open-a-mac-app-from-an-unidentified-developer-mh40616/mac)를 따르세요.

`brew uninstall --cask stephan1226/tap/jshow`는 앱을 제거하며 녹화 파일과 프로젝트는 보존합니다.

### jshow 배포 검증

[설치 검사](https://github.com/Stephan1226/homebrew-tap/actions/workflows/jshow-install.yml)는 기본 브랜치에 워크플로가 처음 등록된 후 사용할 수 있습니다. 수동으로 실행할 때 검토한 탭 브랜치와 그 커밋의 40자리 SHA를 지정합니다. 별도 macOS VM에서 공개 ZIP을 설치하고 버전, 체크섬, 코드 서명, 다운로드 격리 속성, 소스 태그와 제거 결과를 확인합니다. 실행 결과에 Gatekeeper 판정을 따로 표시합니다. 설치 검사에서 앱을 열거나 macOS의 실행 승인 설정을 바꾸는 작업은 없습니다.
