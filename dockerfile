# FROM openjdk:17
# WORKDIR /src
# COPY target/LibraryManagementSystem-0.0.1-SNAPSHOT.jar app.jar
# EXPOSE 8091
# CMD ["java", "-jar", "app.jar"]

# FROM maven:3.6.3-openjdk-17
#
# EXPOSE 8091
#
# ADD target/LibraryManagementSystem-0.0.1-SNAPSHOT.jar LibraryManagementSystem-0.0.1-SNAPSHOT.jar
#
# ENTRYPOINT ["java", "-jar", "/LibraryManagementSystem-0.0.1-SNAPSHOT.jar"



# Step 1: Build the application
FROM maven:3.9 AS build

# Set the working directory
WORKDIR /srcd

# Copy the pom.xml and the source code
COPY pom.xml .
COPY src ./src

# Package the application
RUN mvn clean package

# Step 2: Create the runtime image
FROM openjdk:24

# Set the working directory
WORKDIR /src

# Copy the JAR file from the build stage
COPY target/LibraryManagementSystem-0.0.1-SNAPSHOT.jar app.jar

# Expose the port the app runs on
EXPOSE 8091

# Command to run the application
ENTRYPOINT ["java", "-jar", "app.jar"]
