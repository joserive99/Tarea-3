<%-- 
    Document   : Tabla
    Created on : 14 jun 2026, 9:52:02 a. m.
    Author     : Jose
--%>

<%@page import="tienda.auth.com.Producto"%>
<%@page import="java.util.List"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <style>
            table {
        margin: 0 auto;
        width: 60%;
        background-color: white;
        border-collapse: collapse;
        box-shadow: 0 4px 8px rgba(0,0,0,0.1);
    }

    th, td {
        padding: 12px;
        border-bottom: 1px solid #ddd;
        text-align: left;
    }

    th {
        background-color: #007bff;
        color: white;
    }
        </style>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Tabla de productos JO-TECH</title>
    </head>
       <h3>Tabla de productos de Tienda JO-TECH</h3>
                <%
            List<Producto> productosList = (List<Producto>) request.getAttribute("ListProductos");
        %>
            
        <table border="1">
            <tr>
                <th>Nombre</th>
                <th>Precio</th>
                <th>Stock</th>
            </tr>
            <% 
            if (productosList != null && !productosList.isEmpty()) {
                for (Producto producto : productosList) { 
            %>
                <tr>
                    <td><%= producto.getNombre() %></td>
                    <td><%= producto.getPrecio() %></td>
                    <td><%= producto.getStock() %></td>
                </tr>
            <%  } 
            } else { %>
                <tr>
                    <td colspan="3">No hay productos registrados aún.</td>
                </tr>
            <% } %>
        </table>
    </body>
</html>
