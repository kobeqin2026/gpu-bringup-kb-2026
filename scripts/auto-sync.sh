#!/bin/bash
# GPU Bring-up Knowledge Base 自动同步脚本
# 监控 docs/ 目录变化，自动重新构建站点

set -e

KB_DIR="/home/admin/openclaw/workspace/gpu-bringup-kb"
LOG_FILE="$KB_DIR/logs/sync.log"

# 创建日志目录
mkdir -p "$KB_DIR/logs"

echo "$(date): 开始监控知识库变化..." >> "$LOG_FILE"

# 使用 inotifywait 监控文件变化（如果可用）
if command -v inotifywait >/dev/null 2>&1; then
    while true; do
        inotifywait -r -e modify,create,delete,moved_to "$KB_DIR/docs" "$KB_DIR/src" >> "$LOG_FILE" 2>&1
        echo "$(date): 检测到文件变化，正在重新构建..." >> "$LOG_FILE"
        cd "$KB_DIR"
        npm run build >> "$LOG_FILE" 2>&1
        echo "$(date): 构建完成！" >> "$LOG_FILE"
    done
else
    # 备用方案：每30秒检查一次文件修改时间
    LAST_BUILD=0
    while true; do
        sleep 30
        CURRENT_MOD=$(find "$KB_DIR/docs" "$KB_DIR/src" -type f -exec stat -c %Y {} \; 2>/dev/null | sort -n | tail -1)
        if [ -z "$CURRENT_MOD" ]; then
            CURRENT_MOD=0
        fi
        
        if [ "$CURRENT_MOD" -gt "$LAST_BUILD" ]; then
            echo "$(date): 检测到文件变化，正在重新构建..." >> "$LOG_FILE"
            cd "$KB_DIR"
            yarn build >> "$LOG_FILE" 2>&1
            echo "$(date): 构建完成！" >> "$LOG_FILE"
            LAST_BUILD=$(date +%s)
        fi
    done
fi