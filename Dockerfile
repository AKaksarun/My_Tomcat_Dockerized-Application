FROM tomcat:9

# Remove default apps (optional but clean)
RUN rm -rf /usr/local/tomcat/webapps/*

# Copy your WAR file
COPY sample-app.war /usr/local/tomcat/webapps/

# Expose port
EXPOSE 8080