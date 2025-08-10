<!--
 * @autor:  Julian Andres Garcia Galeano
 * @fecha:  15/11/2024
 * @decripcion:  Pagina pedidos de una pizzeria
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
    <title>Listado pedidos</title>
</head>
<body>  
    <sql:query var="pedidosJAGG" dataSource="jdbc:mysql://localhost/pizzeriaJAGGbd, com.mysql.cj.jdbc.Driver, root, 1234">
        SELECT id_pedido, nro_pedido, cantidad, ingredientes, tamanio, id_cliente FROM pedido_cliente
    </sql:query>
    

    <table>
        <thead>
            <tr>
                <th>Id pedido</th>
                <th>nro_pedido</th>
                <th>cantidad</th>
                <th>direccion</th>
                <th>ingredientes</th>
                <th>tamaño</th>
                <th>id_cliente</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="pedidoJAGG" items="${pedidosJAGG.rows}">
                <tr>
                    <td><c:out value="${pedidoJAGG.id_pedido}"/></td>
                    <td><c:out value="${pedidoJAGG.nro_pedido}"/></td>
                    <td><c:out value="${pedidoJAGG.cantidad}"/></td>
                    <td><c:out value="${pedidoJAGG.ingredientes}"/></td>
                    <td><c:out value="${pedidoJAGG.tamanio}"/></td>
                    <td><c:out value="${pedidoJAGG.id_cliente}"/></td>

                    <td>
                        <a href="editarPedido.jsp?id_pedido=${pedidoJAGG.id_pedido}">Editar</a>
                        <a href="eliminarPedido.jsp?id_pedido=${pedidoJAGG.id_pedido}">Eliminar</a>
                    </td>
                </tr>
            </c:forEach>

        </tbody>
    </table>
    
</body>
</html>