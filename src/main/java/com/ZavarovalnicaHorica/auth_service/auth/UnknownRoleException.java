package com.ZavarovalnicaHorica.auth_service.auth;

/** ?role= names a role that does not exist. Answered with 400 by GlobalExceptionHandler. */
public class UnknownRoleException extends RuntimeException {

    public UnknownRoleException(String role) {
        super("Unknown role '" + role + "'. Use staff, CLIENT, AGENT, REVIEWER or ADMIN.");
    }
}
