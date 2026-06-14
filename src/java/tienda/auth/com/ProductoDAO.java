/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package tienda.auth.com;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

/**
 *
 * @author Jose
 */
public class ProductoDAO {
    
    public List<Producto> getAllProductos() {
         List<Producto> productosList = new ArrayList<>();
         try {
            DatabaseHelper db = new DatabaseHelper();
            Connection conn = db.getConnection();
            PreparedStatement pstmt = conn.prepareStatement("SELECT * FROM Productos");
            ResultSet rs = pstmt.executeQuery();
            
            while(rs.next()){
                Producto producto = new Producto();
                producto.setNombre(rs.getString("Nombre"));
                producto.setPrecio(rs.getDouble("Precio"));
                producto.setStock(rs.getInt("Stock"));
                productosList.add(producto);
            }
         } catch (SQLException ex) {
             System.getLogger(DatabaseHelper.class.getName()).log(System.Logger.Level.ERROR, (String) null, ex);
         }
         return productosList;
    }
     
    public void saveProducto(Producto producto) {
       try {
            DatabaseHelper db = new DatabaseHelper();
            Connection conn = db.getConnection();
            PreparedStatement pstmt = conn.prepareStatement("INSERT INTO Productos (Nombre, Precio, Stock) VALUES (?, ?, ?);");
            
            pstmt.setString(1, producto.getNombre());
            pstmt.setDouble(2, producto.getPrecio());
            pstmt.setInt(3, producto.getStock());
        
            pstmt.execute();
       } catch (SQLException ex) {
           System.getLogger(DatabaseHelper.class.getName()).log(System.Logger.Level.ERROR, (String) null, ex);
       }
    }
}


