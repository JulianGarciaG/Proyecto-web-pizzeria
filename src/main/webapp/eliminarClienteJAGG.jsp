<!--
 * @autor:  Julian Andres Garcia Galeano
 * @fecha:  19/11/2024
 * @decripcion:  Pagina para eliminar clientes de una pizzeria
-->
<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@taglib prefix="c" uri="http://java.sun.com/jstl/core" %>
<%@taglib prefix="sql" uri="http://java.sun.com/jstl/sql" %>


<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Eliminar Cliente</title>
</head>
<body>
    <h1>Helloooooo</h1><c:out value="${param.id_cliente}"/>
    <sql:update var="resultadoJAGG" dataSource="jdbc:mysql://localhost/pizzeriaJAGGbd, com.mysql.cj.jdbc.Driver, root, 1234">
        DELETE FROM clientes WHERE id_cliente = ?
        <sql:param value="${param.id_cliente}"/>
    </sql:update>

    <c:if test="${resultadoJAGG > 0}">
        <c:redirect url="clientesJAGG.jsp"/>
    </c:if>
    <h3>ha ocurrido un error</h3>
</body>
</html>