FROM eclipse-temurin:21-jre
WORKDIR /app
ADD https://aka.doubaocdn.com/s/NyIN2ftNhn /app/app.jar
RUN test "$(stat -c%s /app/app.jar)" = "49620652"
ADD https://aka.doubaocdn.com/s/RXgtbPBAd1 /app/data/csm-bank.mv.db
RUN test "$(stat -c%s /app/data/csm-bank.mv.db)" = "118784"
ENV TZ=Asia/Shanghai
EXPOSE 8080
CMD ["sh","-c","java -Xmx320m -Dfile.encoding=UTF-8 -jar /app/app.jar --server.port=${PORT:-8080}"]
