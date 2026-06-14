/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package tienda.auth.com;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.util.List;

/**
 *
 * @author Jose
 */
@WebServlet(name = "ProductoServlet", urlPatterns = {"/ProductoServlet"})
public class ProductoServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
           ProductoDAO dao = new ProductoDAO();
           List<Producto> productosList = dao.getAllProductos();
           
           request.setAttribute("ListProductos", productosList);
           request.getRequestDispatcher("Tabla.jsp").forward(request, response); 
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
            Producto producto = new Producto();

            producto.setNombre(request.getParameter("nombre"));
            
            try {
                double precio = Double.parseDouble(request.getParameter("precio"));
                int stock = Integer.parseInt(request.getParameter("stock"));
                
                producto.setPrecio(precio);
                producto.setStock(stock);
            } catch (NumberFormatException e) {
                producto.setPrecio(0.0);
                producto.setStock(0);
            }
            
            ProductoDAO dao = new ProductoDAO();
            dao.saveProducto(producto);

            response.sendRedirect("Exito.jsp");
    }
}
