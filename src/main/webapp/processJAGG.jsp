<!--
 * @autor:  Julian Andres Garcia Galeano
 * @fecha:  8/11/2024
 * @decripcion:  Pagina para procesar la informacion del formulario
-->
<%@page contentType="text/html; charset-UTF-8" pageEncoding="UTF-8" %>
<%@taglib prefix="c" uri="http://java.sun.com/jstl/core" %>
<%@taglib prefix="sql" uri="http://java.sun.com/jstl/sql" %>

<!--Para conectar a la base de datos-->
<sql:setDataSource var="dataSourceJAGG"
driver="com.mysql.cj.jdbc.Driver"
url="jdbc:mysql://localhost/pizzeriaJAGGbd"
user="root" password="1234"
/>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="css/Style.css">
    <title>PizzeriaJAGG: Procesamiento</title>
</head>
<body>
    <h1>Si si le metiste durisimo</h1>

    <sql:update var="resultadoJAGG" dataSource="${dataSourceJAGG}">
        INSERT INTO clientes (nombres, apellidos, direccion, telefono, correo)
            VALUES (?, ?, ?, ?, ?)
            <sql:param value="${param.txtNombresJAGG}"/>
            <sql:param value="${param.txtApellidosJAGG}"/>
            <sql:param value="${param.txtDireccionJAGG}"/>
            <sql:param value="${param.txtTelefonoJAGG}"/>
            <sql:param value="${param.emlCorreoJAGG}"/>

    </sql:update>

    <%
        // Manejar los ingredientes seleccionados
        String[] ingredientesSeleccionados = request.getParameterValues("chkIngredientesJAGG");
        String ingredientes = ""; // Variable para almacenar los ingredientes como texto

        if (ingredientesSeleccionados != null) {
            ingredientes = String.join(", ", ingredientesSeleccionados); // Une los ingredientes con comas
        }
        request.setAttribute("ingredientes", ingredientes);
    %>


    <sql:update var="resPedidoJAGG" dataSource="${dataSourceJAGG}">
        INSERT INTO pedido_cliente (nro_pedido, cantidad,ingredientes, tamanio, id_cliente)
            VALUES (?, ?, ?, ?, ?)
            <sql:param value="1"/>
            <sql:param value="${param.iCantidadJAGG}"/>
            <sql:param value="${ingredientes}"/>
            <sql:param value="${param.slcTamanioJAGG}"/>
            <sql:param value="2"/>

    </sql:update>

    <!--Verifica si la insercion fue exitosa (resultado > 0)-->
    <c:if test="${resultadoJAGG > 0 && resPedidoJAGG > 0}">
        <h3>El registro ha sido insertado correctamente..</h3>
        <h2>Datos</h2>
        <table>
            <thead>
                <tr>
                    <th>Nombres</th>
                    <th>Direccion</th>
                    <th>Telefono</th>
                    <th>Correo</th>
                </tr>
            </thead>
            <tbody>
                <tr>
                    <td><c:out value="${param.txtNombresJAGG} ${param.txtApellidosJAGG}"/></td>
                    <td><c:out value="${param.txtDireccionJAGG}"/></td>
                    <td><c:out value="${param.txtTelefonoJAGG}"/></td>
                    <td><c:out value="${param.emlCorreoJAGG}"/></td>
                </tr>
            </tbody>
        </table><br>

        <table>
            <thead>
                <tr>
                    <th>Tipo de entrega</th>
                    <th>Tamaño de la pizza</th>
                    <th>Ingredientes</th> 
                    <th>Cantidad</th> 
                </tr>
            </thead>
            <tbody>
                <tr>
                    <td><c:out value="${param.rdTipoEntregaJAGG}"/></td>
                    <td><c:out value="${param.slcTamanioJAGG}"/></td>
                    <td>
                        <c:forEach var="ingrediente" items="${paramValues.chkIngredientesJAGG}">
                        <c:out value="${ingrediente}"/>&nbsp;
                        </c:forEach>

                    </td>
                    <td><c:out value="${param.iCantidadJAGG}"/></td>
                </tr>
            </tbody>
        </table>
        <a href="index.jsp">Regresar al inico</a>

    </c:if>
</body>
</html>