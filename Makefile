# --- 빌드 설정 ---
TARGET = mock_app
CC = gcc
SRCS = main.c
OBJS = $(SRCS:.c=.o)

# --- 원격 서버(타겟 장비) 설정 ---
# 실제 환경에 맞춰 수정하세요.
REMOTE_IP = 192.168.0.1
REMOTE_USER = janedoe
REMOTE_PATH = /Users/janedoe

# --- 기본 빌드 규칙 ---
all: $(TARGET) deploy

$(TARGET): $(OBJS)
	$(CC) -o $@ $^
	@echo "--- Build successful: $(TARGET) ---"

%.o: %.c
	$(CC) -c $< -o $@

# --- 자동 전송(SCP) 규칙 ---
# 빌드가 완료된 후 실행됩니다.
# -o BatchMode=yes: 비밀번호를 묻지 않고 실패 시 종료되도록 설정
deploy: $(TARGET)
	@echo "--- Deploying $(TARGET) to $(REMOTE_IP)... ---"
	scp $(TARGET) $(REMOTE_USER)@$(REMOTE_IP):$(REMOTE_PATH)
	@echo "--- Deployment finished. ---"

# --- 정리 ---
clean:
	rm -f $(TARGET) $(OBJS)
	@echo "--- Cleaned up. ---"
