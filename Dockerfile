FROM quay.io/centos/centos:stream9
MAINTAINER "devops team"
RUN yum -y install java-11-openjdk java-11-openjdk-devel
ENV JAVA_HOME="path"
COPY target/app.jar /app
EXPOSE 8080
RUN useradd -s /sbin/nologin appuser
USER appuser
WORKDIR /app
CMD ["java", "-jar", "app.jar"]

