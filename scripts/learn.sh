#!/bin/bash
# 主动学习脚本
# 用法: ./learn.sh <topic> <content>

TOPIC="$1"
CONTENT="$2"
LEARNING_DIR="/mnt/c/Users/13357/workspace/active-learning"

if [ -z "$TOPIC" ] || [ -z "$CONTENT" ]; then
  echo "用法: ./learn.sh <topic> <content>"
  exit 1
fi

# 根据主题分类
case "$TOPIC" in
  *pattern*|*模式*)
    CATEGORY="patterns"
    ;;
  *decision*|*决策*)
    CATEGORY="decisions"
    ;;
  *skill*|*技能*)
    CATEGORY="skills"
    ;;
  *agent*)
    CATEGORY="agents"
    ;;
  *)
    CATEGORY="knowledge/best-practices"
    ;;
esac

# 生成文件名
DATE=$(date +%Y-%m-%d_%H-%M-%S)
FILENAME="$LEARNING_DIR/$CATEGORY/${TOPIC}_${DATE}.md"

# 写入学习内容
cat > "$FILENAME" << EOF
# 学习记录: $TOPIC

**时间:** $(date)
**主题:** $TOPIC

## 内容
$CONTENT

## 关联
- 来源: 主动学习系统
- 分类: $CATEGORY
EOF

echo "✓ 已学习: $TOPIC -> $FILENAME"
