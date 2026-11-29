FROM eclipse-temurin:21-jre
WORKDIR /app
COPY app.jar /app/app.jar
COPY csm-bank.mv.db /app/data/csm-bank.mv.db
ENV TZ=Asia/Shanghai
EXPOSE 8080
CMD ["sh","-c","java -Xmx320m -Dfile.encoding=UTF-8 -jar /app/app.jar --server.port=${PORT:-8080}"]
