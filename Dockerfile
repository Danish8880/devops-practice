FROM ubuntu
WORKDIR /app
COPY galat-naam.sh /app/
RUN chmod +x smart-backup.sh
RUN echo "pehli file" > a.txt && echo "doosri file" > b.txt
CMD ["./smart-backup.sh"]
