#!/bin/sh
# Demo entrypoint. The remediation prototype patches the JVM flags on this line.
exec java -XX:-UseBASE64Intrinsics -jar /app/order-service.jar
