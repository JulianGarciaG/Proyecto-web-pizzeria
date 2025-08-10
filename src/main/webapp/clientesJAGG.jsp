<!--
 * @autor:  Julian Andres Garcia Galeano
 * @fecha:  15/11/2024
 * @decripcion:  Pagina clientes de una pizzeria
-->
<%@page contentType="text/html; charset-UTF-8" pageEncoding="UTF-8" %>
<%@taglib prefix="c" uri="http://java.sun.com/jstl/core" %>
<%@taglib prefix="sql" uri="http://java.sun.com/jstl/sql" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="css/Style.css">
    <title>Listado clientes</title>
</head>
<body>

    
    <sql:query var="clientesJAGG" dataSource="jdbc:mysql://localhost/pizzeriaJAGGbd, com.mysql.cj.jdbc.Driver, root, 1234">
        SELECT id_cliente, nombres, apellidos, direccion, telefono, correo FROM clientes
    </sql:query>

    
    

    <table>
        <thead>
            <tr>
                <th>Id cliente</th>
                <th>Nombres</th>
                <th>Direccion</th>
                <th>Telefono</th>
                <th>Correo</th>
                <th>Acciones</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="clienteJAGG" items="${clientesJAGG.rows}">
                <tr>
                    <td><c:out value="${clienteJAGG.id_cliente}"/></td>
                    <td><c:out value="${clienteJAGG.nombres} ${clienteJAGG.apellidos}"/></td>
                    <td><c:out value="${clienteJAGG.direccion}"/></td>
                    <td><c:out value="${clienteJAGG.telefono}"/></td>
                    <td><c:out value="${clienteJAGG.correo}"/></td>

                    <td>
                        <a href="<c:url value='editarClienteJAGG.jsp'><c:param name='id_cliente' value='${clienteJAGG.id_cliente}'/></c:url>">Editar</a>
                        <a href="<c:url value='eliminarClienteJAGG.jsp'><c:param name='id_cliente' value='${clienteJAGG.id_cliente}'/></c:url>">Eliminar</a>

                    </td>

                </tr>
            </c:forEach>

        </tbody>
    </table>
    
</body>
</html>