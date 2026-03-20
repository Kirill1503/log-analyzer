#!/bin/bash

LOG_FILE="access.log"
REPORT_FILE="report.txt"

if [ ! -f "$LOG_FILE" ]
        then echo "Ошибка: файл $LOG_FILE не найден!"
        exit 1
elif [ ! -s "$LOG_FILE" ]
        then echo "Файл $LOG_FILE пуст!" > "$REPORT_FILE"
        exit 1
else
        echo "Отчет анализа логов:" > "$REPORT_FILE"
        echo "" >> "$REPORT_FILE"
        echo "Общее количество запросов = $(wc -l < "$LOG_FILE")" >> "$REPORT_FILE"
        echo "" >> "$REPORT_FILE"
        echo "Количество уникальных IP = $(awk '{print $1}' "$LOG_FILE" | sort | uniq | wc -l)" >> "$REPORT_FILE"
        echo "" >> "$REPORT_FILE"
        echo "Количество запросов по методам:" >> "$REPORT_FILE"
        awk -F'"' '{print $2}' "$LOG_FILE" | awk '{print $1}' | sort | uniq -c | while read count method; do echo "   $method: $count" >> "$REPORT_FILE"; done
        echo "" >> "$REPORT_FILE"
        
        echo "Самый популярный URL:" >> "$REPORT_FILE"
        echo "   $(awk -F'"' '{print $2}' "$LOG_FILE" | awk '{print $2}' | sort | uniq -c | sort -rn | head -1)" >> "$REPORT_FILE"
        echo "" >> "$REPORT_FILE"
        
        #cat "$REPORT_FILE"
  	echo ""
	echo "Отчет сохранен в файл $REPORT_FILE"	
fi


