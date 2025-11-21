package Modelo;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class Conexion {
    
    private static final String URL= "jdbc:postgresql://localhost:5432/ventas_db";
    private static final String USER="postgres";
    private static final String PASS="orejuelas";
    
    public static Connection getConexion(){
      Connection con=null;
      
      try{
          Class.forName("org.postgres.Driver");
          con = DriverManager.getConnection(URL,USER,PASS);
          System.out.println("Conexion Exitosa a Postgres");
      }
      catch(ClassNotFoundException|SQLException e){
          System.out.println("Error de Conexion"+e.getMessage());}
      return con;
    }
    
    
}
