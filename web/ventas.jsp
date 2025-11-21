    <%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
    <%@ page import="java.util.List" %>
    <%@ page import="java.util.ArrayList" %>
    <%@ page import="entidades.Venta" %>

    <%
        List<Venta> ventas = new ArrayList<>();
        ventas.add(new Venta(1, 1001, 5001, "Arroz Costeño", 2, 3.50, "Completado"));
        ventas.add(new Venta(2, 1001, 5002, "Aceite Primor", 1, 8.99, "Completado"));
        ventas.add(new Venta(3, 1002, 5003, "Atún Real", 3, 4.20, "Pendiente"));
        ventas.add(new Venta(4, 1003, 5004, "Fideos Don Vittorio", 5, 2.80, "Completado"));
        ventas.add(new Venta(5, 1004, 5005, "Leche Gloria", 4, 3.20, "Cancelado"));

        double totalVentas = 0;
    %>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Panel - Minimarket Los Robles</title>
    
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH" crossorigin="anonymous">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">
    
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/jspdf/2.5.1/jspdf.umd.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/jspdf-autotable/3.5.23/jspdf.plugin.autotable.min.js"></script>
    
    <style>
          @import url('https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap'); * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Poppins', sans-serif; }
.contenedor-principal { display: flex; min-height: 100vh; }
.menu-lateral { width: 260px; background: white; color: #27ae60; display: flex; flex-direction: column; box-shadow: 2px 0 10px rgba(0, 0, 0, 0.1); }
.encabezado-negocio { display: flex; align-items: center; padding: 20px; gap: 10px; border-bottom: 1px solid #eee; }
.nombre-negocio { font-weight: 600; font-size: 16px; line-height: 1.2; color: black; }
.seccion-usuario { padding: 15px 20px; display: flex; align-items: center; gap: 15px; border-bottom: 1px solid #e0e0e0; }
.foto-usuario { width: 46px; height: 46px; border-radius: 50%; background: linear-gradient(135deg, #27ae60 0%, #229954 100%); display: flex; align-items: center; justify-content: center; font-size: 20px; font-weight: bold; color: white; }
.nombre-usuario { font-size: 15px; font-weight: 600; color: black; }
.rol-usuario { font-size: 13px; color: #7f8c8d; }
.navegacion { flex: 1; padding: 15px 0; overflow-y: auto; }
.boton-menu { display: flex; align-items: center; gap: 15px; padding: 12px 20px; margin: 4px 10px; color: #303030; text-decoration: none; transition: all 0.3s ease; border-radius: 8px; cursor: pointer; }
.boton-menu .icono { display: flex; align-items: center; opacity: 0.7; }
.boton-menu:hover, .boton-menu.activo { background-color: #e8f5e9; color: #27ae60; font-weight: 600; }
.boton-menu:hover .icono, .boton-menu.activo .icono { opacity: 1; }
.seccion-cerrar { padding: 20px; border-top: 1px solid #e0e0e0; }
.boton-cerrar { display: flex; align-items: center; justify-content: center; gap: 12px; padding: 11px 16px; background-color: #a02809; color: white; border-radius: 8px; transition: all 0.3s ease; cursor: pointer; border: none; width: 100%; font-size: 15px; font-weight: 550; }
.boton-cerrar:hover { background-color: #861e04; transform: translateY(-2px); box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2); }
.contenedor-principal { display: flex; min-height: 100vh; }
.menu-lateral { width: 260px; background: white; box-shadow: 2px 0 10px rgba(0,0,0,0.1); display: flex; flex-direction: column; flex-shrink: 0; }
.encabezado-negocio { border-bottom: 1px solid #eee; }
.nombre-negocio { font-weight: 600; color: black; line-height: 1.2; }
.seccion-usuario { border-bottom: 1px solid #e0e0e0; }
.foto-usuario { width: 46px; height: 46px; border-radius: 50%; background-color: #27ae60; color: white; font-weight: bold; display: flex; align-items: center; justify-content: center; }
.navegacion { flex-grow: 1; overflow-y: auto; }
.boton-menu { color: #303030; transition: all 0.3s ease; }
.boton-menu:hover, .boton-menu.activo { background-color: #e8f5e9; color: #27ae60 !important; font-weight: 600; }
.boton-menu.activo .icono { opacity: 1; }
.boton-menu .icono { opacity: 0.7; }
.seccion-cerrar { padding: 20px; border-top: 1px solid #e0e0e0; }
.boton-cerrar { display: flex; align-items: center; justify-content: center; gap: 12px; padding: 11px 16px; background-color: #a02809; color: white; border-radius: 8px; transition: all 0.3s ease; cursor: pointer; border: none; width: 100%; font-size: 15px; font-weight: 550; }
.boton-cerrar:hover { background-color: #861e04; transform: translateY(-2px); box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2); }
.contenido-principal { flex-grow: 1; overflow-y: auto; }
.titulo-contenido { color: #2c3e50; }
.btn-crear-venta { background-color: #557c3e; border-color: #557c3e; }
.btn-crear-venta:hover { background-color: #466834; border-color: #466834; }
.btn-exportar-pdf { background-color: #3498db; border-color: #3498db; }
.btn-exportar-pdf:hover { background-color: #2980b9; border-color: #2980b9; }
.input-buscar:focus { border-color: #27ae60; box-shadow: 0 0 0 0.25rem rgba(39,174,96,0.25); }
.contenedor-tabla { box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
.tabla-datos thead { background: linear-gradient(135deg, #27ae60 0%, #229954 100%); color: white; }
.tabla-datos thead th { font-size: 12px; letter-spacing: 0.5px; }
.modal-izquierda { flex: 1; }
.modal-derecha { flex: 2; }
.tabla-detalle-venta th, .tabla-detalle-venta td { font-size: 13px; }
#modal-eliminar-venta .btn-danger { background-color: #e74c3c; border-color: #e74c3c; }
#modal-eliminar-venta .btn-danger:hover { background-color: #c0392b; border-color: #c0392b; }

    </style>
    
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
                <a href="reportes.jsp" class="boton-menu">
                    <span class="icono"><img src="imagenes/reportes.png" width="30px"></span>
                    <span class="texto-boton">Reportes</span>
                </a>
                <a href="ventas.jsp" class="boton-menu">
                    <span class="icono"><img src="imagenes/ventas.png" width="30px"></span>
                    <span class="texto-boton">Ventas</span>
                </a>
                
                <a href="productos.jsp" class="boton-menu">
                    <span class="icono"><img src="imagenes/producto.png" width="30px"></span>
                    <span class="texto-boton">Inventario</span>
                </a>
                
                <a href="usuarios.jsp" class="boton-menu activo">
                    <span class="icono"><img src="imagenes/Empleados.png" width="30px"></span>
                    <span class="texto-boton">Usuarios</span>
                </a>
            </nav>
            
            <div class="seccion-cerrar">
                <button class="boton-cerrar" onclick="cerrarSesion()">
                    <span class="icono"><img src="imagenes/Cerrar_S.png" width="30px" style="filter: invert(1)"></span>
                    <span>Cerrar Sesión</span>
                </button>
            </div>
        </aside>

        
        <main class="contenido-principal p-4">
            <h1 class="titulo-contenido mb-4">Resumen de Ventas</h1>
            
            <div class="seccion-filtros d-flex flex-wrap gap-3 mb-4 align-items-center">
                <button class="btn btn-lg btn-crear-venta" id="btn-crear-venta-principal" data-bs-toggle="modal" data-bs-target="#modal-nueva-venta">
                    Registrar Nueva Venta
                </button>
                <button class="btn btn-lg btn-exportar-pdf" id="btn-abrir-modal-exportar" data-bs-toggle="modal" data-bs-target="#modal-exportar-pdf">
                    Exportar Detalle (PDF)
                </button>
                <input type="text" id="buscarVenta" placeholder="Buscar por ID de Venta..." class="form-control input-buscar flex-fill">
            </div>

            <div class="card contenedor-tabla">
                <table id="tablaVentas" class="table table-striped tabla-datos mb-0">
                    <thead>
                        <tr>
                            <th>ID Venta</th>
                            <th>Fecha</th>
                            <th>Usuario</th>
                            <th>Subtotal</th>
                            <th>IGV</th>
                            <th>Total</th>
                            <th>Acciones</th>
                        </tr>
                    </thead>
                    <tbody id="tablaVentasBody">
                        <tr><td colspan="7" class="text-center text-muted fst-italic texto-cargando">Cargando datos...</td></tr>
                    </tbody>
                </table>
            </div>
        </main>
    </div>

    
    <div class="modal fade" id="modal-nueva-venta" tabindex="-1" aria-labelledby="modal-titulo-venta-label" aria-hidden="true">
        <div class="modal-dialog modal-xl">
            <div class="modal-content">
                <div class="modal-header">
                    <h2 class="modal-title" id="modal-titulo-venta">Registrar Nueva Venta</h2>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <input type="hidden" id="id_venta_en_edicion"> 
                    
                    <div class="d-flex contenedor-dos-columnas">
                        <div class="modal-izquierda p-3">
                            <h3 class="mb-3">Agregar Producto</h3>
                            <form id="form-agregar-producto">
                                <div class="mb-3">
                                    <label for="producto_select" class="form-label">Producto:</label>
                                    <select id="producto_select" class="form-select" required>
                                        <option value="" selected disabled>Seleccione un producto...</option>
                                    </select>
                                </div>
                                
                                <div class="mb-3">
                                    <label for="cantidad" class="form-label">Cantidad:</label>
                                    <input type="number" id="cantidad" class="form-control" value="1" min="1" required>
                                </div>
                                
                                <button type="submit" class="btn btn-success btn-agregar-item">Agregar Producto</button>
                            </form>
                        </div>
                        <div class="modal-derecha p-3 border rounded">
                            <h3 class="mb-3">Detalle de Venta</h3>
                            <div class="table-responsive">
                                <table id="tabla-detalle-venta" class="table table-sm tabla-detalle-venta">
                                    <thead class="bg-light">
                                        <tr>
                                            <th>Producto</th>
                                            <th>Cant.</th>
                                            <th>P. Unit.</th>
                                            <th>Subtotal</th>
                                            <th></th>
                                        </tr>
                                    </thead>
                                    <tbody id="tbody-detalle-venta">
                                        <tr><td colspan="5" class="text-center">Sin productos</td></tr>
                                    </tbody>
                                </table>
                            </div>
                            <div class="resumen-venta mt-4 text-end">
                                <div class="mb-1"><strong>Subtotal:</strong> S/ <span id="resumen-subtotal">0.00</span></div>
                                <div class="mb-1"><strong>IGV (18%):</strong> S/ <span id="resumen-igv">0.00</span></div>
                                <div id="resumen-total" class="mt-2"><strong>Total:</strong> S/ <span id="resumen-total-valor">0.00</span></div>
                            </div>
                            <button id="btn-finalizar-venta" class="btn btn-lg btn-success w-100 mt-4">Finalizar Venta</button>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    
    <div class="modal fade" id="modal-eliminar-venta" tabindex="-1" aria-labelledby="confirmarEliminacionLabel" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title" id="confirmarEliminacionLabel">Confirmar Eliminación</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <p>¿Estás seguro de que deseas eliminar esta venta? Esta acción no se puede deshacer.</p>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary boton-modal-cancelar" data-bs-dismiss="modal">Cancelar</button>
                    <button type="button" class="btn btn-danger boton-modal-eliminar">Eliminar Venta</button>
                </div>
            </div>
        </div>
    </div>
    
    
    <div class="modal fade" id="modal-ver-detalle" tabindex="-1" aria-labelledby="detalleVentaLabel" aria-hidden="true">
        <div class="modal-dialog modal-lg">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title" id="detalleVentaLabel">Detalle de Venta</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <div class="table-responsive">
                        <table class="table table-sm table-striped tabla-detalle-venta">
                            <thead class="bg-light">
                                <tr>
                                    <th>Producto</th>
                                    <th>Cant.</th>
                                    <th>P. Unit.</th>
                                    <th>Subtotal</th>
                                </tr>
                            </thead>
                            <tbody id="tbody-detalle-vista">
                            </tbody>
                        </table>
                    </div>
                    <div class="resumen-venta mt-4 text-end">
                        <div class="mb-1"><strong>Subtotal:</strong> S/ <span id="resumen-vista-subtotal">0.00</span></div>
                        <div class="mb-1"><strong>IGV (18%):</strong> S/ <span id="resumen-vista-igv">0.00</span></div>
                        <div id="resumen-vista-total" class="mt-2"><strong>Total:</strong> S/ <span id="resumen-vista-total-valor">0.00</span></div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    
    
    <div class="modal fade" id="modal-exportar-pdf" tabindex="-1" aria-labelledby="exportarPdfLabel" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title" id="exportarPdfLabel">Exportar Detalle de Venta</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <form id="form-exportar-pdf">
                        <div class="mb-3">
                            <label for="exportar-venta-id" class="form-label">ID de Venta:</label>
                            <input type="number" id="exportar-venta-id" class="form-control" placeholder="Ingrese el ID de la venta" required>
                        </div>
                        <button type="submit" class="btn btn-primary boton-guardar w-100">Exportar PDF</button>
                    </form>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js" integrity="sha384-YvpcrYf0tY3lHB60NNkmXc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eN7N6jIeHz" crossorigin="anonymous"></script>

    <script>
    
    const IGV_TASA = 0.18;

    const dummyProductos = [
        { id_producto: 101, nombre: "Gaseosa 3L", subtotal: 10.50 },
        { id_producto: 102, nombre: "Arroz Costeño 1Kg", subtotal: 4.80 },
        { id_producto: 103, nombre: "Aceite Primor 1L", subtotal: 8.50 },
        { id_producto: 104, nombre: "Lejía Clorox 1L", subtotal: 5.20 },
        { id_producto: 105, nombre: "Yogurt Gloria Fresa 1L", subtotal: 7.00 }
    ];
    
    let dummyVentas = [
        { id_venta: 1, fecha: "15/11/2025", usuario: "Juan Pérez", subtotal: 23.80, igv: 4.28, total: 28.08, 
          detalle: [ 
            {id_producto: 102, nombre: "Arroz Costeño 1Kg", cantidad: 1, subtotal_unitario: 4.80, subtotal_item: 4.80}, 
            {id_producto: 103, nombre: "Aceite Primor 1L", cantidad: 1, subtotal_unitario: 8.50, subtotal_item: 8.50},
            {id_producto: 101, nombre: "Gaseosa 3L", cantidad: 1, subtotal_unitario: 10.50, subtotal_item: 10.50}
          ] 
        }
    ];
    
    let detalleTemporal = [];

    const tbodyVentas = document.getElementById('tablaVentasBody');
    // Referencias a Modales usando el API de Bootstrap
    const modalNuevaVentaEl = document.getElementById('modal-nueva-venta');
    const modalEliminarVentaEl = document.getElementById('modal-eliminar-venta');
    const modalVerDetalleEl = document.getElementById('modal-ver-detalle');
    const modalExportarPdfEl = document.getElementById('modal-exportar-pdf');
    
    const modalNuevaVenta = new bootstrap.Modal(modalNuevaVentaEl);
    const modalEliminarVenta = new bootstrap.Modal(modalEliminarVentaEl);
    const modalVerDetalle = new bootstrap.Modal(modalVerDetalleEl);
    const modalExportarPdf = new bootstrap.Modal(modalExportarPdfEl);

    const modalTituloVenta = document.getElementById('modal-titulo-venta');
    const inputIdVentaEdicion = document.getElementById('id_venta_en_edicion');
    
    const formAgregarProducto = document.getElementById('form-agregar-producto');
    const tbodyDetalleVenta = document.getElementById('tbody-detalle-venta');
    const btnFinalizarVenta = document.getElementById('btn-finalizar-venta');
    
    const spanSubtotal = document.getElementById('resumen-subtotal');
    const spanIgv = document.getElementById('resumen-igv');
    const spanTotal = document.getElementById('resumen-total-valor');
    
    const formExportarPdf = document.getElementById('form-exportar-pdf');

    const btnConfirmarEliminar = modalEliminarVentaEl.querySelector('.boton-modal-eliminar');
    const btnCancelarEliminar = modalEliminarVentaEl.querySelector('.boton-modal-cancelar');
    
    const selectProducto = document.getElementById('producto_select'); // Nuevo selector
    
    let idParaEliminar = null;

    // --- Funciones de Control de Modales (Usando API de Bootstrap) ---
    function cerrarModalNuevaVenta() { 
        modalNuevaVenta.hide();
        formAgregarProducto.reset();
        document.getElementById('cantidad').value = 1;
        inputIdVentaEdicion.value = "";
        detalleTemporal = [];
    }

    // Usar eventos de Bootstrap para resetear los modales
    modalNuevaVentaEl.addEventListener('hidden.bs.modal', function () {
        // Asegura que el estado se resetee al cerrar
        if (!inputIdVentaEdicion.value) { // Solo si no estamos en medio de una edición no guardada
             detalleTemporal = [];
             actualizarListaDetalle();
        }
    });

    // Función para poblar el select con los productos disponibles
    function poblarSelectProductos() {
        dummyProductos.forEach(p => {
            const option = document.createElement('option');
            // Almacenamos el ID del producto en el valor de la opción
            option.value = p.id_producto; 
            option.textContent = `${p.nombre} (S/ ${p.subtotal.toFixed(2)})`;
            selectProducto.appendChild(option);
        });
    }


    function cargarVentas() {
        tbodyVentas.innerHTML = '';
        if (dummyVentas.length === 0) {
            tbodyVentas.innerHTML = '<tr><td colspan="7" class="text-center text-muted fst-italic texto-vacio">No hay ventas registradas</td></tr>';
            return;
        }
        
        const filtro = document.getElementById('buscarVenta').value.toLowerCase();
        const ventasFiltradas = dummyVentas.filter(v => String(v.id_venta).includes(filtro));
        
        ventasFiltradas.forEach(venta => {
            const tr = document.createElement('tr');
            tr.innerHTML = `
                <td>${venta.id_venta}</td>
                <td>${venta.fecha}</td>
                <td>${venta.usuario}</td>
                <td>S/ ${venta.subtotal.toFixed(2)}</td>
                <td>S/ ${venta.igv.toFixed(2)}</td>
                <td>S/ ${venta.total.toFixed(2)}</td>
                <td>
                    <button class="btn btn-sm btn-info btn-ver-detalle" data-id="${venta.id_venta}" title="Ver Detalle" data-bs-toggle="modal" data-bs-target="#modal-ver-detalle">👁️</button>
                    <button class="btn btn-sm btn-warning btn-editar" data-id="${venta.id_venta}" title="Editar" data-bs-toggle="modal" data-bs-target="#modal-nueva-venta">✏️</button>
                    <button class="btn btn-sm btn-danger btn-eliminar" data-id="${venta.id_venta}" title="Eliminar" data-bs-toggle="modal" data-bs-target="#modal-eliminar-venta">🗑️</button>
                </td>
            `;
            tbodyVentas.appendChild(tr);
        });
    }

    function actualizarListaDetalle() {
        tbodyDetalleVenta.innerHTML = '';
        let subtotalGeneral = 0;
        
        if (detalleTemporal.length === 0) {
            tbodyDetalleVenta.innerHTML = '<tr><td colspan="5" class="text-center">Sin productos</td></tr>';
        }

        detalleTemporal.forEach(item => {
            const tr = document.createElement('tr');
            tr.innerHTML = `
                <td>${item.nombre}</td>
                <td>${item.cantidad}</td>
                <td>S/ ${item.subtotal_unitario.toFixed(2)}</td>
                <td>S/ ${item.subtotal_item.toFixed(2)}</td>
                <td><button class="btn btn-sm btn-danger btn-eliminar" style="font-size: 12px; padding: 2px 6px;" data-id="${item.id_producto}" title="Quitar">X</button></td>
            `;
            tbodyDetalleVenta.appendChild(tr);
            subtotalGeneral += item.subtotal_item;
        });
        
        const igv = subtotalGeneral * IGV_TASA;
        const total = subtotalGeneral + igv;
        
        spanSubtotal.textContent = subtotalGeneral.toFixed(2);
        spanIgv.textContent = igv.toFixed(2);
        spanTotal.textContent = total.toFixed(2);
    }
    
    function poblarModalDetalle(venta) {
        const tbody = document.getElementById('tbody-detalle-vista');
        tbody.innerHTML = '';
        
        if (!venta.detalle || venta.detalle.length === 0) {
            tbody.innerHTML = '<tr><td colspan="4" class="text-center">No se encontró detalle</td></tr>';
        } else {
            venta.detalle.forEach(item => {
                const tr = document.createElement('tr');
                tr.innerHTML = `
                    <td>${item.nombre}</td>
                    <td>${item.cantidad}</td>
                    <td>S/ ${item.subtotal_unitario.toFixed(2)}</td>
                    <td>S/ ${item.subtotal_item.toFixed(2)}</td>
                `;
                tbody.appendChild(tr);
            });
        }
        
        document.getElementById('resumen-vista-subtotal').textContent = venta.subtotal.toFixed(2);
        document.getElementById('resumen-vista-igv').textContent = venta.igv.toFixed(2);
        document.getElementById('resumen-vista-total-valor').textContent = venta.total.toFixed(2);
    }
    
    // --- Event Listeners ---

    // 1. Agregar/Editar Producto en el Detalle Temporal
    formAgregarProducto.addEventListener('submit', (e) => {
        e.preventDefault();
        
        const selectedId = selectProducto.value;
        const cantidad = parseInt(document.getElementById('cantidad').value);
        
        // Validación: Asegurarse de que se ha seleccionado un producto
        if (!selectedId) {
            alert("Por favor, seleccione un producto.");
            return;
        }
        
        const id = parseInt(selectedId);
        
        const producto = dummyProductos.find(p => p.id_producto === id);
        if (!producto) {
            // Esto no debería pasar si el select se pobló bien, pero es una buena práctica
            alert("Error: ID de producto no válido.");
            return;
        }
        
        const itemExistente = detalleTemporal.find(item => item.id_producto === id);
        
        if (itemExistente) {
            itemExistente.cantidad += cantidad;
            itemExistente.subtotal_item = itemExistente.subtotal_unitario * itemExistente.cantidad;
        } else {
            detalleTemporal.push({
                id_producto: producto.id_producto,
                nombre: producto.nombre,
                cantidad: cantidad,
                subtotal_unitario: producto.subtotal,
                subtotal_item: producto.subtotal * cantidad
            });
        }
        
        actualizarListaDetalle();
        // Resetear solo la cantidad y forzar el select a "Seleccione..."
        formAgregarProducto.reset();
        document.getElementById('cantidad').value = 1;
    });
    
    // 2. Quitar Producto del Detalle Temporal
    tbodyDetalleVenta.addEventListener('click', (e) => {
        if (e.target.classList.contains('btn-eliminar')) {
            const id = parseInt(e.target.dataset.id);
            detalleTemporal = detalleTemporal.filter(item => item.id_producto !== id);
            actualizarListaDetalle();
        }
    });

    // 3. Finalizar / Guardar Venta
    btnFinalizarVenta.addEventListener('click', () => {
        if (detalleTemporal.length === 0) {
            alert("Agregue al menos un producto.");
            return;
        }
        
        const subtotal = parseFloat(spanSubtotal.textContent);
        const igv = parseFloat(spanIgv.textContent);
        const total = parseFloat(spanTotal.textContent);
        const idVentaEditando = inputIdVentaEdicion.value;
        
        if (idVentaEditando) {
            const index = dummyVentas.findIndex(v => v.id_venta == idVentaEditando);
            if (index > -1) {
                dummyVentas[index].subtotal = subtotal;
                dummyVentas[index].igv = igv;
                dummyVentas[index].total = total;
                dummyVentas[index].detalle = detalleTemporal;
                alert("Venta " + idVentaEditando + " actualizada.");
            }
        } else {
            const nuevaVenta = {
                id_venta: new Date().getTime(),
                fecha: new Date().toLocaleDateString(),
                usuario: "Juan Pérez",
                subtotal: subtotal,
                igv: igv,
                total: total,
                detalle: detalleTemporal
            };
            dummyVentas.push(nuevaVenta);
            alert("Venta registrada con ID: " + nuevaVenta.id_venta);
        }
        
        cerrarModalNuevaVenta();
        cargarVentas();
    });

    // 4. Delegación de Eventos en Tabla (Ver/Editar/Eliminar)
    tbodyVentas.addEventListener('click', function(e) {
        const target = e.target.closest('[data-id]');
        if (!target) return;
        
        const idVenta = target.dataset.id;
        const venta = dummyVentas.find(v => v.id_venta == idVenta);
        if (!venta) return;

        if (target.classList.contains('btn-editar')) {
            modalTituloVenta.textContent = "Editar Venta (ID: " + venta.id_venta + ")";
            btnFinalizarVenta.textContent = "Guardar Cambios";
            inputIdVentaEdicion.value = venta.id_venta;
            // Clonar el detalle para edición
            detalleTemporal = JSON.parse(JSON.stringify(venta.detalle)); 
            actualizarListaDetalle();
            modalNuevaVenta.show();
        }

        if (target.classList.contains('btn-eliminar')) {
            idParaEliminar = idVenta;
            modalEliminarVenta.show();
        }
        
        if (target.classList.contains('btn-ver-detalle')) {
            poblarModalDetalle(venta);
            modalVerDetalle.show();
        }
    });
    
    // 5. Confirmar Eliminación
    btnConfirmarEliminar.addEventListener('click', () => {
        if (idParaEliminar) {
            dummyVentas = dummyVentas.filter(v => v.id_venta != idParaEliminar);
            alert('Venta ' + idParaEliminar + ' eliminada.');
            cargarVentas();
        }
        modalEliminarVenta.hide();
    });

    // 6. Exportar PDF
    formExportarPdf.addEventListener('submit', (e) => {
        e.preventDefault();
        const idVenta = document.getElementById('exportar-venta-id').value;
        if (!idVenta) {
            alert("Por favor, ingrese un ID de venta.");
            return;
        }
        
        const venta = dummyVentas.find(v => v.id_venta == idVenta);
        if (!venta) {
            alert("No se encontró ninguna venta con el ID: " + idVenta);
            return;
        }
        
        const { jsPDF } = window.jspdf;
        const doc = new jsPDF();
        
        doc.setFontSize(18);
        doc.text("Detalle de Venta", 14, 22);
        
        doc.setFontSize(11);
        doc.setTextColor(100);
        doc.text(`Venta ID: ${venta.id_venta}`, 14, 32);
        doc.text(`Fecha: ${venta.fecha}`, 14, 39);
        doc.text(`Usuario: ${venta.usuario}`, 14, 46);
        
        const head = [['Producto', 'Cantidad', 'P. Unitario', 'Subtotal']];
        const body = venta.detalle.map(item => [
            item.nombre,
            item.cantidad,
            `S/ ${item.subtotal_unitario.toFixed(2)}`,
            `S/ ${item.subtotal_item.toFixed(2)}`
        ]);

        doc.autoTable({
            head: head,
            body: body,
            startY: 55,
            theme: 'striped',
            headStyles: {
                fillColor: '#27ae60'
            }
        });
        
        const finalY = doc.autoTable.previous.finalY;
        
        doc.setFontSize(12);
        doc.setFont("helvetica", "normal");
        doc.text(`Subtotal: S/ ${venta.subtotal.toFixed(2)}`, 140, finalY + 10);
        doc.text(`IGV (18%): S/ ${venta.igv.toFixed(2)}`, 140, finalY + 17);
        doc.setFont("helvetica", "bold");
        doc.text(`Total: S/ ${venta.total.toFixed(2)}`, 140, finalY + 24);

        doc.save(`Detalle_Venta_${venta.id_venta}.pdf`);
        modalExportarPdf.hide();
        formExportarPdf.reset();
    });
    
    document.getElementById('buscarVenta').addEventListener('input', cargarVentas);
    
    // 7. Inicialización
    window.addEventListener('load', () => {
        cargarVentas();
        poblarSelectProductos(); // Cargar productos al iniciar
    });

    // Funciones de menú (Mantenidas)
    function cerrarSesion() {
        if(confirm('¿Estás seguro que deseas cerrar sesión?')) {
            alert('Cerrando sesión...');
        }
    }
    
    // Marcar el botón de menú activo al cargar
    const botonesMenu = document.querySelectorAll('.boton-menu');
    botonesMenu.forEach(boton => {
        if (boton.href.includes("Ventas.html")) {
            boton.classList.add('activo');
        } else {
             boton.classList.remove('activo');
        }
    });

    </script>

</body>
</html>