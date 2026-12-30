#! /bin/bash
# 사용법 : ./organize_logs.sh 정리할 폴더

TARGET="$1"

if [ ! -d "$TARGET" ]; then
    echo "폴더를 찾을 수 없습니다: $TARGET"
    exit 1
fi

cd "$TARGET" || exit 1
mkdir -p logs data

for f in *.log; do
    [ -e "$f" ] && mv -n "$f" logs/
done

for f in *.csv; do
    [ -e "$f" ] && mv -n "$f" data/
done

grep -r "ERROR" logs | sort > report.txt
COUNT=$(wc -l < report.txt)

echo "정리 완료 : $TARGET"
echo "ERROR 갯수 : $COUNT"
echo "자세한 내용 : $TARGET/report.txt"

