<!--
 * @autor:  Julian Andres Garcia Galeano
 * @fecha:  8/11/2024
 * @decripcion:  Pagina crear del usuario
-->

<%@page contentType="text/html; charset-UTF-8" pageEncoding="UTF-8" %>
<%@page import="java.util.Date"%>
<%@page import="java.sql.*" %>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>


<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="css/Style.css">
    <title>Registro Usuario</title>
</head>
<body>
    <h1>Registro de Usuario</h1>
    <form action="registroJAGG.jsp" method="post">
        <label for="nombre">Nombre:</label><br>
        <input type="text" id="nombre" name="nombre" required><br>

        <label for="clave_usuario">Clave:</label><br>
        <input type="password" id="clave_usuario" name="clave_usuario" required><br>
  
        <label for="correo_usuario">Correo:</label><br>
        <input type="email" id="correo_usuario" name="correo_usuario" required><br>

        <label for="id_cliente">ID Cliente:</label><br>
        <input type="number" id="id_cliente" name="id_cliente" required><br>

        <br><input type="submit" value="Resgistrar">
        <a href="index.jsp">Volver a Inicio</a>

    </form>
    <% 
        String nombre = request.getParameter("nombre");
        String clave_usuario = request.getParameter("clave_usuario");
        String correo_usuario = request.getParameter("correo_usuario");
        String id_cliente = request.getParameter("id_cliente");

        if(request.getMethod().equals("POST")){
            Connection connJAGG;
            PreparedStatement pstmtJAGG;
            int iFilaInsertadoJAGG;

            try{
                Class.forName("com.mysql.cj.jdbc.Driver");
                connJAGG = DriverManager.getConnection("jdbc:mysql://localhost/pizzeriaJAGGbd","root", "1234" );

                String sql = "INSERT INTO usuarios (nombre_usuario, clave_usuario, correo_usuario, id_cliente) VALUES (?, ?, ?, ?)";
                pstmtJAGG = connJAGG.prepareStatement(sql);
                pstmtJAGG.setString(1, nombre);
                pstmtJAGG.setString(2, clave_usuario);
                pstmtJAGG.setString(3, correo_usuario);
                pstmtJAGG.setString(4, id_cliente);
                iFilaInsertadoJAGG = pstmtJAGG.executeUpdate();

                if(iFilaInsertadoJAGG > 0){ %>
                    <h3>Correcto. Ahora puedes iniciar sesion</h3>
                <%}else{ %>
                    <h3>Error al registrar el usuario</h3>
                <% }

                pstmtJAGG.close();
                connJAGG.close();

            }catch(ClassNotFoundException | SQLException e){ %>
                <h3>Error al procesar conexion</h3>
            <% }
        }
    %>


    
</body>
</html>