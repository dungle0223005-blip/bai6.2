# Dùng image Tomcat 9 với JDK 17 (Temurin là bản JDK phổ biến)
FROM tomcat:9.0-jdk17-temurin

# Xóa ứng dụng mặc định trong webapps
RUN rm -rf /usr/local/tomcat/webapps/*

# Copy file WAR vào thư mục webapps và đổi tên thành ROOT.war để chạy ở /
COPY dist/ch06_ex2_survey.war /usr/local/tomcat/webapps/ROOT.war

# Mở cổng Tomcat
EXPOSE 8080

# Khởi động Tomcat khi container chạy
CMD ["catalina.sh", "run"]