<!--
 * @autor:  Julian Andres Garcia Galeano
 * @fecha:  8/11/2024
 * @decripcion:  Pagina Principal de una pizzeria
-->

<%@page contentType="text/html; charset-UTF-8" pageEncoding="UTF-8" %>
<%@page import="java.util.*" %>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>



<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, inital-scale=1.0">
        <link rel="Stylesheet" href="css/Style.css"/>
        <title>Pizzeria</title>

    </head>
    <body>
        <header>
            <div class="header">
                <%
                    Date ultimoAcesso = new Date(session.getLastAccessedTime());
                    if (session.isNew()) { %>
                        <a href="registroJAGG.jsp">REGISTRARSE</a>
                        <a href="loginJAGG.jsp">INICIAR SESION</a>
                <% } else { %>
                    <a href="logoutJAGG.jsp">
                        <%= session.getAttribute("usuarioJAGG") %> <br>
                        Cerrar sesion
                    </a>
                <% } %>
                    <p>
                        sesion: <%= session.isNew() %> <br>
                        Fecha creacion: <%= session.getAttribute("fecha") %> <br>
                        Ultimo acceso: <%= ultimoAcesso %> <br>
                    </p>

            </div>
        </header>


        <h1>¡Bienvenido  a ordenes de pizza en linea!</h1>
        <h3>Por favor llenar todos los campos y al final presionar el boton 
            de "Realizar pedido" para la toma de su pedido 
        </h3>
        <h2>Informacion:  </h2>
        <form action="processJAGG.jsp" method="post">
            <table>
                <tr>
                    <td>Nombre: </td>
                    <td><input type="text" name="txtNombresJAGG" size="30" required></td>
                </tr>
                <tr>
                    <td>Apellidos: </td>
                    <td><input type="text" name="txtApellidosJAGG" size="30" required></td>

                </tr>
                <tr>
                    <td>Direccion: </td>
                    <td><input type="text" name="txtDireccionJAGG" size="133" required></td>

                </tr>
                <tr>
                    <td>Telefono: </td>
                    <td><input type="text" name="txtTelefonoJAGG" size="15" required></td>

                </tr>
                <tr>
                    <td>Correo: </td>
                    <td><input type="text" name="emlCorreoJAGG" size="128" required></td>

                </tr>
            </table>
            <h1>Tipo de entrega</h1>
            <table>
                <tr>
                    <td><input type="radio" name="rdTipoEntregaJAGG" value="Domicilio" checked/></td>
                    <td>Domicilio</td>
                </tr>
                <tr>
                    <td><input type="radio" name="rdTipoEntregaJAGG" value="En el negocio" checked/></td>
                    <td>Aqui mismo</td>
                </tr>
                <tr>
                    <td>Cantidad: </td>
                    <td><input type="number" name="iCantidadJAGG" min="1" max="100" required></td>
                </tr>
            </table><br>


            <h2>Seleccion de los ingredientes</h2>
            <table>
                <tr>
                    <td><input type="checkbox" name="chkIngredientesJAGG" value="Pepinos"/></td>
                    <td>Pepinos</td>
                </tr>
                <tr>
                    <td><input type="checkbox" name="chkIngredientesJAGG" value="MaizDulce"/></td>
                    <td>Maiz Dulce</td>
                </tr>
                <tr>
                    <td><input type="checkbox" name="chkIngredientesJAGG" value="Champiñones"/></td>
                    <td>Champiñones</td>
                </tr>
                <tr>
                    <td><input type="checkbox" name="chkIngredientesJAGG" value="Tocineta"/></td>
                    <td>Tocineta</td>
                </tr>
                <tr>
                    <td><input type="checkbox" name="chkIngredientesJAGG" value="Queso"/></td>
                    <td>Queso</td>
                </tr>
                <tr>
                    <td><input type="checkbox" name="chkIngredientesJAGG" value="Pepperoni"/></td>
                    <td>Peperoni</td>
                </tr>
            </table>

            <h2>Tamaño de la pizza</h2>
            <table>
                <tr>
                    <td>
                        <select name="slcTamanioJAGG" id="" required>
                            <option value="" selected>Seleccione... </option>
                            <option value="personal">Personal</option>
                            <option value="pequenia">Pequeña</option>
                            <option value="mediana">Mediana</option>
                            <option value="grande">Grande</option>
                            <option value="extra grande">Extra Grande</option>
                        </select>
                    </td>
                </tr>

                <tr>
                    <td colspan="2">
                        <input type="submit" value="Realizar Pedido" class="enviar" id="enviar"/>
                    </td>
                </tr>
            </table>
        </form>

    </body>
</html>
