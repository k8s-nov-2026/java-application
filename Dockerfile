FROM quay.io/centos/centos:stream9
RUN yum -y install java-11-openjdk java-11-openjdk-devel
ENV JAVA_HOME="/usr/lib/jvm/java-11-openjdk-amd64"
RUN mkdir /app
COPY target/knote-java-1.0.0.jar /app
EXPOSE 8080
RUN yum -y install telnet iputils
RUN useradd -s /sbin/nologin appuser
RUN chown -R appuser /app
USER appuser
WORKDIR /app
CMD ["java", "-jar", "knote-java-1.0.0.jar"]