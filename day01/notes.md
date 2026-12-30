# 1일차: 리눅스 셸과 파일시스템

## 오늘 만든 것
- organize_logs.sh:

## 새로 배운 명령 5개
-bash
chmod
ls
cat
grep

## 막힌 점과 해결 방법
-

## 아직 헷갈리는 것
-grep -r "ERROR" logs | sort > report.txt
cat robot.log lidar.log | grep ERROR | sort
cut -d ' ' -f 2 robot.log | sort | uniq -c
