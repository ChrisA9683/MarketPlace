<%-- 
    Document   : compras
    Created on : 21 oct 2025, 19:19:26
    Author     : CRISTIAN
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Panel - Minimarket Los Robles</title>
    <link rel="stylesheet" href="estilos.css">
</head>
<body>
    <div class="contenedor-principal">
     
        <aside class="menu-lateral">
          
            <div class="encabezado-negocio">
                <div class="Logo"> <img src="imagenes/Logo.png" width="50px"></div>
                <div class="nombre-negocio"> Minimarket <br>Los Robles</div>
            </div>

         
            <div class="seccion-usuario">
                <div class="foto-usuario">JD</div>
                <div class="info-usuario">
                    <div class="nombre-usuario">Juan Pérez</div>
                    <div class="rol-usuario">Administrador</div>
                </div>
            </div>

            
            <nav class="navegacion">
                <a href="ventas.jsp" class="boton-menu">
                    <span class="icono"><img src=imagenes/ventas.png width="30px"></span>
                    <span class="texto-boton">Ventas</span>
                </a>
                <a href="compras.jsp" class="boton-menu">
                    <span class="icono"><img src=imagenes/Compras.png width="30px"></span>
                    <span class="texto-boton">Compras</span>
                </a>
                <a href="productos.jsp" class="boton-menu">
                    <span class="icono"><img src=imagenes/producto.png width="30px"></span>
                    <span class="texto-boton">Productos</span>
                </a>
                <a href="reportes.jsp" class="boton-menu">
                    <span class="icono"><img src=imagenes/reportes.png width="30px"></span>
                    <span class="texto-boton">Reportes</span>
                </a>
                <a href="usuarios.jsp" class="boton-menu">
                    <span class="icono"><img src=imagenes/Empleados.png width="30px"></span>
                    <span class="texto-boton">Usuarios</span>
                </a>
            </nav>


          
            <div class="seccion-cerrar">
        <button class="boton-cerrar">
            <span class="icono">
                <img src="imagenes/Cerrar_S.png" width="30px" style="filter: invert(1)">
            </span>
            <span>Cerrar Sesión</span>
        </button>
    </a>
</div>
        </aside>

        
       
       
    </div>




</body>
</html>
