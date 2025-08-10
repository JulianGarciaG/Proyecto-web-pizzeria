<!--
 * @autor:  Julian Andres Garcia Galeano
 * @fecha:  8/11/2024
 * @decripcion:  Pagina LOGOUT del usuario
-->

<%@page contentType="text/html; charset-UTF-8" pageEncoding="UTF-8" %>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Cerrar sesion</title>
</head>
<body>
    <% session.invalidate(); %>

    <c:redirect url="/" />
    
</body>
</html>