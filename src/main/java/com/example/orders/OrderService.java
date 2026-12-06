package com.example.orders;

import java.util.Base64;

public class OrderService {
    // Sample endpoint logic: decodes a Base64-encoded order payload header.
    // (Demo only - illustrates why the JVM/runtime version in the Dockerfile matters here.)
    public static String decodeOrderHeader(String base64Header) {
        byte[] decoded = Base64.getDecoder().decode(base64Header);
        return new String(decoded);
    }

    public static void main(String[] args) {
        System.out.println("order-service starting on JVM " + System.getProperty("java.version"));
    }
}
