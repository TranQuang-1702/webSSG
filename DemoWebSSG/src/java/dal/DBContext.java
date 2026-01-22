/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package dal;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

/**
 *
 * @author ASUS
 */
public class DBContext {
    protected Connection c;

    public DBContext() {
        try {
            DriverManager.registerDriver(new com.microsoft.sqlserver.jdbc.SQLServerDriver());
            String url="jdbc:sqlserver://localhost:1433;Database=demoSSG";
            String userName = "sa";
            String password = "123";
            c = DriverManager.getConnection(url, userName, password);
        } catch (SQLException ex) {
           ex.printStackTrace();
        }
    }
    
    
    public void closeConnection() {
        try
        {
            if(c!=null && !c.isClosed())
            {
                c.close();
            }
        }
        catch(Exception ex)
        {
            ex.printStackTrace();
        }

    }
}
