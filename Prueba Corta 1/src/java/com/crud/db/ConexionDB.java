
package com.crud.db;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class ConexionDB {
private static final String URL = "jdbc:mysql://localhost:3306/crud_jsp_db?useSSL=false&serverTimezone=UTC";
    private static final String USUARIO = "root"; 
    private static final String CONTRASENA = "Cc20062606*"; 

    public static Connection conectar() {
        Connection conn = null;
        try {
           
            Class.forName("com.mysql.cj.jdbc.Driver");
           
            conn = DriverManager.getConnection(URL, USUARIO, CONTRASENA);
            
        } catch (ClassNotFoundException e) {
            System.err.println("Error: No se encontró el driver JDBC de MySQL.");
            e.printStackTrace();
        } catch (SQLException e) {
            System.err.println("Error de conexión a la base de datos.");
            e.printStackTrace();
        }
        return conn;
    }

    public static void cerrar(Connection conn) {
        if (conn != null) {
            try {
                conn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }
}    

