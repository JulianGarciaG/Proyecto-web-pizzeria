<!--
 * @autor:  Julian Andres Garcia Galeano
 * @fecha:  24/11/2024
 * @decripcion:  Pagina para editar clientes de una pizzeria
-->
<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@taglib prefix="c" uri="http://java.sun.com/jstl/core" %>
<%@taglib prefix="sql" uri="http://java.sun.com/jstl/sql" %>
<%@page import="java.sql.*" %>


<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Editar Cliente</title>
</head>
<body>
    <h1>Editar de Usuario</h1>
    <form action="editarClienteJAGG.jsp" method="post">
        <label for="nombres">Nombre:</label><br>
        <input type="text" id="nombres" name="nombres" required><br>

        <label for="apellidos">Apellidos:</label><br>
        <input type="text" id="apellidos" name="apellidos" required><br>

        <label for="direccion">Direccion:</label><br>
        <input type="text" id="direccion" name="direccion" required><br>

        <label for="telefono">Telefono:</label><br>
        <input type="text" id="telefono" name="telefono" required><br>

        <label for="correo">Correo:</label><br>
        <input type="email" id="correo" name="correo" required><br>

        <label for="id_cliente">Id Cliente:</label><br>
        <input type="number" name="id_cliente" required><br>


        <br><input type="submit" value="Actualizar">
        <a href="index.jsp">Volver a Inicio</a>

    </form>
  <%
         String nombre = request.getParameter("nombres");
         String apellido = request.getParameter("apellidos");
         String direccion = request.getParameter("direccion");
         String telefono = request.getParameter("telefono");
         String correo = request.getParameter("correo");
         String id_cliente = request.getParameter("id_cliente");


         if(request.getMethod().equals("POST")){
             Connection connJAGG;
             PreparedStatement pstmtJAGG;
             int iFilaInsertadoJAGG;

             try{

                 Class.forName("com.mysql.cj.jdbc.Driver");
                 connJAGG = DriverManager.getConnection("jdbc:mysql://localhost/pizzeriaJAGGbd","root", "1234" );

                 String sql = "UPDATE clientes SET nombres = ?, apellidos = ?, direccion = ?, telefono = ?, correo = ?  WHERE id_cliente = ?";
                 pstmtJAGG = connJAGG.prepareStatement(sql);
                 pstmtJAGG.setString(1, nombre);
                 pstmtJAGG.setString(2, apellido);
                 pstmtJAGG.setString(3, direccion);
                 pstmtJAGG.setString(4, telefono);
                 pstmtJAGG.setString(5, correo);
                 pstmtJAGG.setString(6, id_cliente);

                 iFilaInsertadoJAGG = pstmtJAGG.executeUpdate();

                 if(iFilaInsertadoJAGG > 0){ %>
                     <c:redirect url="clientesJAGG.jsp"/>
                 <%}else{ %>
                     <h3>Error al actualizar el cliente</h3>
                 <% }

                 pstmtJAGG.close();
                 connJAGG.close();

             }catch(ClassNotFoundException | SQLException e){
                 out.println("<h3>Error al procesar conexion</h3>");
                 out.println("<p>" + e.getMessage() + "</p>");
                 out.println("<p>" + e.toString() + "</p>");
             }
         }
     %>
</body>
</html>