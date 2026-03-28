# 임베디드 빌드 및 자동 배포 시스템 사용 가이드

본 프로젝트는 `Makefile`을 사용하여 빌드와 동시에 실행 파일을 타겟 보드로 자동 전송(`scp`)하는 방법을 보여주는 mock 프로젝트입니다.

## 1. 주요 파일 설명
- `main.c`: 실행 가능한 바이너리를 생성하기 위한 소스 코드.
- `Makefile`: 빌드 및 자동 배포를 수행하는 설정 파일.

## 2. 사용 방법

### (1) Makefile 수정
`Makefile` 상단의 타겟 장비 정보를 사용하시는 환경에 맞게 수정하세요.
```makefile
REMOTE_IP = 192.168.0.10     # 타겟 보드 IP
REMOTE_USER = root           # 타겟 보드 계정
REMOTE_PATH = /home/root/    # 전송할 경로
```

### (2) 빌드 및 전송
터미널에서 `make` 명령어를 실행하면 빌드 완료 후 자동으로 전송 단계가 시작됩니다.
```bash
make
```

### (3) 파일 정리
생성된 바이너리와 오브젝트 파일을 삭제하려면 다음 명령어를 실행합니다.
```bash
make clean
```

## 3. 비밀번호 입력 없이 전송하기 (SSH Key 등록)
매번 비밀번호를 입력하지 않으려면 PC의 공개키를 타겟 보드에 등록해두어야 합니다.

1. **PC에서 키 생성 (이미 있다면 건너뛰기):**
   ```bash
   ssh-keygen -t rsa
   ```
2. **타겟 보드에 공개키 복사:**
   ```bash
   ssh-copy-id root@192.168.0.10
   ```
   (이후에는 `make` 명령 시 비밀번호를 묻지 않고 바로 전송됩니다.)

## 4. 응용 팁 (전송 후 실행 권한 부여)
`Makefile`의 `deploy` 타겟 아래에 `ssh` 명령어를 추가하면 전송 후 원격에서 실행 권한을 주거나 프로그램을 재실행할 수 있습니다.
```makefile
deploy: $(TARGET)
	scp $(TARGET) $(REMOTE_USER)@$(REMOTE_IP):$(REMOTE_PATH)
	ssh $(REMOTE_USER)@$(REMOTE_IP) "chmod +x $(REMOTE_PATH)/$(TARGET)"
```
