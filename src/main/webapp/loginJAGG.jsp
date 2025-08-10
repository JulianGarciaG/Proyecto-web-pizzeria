<!--
 * @autor:  Julian Andres Garcia Galeano
 * @fecha:  8/11/2024
 * @decripcion:  Pagina login del usuario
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
    <title>Inicio de sesion</title>
</head>

<body>

    <form action="loginJAGG.jsp" method="post">
        <label for="usuarioJAGG">Usuario</label>
        <input type="text" id="usuarioJAGG" name="usuarioJAGG" placeholder="usuario..." required>
        <br><label for="claveJAGG">Contraseña:</label>
        <input type="password" id="claveJAGG" name="claveJAGG" placeholder="Contraseña..." required>
        <br><input type="submit" value="Iniciar sesion">
    </form>
    <%
        if (request.getMethod().equals("POST")) {
            Date fechaJAGG = new Date(session.getCreationTime());
            String usuarioJAGG = request.getParameter("usuarioJAGG");
            String iRolUsuario;

            String claveJAGG = request.getParameter("claveJAGG");
            Connection connJAGG;
            PreparedStatement pstmtJAGG;
            ResultSet rsJAGG;
            String sql= "SELECT id, nombre_usuario, clave_usuario, correo_usuario, id_cliente, rol_usuario FROM usuarios where nombre_usuario = ? AND clave_usuario = ? ";

            try{
                Class.forName("com.mysql.cj.jdbc.Driver");
                connJAGG = DriverManager.getConnection("jdbc:mysql://localhost/pizzeriaJAGGbd","root", "1234" );
                pstmtJAGG = connJAGG.prepareStatement(sql);
                pstmtJAGG.setString(1, usuarioJAGG);
                pstmtJAGG.setString(2, claveJAGG);
                rsJAGG= pstmtJAGG.executeQuery();

                if(rsJAGG.next()){
                    session.setAttribute("idUsuario", rsJAGG.getInt("id"));
                    session.setAttribute("usuarioJAGG", rsJAGG.getString("nombre_usuario"));
                    session.setAttribute("correoJAGG", rsJAGG.getString("correo_usuario"));
                    session.setAttribute("id_cliente", rsJAGG.getInt("id_cliente"));
                    session.setAttribute("fecha", (fechaJAGG));
                    iRolUsuario = rsJAGG.getString("rol_usuario");

                    //Redirigir al usuario segun el rol
                    if("Administrador".equalsIgnoreCase(iRolUsuario)){
                        response.sendRedirect("clientesJAGG.jsp");
                    }else{
                        response.sendRedirect("JAGGpizzeria");

                    }
                }else{ %>
                    <h3>Usuario o contraseña incorrectos</h3>

                <%}


            }catch(ClassNotFoundException | SQLException sqle) { %>
                <h3>Error al intentar iniciar sesion...</h3>
            <% }
        }
    %>

</body>
</html>