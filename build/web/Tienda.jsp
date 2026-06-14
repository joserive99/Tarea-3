<%-- 
    Document   : Tienda
    Created on : 13 jun 2026, 10:56:03 a. m.
    Author     : Jose
--%>
<%@page import="java.util.List"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="tienda.auth.com.Producto" %>
<!DOCTYPE html>
<html>
    <head>
        <style>
    body {
        font-family: Arial, sans-serif;
        background-color: #f0f2f5;
        color: #333;
        text-align: center;
        padding-top: 30px;
    }
    form {
        background-color: white;
        width: 300px;
        margin: 0 auto 30px auto; 
        padding: 20px;
        border-radius: 8px;
        box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        text-align: left;
    }

    input {
        width: 100%;
        padding: 8px;
        margin: 5px 0 15px 0;
        box-sizing: border-box;
        border: 1px solid #ccc;
        border-radius: 4px;
    }

    button {
        background-color: #28a745;
        color: white;
        border: none;
        padding: 10px 15px;
        border-radius: 5px;
        cursor: pointer;
        width: 100%;
        margin-bottom: 10px;
    }
    
    button[type="button"] {
        background-color: #007bf
    }
    </style>

        
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Tienda JO-TECH</title>
    </head>
    <body>
        <h3>Bienvenido a la Tienda JO-TECH</h3>

        <form action="ProductoServlet" method="POST">
            <div>
                Producto: <input type="text" name="nombre" required>
            </div>
            <div>
                Precio: <input type="number" step="0.01" name="precio" required>
            </div>
            <div>
                Stock: <input type="number" name="stock" required>
            </div>
            <div>
                <button type="Submit">Registrar</button>
                
            </div>
        </form>
        <div>
    <button type="button" onclick="window.location.href='ProductoServlet'">Lista de productos</button>
        </div>
        
        <br>
    </body>
</html>