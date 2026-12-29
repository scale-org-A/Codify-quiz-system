
FROM tomcat:9.0-jdk17-temurin

# Remove Tomcat's default welcome application
RUN rm -rf /usr/local/tomcat/webapps/ROOT

# Copy the CODIFY web application into Tomcat
COPY web/ /usr/local/tomcat/webapps/ROOT/

# Render provides the port through the PORT environment variable
EXPOSE 8080
