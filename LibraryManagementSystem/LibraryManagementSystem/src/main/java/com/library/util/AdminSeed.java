package com.library.util;

import org.mindrot.jbcrypt.BCrypt;
import java.sql.Connection;
import java.sql.PreparedStatement;

/**
 * Run this class once from IntelliJ to create the initial admin account.
 * Default username: admin
 * Default password: ChangeMe123!
 * Change the password after the first login.
 */
public class AdminSeed {
    public static void main(String[] args) throws Exception {
        String username = "admin";
        String password = "ChangeMe123!";
        String hash = BCrypt.hashpw(password, BCrypt.gensalt(12));

        String sql = "INSERT INTO admin(username, password_hash) VALUES(?, ?) " +
                "ON DUPLICATE KEY UPDATE password_hash=VALUES(password_hash)";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, username);
            ps.setString(2, hash);
            ps.executeUpdate();
            System.out.println("Admin account created/updated.");
            System.out.println("Username: admin");
            System.out.println("Temporary password: ChangeMe123!");
        }
    }
}
