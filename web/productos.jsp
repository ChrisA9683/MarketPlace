<%-- 
    Document   : productos
    Created on : 21 oct 2025, 19:18:55
    Author     : CRISTIAN
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Panel - Gestión de Inventario</title>
    
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">
    
    <style>
      @import url('https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap');
*{margin:0;padding:0;box-sizing:border-box;}
body{font-family:'Poppins','Segoe UI',Tahoma,Geneva,Verdana,sans-serif;background-color:#f5f5f5;}
.contenedor-principal{display:flex;min-height:100vh;}
.menu-lateral{width:260px;background:white;color:#27ae60;display:flex;flex-direction:column;box-shadow:2px 0 10px rgba(0,0,0,0.1);flex-shrink:0;}
.encabezado-negocio{display:flex;align-items:center;padding:20px;gap:10px;border-bottom:1px solid #eee;}
.nombre-negocio{font-weight:600;font-size:16px;line-height:1.2;color:black;}
.seccion-usuario{padding:15px 20px;display:flex;align-items:center;gap:15px;border-bottom:1px solid #e0e0e0;}
.foto-usuario{width:46px;height:46px;border-radius:50%;background:linear-gradient(135deg,#27ae60 0%,#229954 100%);display:flex;align-items:center;justify-content:center;font-size:20px;font-weight:bold;color:white;}
.nombre-usuario{font-size:15px;font-weight:600;color:black;}
.rol-usuario{font-size:13px;color:#7f8c8d;}
.navegacion{flex:1;padding:15px 0;overflow-y:auto;}
.boton-menu{display:flex;align-items:center;gap:15px;padding:12px 20px;margin:4px 10px;color:#303030;text-decoration:none;transition:all 0.3s ease;border-radius:8px;cursor:pointer;}
.boton-menu .icono{display:flex;align-items:center;opacity:0.7;}
.boton-menu:hover,.boton-menu.activo{background-color:#e8f5e9;color:#27ae60;font-weight:600;}
.boton-menu:hover .icono,.boton-menu.activo .icono{opacity:1;}
.seccion-cerrar{padding:20px;border-top:1px solid #e0e0e0;}
.boton-cerrar{display:flex;align-items:center;justify-content:center;gap:12px;padding:11px 16px;background-color:#a02809;color:white;border-radius:8px;transition:all 0.3s ease;cursor:pointer;border:none;width:100%;font-size:15px;font-weight:550;}
.boton-cerrar:hover{background-color:#861e04;transform:translateY(-2px);box-shadow:0 4px 8px rgba(0,0,0,0.2);}
.contenido-principal{flex:1;padding:30px;overflow-y:auto;}
.titulo-contenido{font-size:28px;color:#2c3e50;margin-bottom:20px;font-weight:600;}
.seccion-filtros{display:flex;gap:15px;margin-bottom:20px;align-items:center;flex-wrap:wrap;}
.btn-crear-item{padding:12px 25px;background-color:#557c3e;color:white;border:none;border-radius:8px;font-size:14px;font-weight:600;cursor:pointer;transition:all 0.3s ease;}
.btn-crear-item:hover{background-color:#466834;}
.input-buscar,.select-filtro{padding:12px 20px;border:2px solid #e0e0e0;border-radius:8px;font-size:14px;font-family:'Poppins',sans-serif;transition:all 0.3s ease;}
#buscarItem{flex:1 1 200px;}
.select-filtro{-webkit-appearance:none;-moz-appearance:none;appearance:none;background-image:url('data:image/svg+xml;charset=US-ASCII,%3Csvg%20width%3D%2220%22%20height%3D%2220%22%20xmlns%3D%22http%3A%2F%2Fwww.w3.org%2F2000%2Fsvg%22%20viewBox%3D%220%200%2020%2020%22%20fill%3D%22%23555%22%3E%3Cpath%20d%3D%22M5%208l5%205%205-5H5z%22%2F%3E%3C%2Fsvg%3E');background-repeat:no-repeat;background-position:right 12px center;background-size:1em;padding-right:40px;flex:1 1 200px;cursor:pointer;}
.input-buscar:focus,.select-filtro:focus{outline:none;border-color:#27ae60;box-shadow:0 0 0 3px rgba(39,174,96,0.1);}
.contenedor-tabla{background:white;border-radius:10px;box-shadow:0 2px 10px rgba(0,0,0,0.1);overflow:hidden;overflow-x:auto;}
.tabla-datos{width:100%;min-width:600px;border-collapse:collapse;font-size:14px;}
.tabla-datos thead{background:linear-gradient(135deg,#27ae60 0%,#229954 100%);color:white;}
.tabla-datos thead th{padding:15px 12px;text-align:left;font-weight:600;text-transform:uppercase;font-size:12px;letter-spacing:0.5px;}
.tabla-datos tbody tr{border-bottom:1px solid #f0f0f0;transition:all 0.2s ease;}
.tabla-datos tbody tr:hover{background-color:#f8f9fa;}
.tabla-datos tbody td{padding:12px;color:#2c3e50;}
.texto-cargando,.texto-vacio{text-align:center;padding:40px !important;color:#7f8c8d;font-style:italic;}
.btn-accion{padding:6px 10px;border:none;border-radius:5px;cursor:pointer;font-size:16px;transition:all 0.2s ease;margin:0 3px;color:white;}
.btn-accion:hover{transform:scale(1.1);}
.btn-editar{background-color:#f39c12;}
.btn-editar:hover{background-color:#e67e22;}
.btn-eliminar{background-color:#e74c3c;}
.btn-eliminar:hover{background-color:#c0392b;}
.modal-superposicion{display:none;position:fixed;z-index:1000;left:0;top:0;width:100%;height:100%;background-color:rgba(0,0,0,0.5);justify-content:center;align-items:center;}
.modal-contenido{background-color:#fff;padding:25px;border-radius:10px;box-shadow:0 5px 15px rgba(0,0,0,0.3);width:90%;max-width:450px;position:relative;animation:aparecer 0.3s ease-out;}
@keyframes aparecer{from{transform:scale(0.9);opacity:0;}to{transform:scale(1);opacity:1;}}
.modal-cerrar{position:absolute;top:10px;right:15px;font-size:28px;font-weight:bold;color:#aaa;cursor:pointer;}
.modal-cerrar:hover{color:#333;}
.modal-contenido h2{margin-top:0;margin-bottom:20px;}
.modal-contenido p{margin-bottom:20px;color:#555;}
.modal-contenido label{display:block;margin-bottom:5px;font-weight:500;color:#333;}
.modal-contenido input[type="text"],.modal-contenido input[type="number"],.modal-contenido select{width:100%;padding:10px;margin-bottom:15px;border:1px solid #ccc;border-radius:5px;box-sizing:border-box;font-family:'Poppins',sans-serif;font-size:14px;}
.boton-guardar{width:100%;padding:12px;background-color:#557c3e;color:white;border:none;border-radius:8px;cursor:pointer;font-size:16px;font-weight:600;}
.boton-guardar:hover{background-color:#466834;}
.modal-eliminar-botones{display:flex;gap:10px;justify-content:flex-end;margin-top:20px;}
.boton-modal-eliminar,.boton-modal-cancelar{padding:10px 20px;border:none;border-radius:8px;cursor:pointer;font-size:15px;font-weight:600;}
.boton-modal-eliminar{background-color:#d9534f;color:white;}
.boton-modal-eliminar:hover{background-color:#c9302c;}
.boton-modal-cancelar{background-color:#eee;color:#333;}
.boton-modal-cancelar:hover{background-color:#ddd;}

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
                
                <a href="productos.jsp" class="boton-menu activo">
                    <span class="icono"><img src="imagenes/producto.png" width="30px"></span>
                    <span class="texto-boton">Inventario</span>
                </a>
                
                <a href="usuarios.jsp" class="boton-menu">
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

        
        <main class="contenido-principal">
            <h1 class="titulo-contenido">Gestión de Inventario</h1>
            
            <div class="seccion-filtros">
                <button class="btn-crear-item" id="boton-crear-item">Crear Item</button>
                <input type="text" id="buscarItem" placeholder="Buscar por nombre..." class="input-buscar">
                <select id="filtroCategoria" class="input-buscar select-filtro">
                    <option value="">Todas las Categorías</option>
                    </select>
            </div>

            <div class="contenedor-tabla">
                <table id="tablaInventario" class="tabla-datos">
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Nombre</th>
                            <th>Categoría</th>
                            <th>Cantidad (Stock)</th>
                            <th>Precio Actual (S/)</th>
                            <th>Acciones</th>
                        </tr>
                    </thead>
                    <tbody id="tablaInventarioBody">
                        <tr><td colspan="6" class="texto-cargando">Cargando...</td></tr>
                    </tbody>
                </table>
            </div>
        </main>
    </div>

    <div id="modal-item" class="modal-superposicion">
        <div class="modal-contenido">
            <span class="modal-cerrar">&times;</span>
            <h2 id="modal-titulo">Crear Item</h2>
            <form id="formulario-item">
                <input type="hidden" id="id_item">
                
                <label for="nombre">Nombre Item:</label>
                <input type="text" id="nombre" name="nombre" placeholder="Ej: Gaseosa 3L" required>
                
                <label for="categoria">Categoría:</label>
                <input type="text" id="categoria" name="categoria" placeholder="Ej: Bebidas" required>
                
                <label for="cantidad">Cantidad (Stock):</label>
                <input type="number" id="cantidad" name="cantidad" placeholder="Ej: 50" required>

                <label for="precio">Precio Actual (S/):</label>
                <input type="text" id="precio" name="precio" placeholder="Ej: 12.40" required pattern="\d+(\.\d{1,2})?"> 
                
                <button type="submit" class="boton-guardar">Guardar Cambios</button>
            </form>
        </div>
    </div>

    <div id="modal-eliminar" class="modal-superposicion">
        <div class="modal-contenido">
            <span class="modal-cerrar">&times;</span>
            <h2>Confirmar Eliminación</h2>
            <p>¿Estás seguro de que deseas eliminar este item? Esta acción no se puede deshacer.</p>
            <div class="modal-eliminar-botones">
                <button class="boton-modal-cancelar">Cancelar</button>
                <button class="boton-modal-eliminar">Eliminar</button>
            </div>
        </div>
    </div>


    <script>
    
    // Configuración inicial de datos (simulación de base de datos)
    const dummyInventario = [
        { id_item: 101, nombre: "Gaseosa 3L", categoria: "Bebidas", cantidad: 50, precio: 12.40 },
        { id_item: 102, nombre: "Arroz Costeño 1Kg", categoria: "Abarrotes", cantidad: 120, precio: 5.70 },
        { id_item: 103, nombre: "Aceite Primor 1L", categoria: "Abarrotes", cantidad: 80, precio: 10.00 },
        { id_item: 104, nombre: "Lejía Clorox 1L", categoria: "Limpieza", cantidad: 60, precio: 6.10 },
        { id_item: 105, nombre: "Yogurt Gloria Fresa 1L", categoria: "Lácteos", cantidad: 45, precio: 8.30 }
    ];
    
    // Referencias DOM
    const tbody = document.getElementById('tablaInventarioBody');
    const comboCategorias = document.getElementById('filtroCategoria');

    const modalItem = document.getElementById('modal-item');
    const modalTitulo = document.getElementById('modal-titulo');
    const modalForm = document.getElementById('formulario-item');
    const inputId = document.getElementById('id_item');
    const inputNombre = document.getElementById('nombre');
    const inputCategoria = document.getElementById('categoria');
    const inputCantidad = document.getElementById('cantidad');
    const inputPrecio = document.getElementById('precio');
    
    const botonCrear = document.getElementById('boton-crear-item');
    const botonesCerrarModal = document.querySelectorAll('.modal-cerrar');
    
    const modalEliminar = document.getElementById('modal-eliminar');
    const botonConfirmarEliminar = document.querySelector('.boton-modal-eliminar');
    const botonCancelarEliminar = document.querySelector('.boton-modal-cancelar');
    
    const inputBuscar = document.getElementById('buscarItem');

    let filaParaEliminar = null;
    let idParaEliminar = null;

    // --- FUNCIONES DE CONTROL DE MODALES ---
    function abrirModal(modal) { modal.style.display = 'flex'; }
    function cerrarModal(modal) { modal.style.display = 'none'; }
    
    function cerrarModalItem() {
        cerrarModal(modalItem);
        modalForm.reset();
        inputId.value = '';
    }
    
    function cerrarModalEliminar() {
        cerrarModal(modalEliminar);
        filaParaEliminar = null;
        idParaEliminar = null;
    }

    // --- LÓGICA PRINCIPAL ---

    function cargarInventario() {
        tbody.innerHTML = '<tr><td colspan="6" class="texto-cargando">Cargando datos...</td></tr>';
        
        // Simulación de carga asíncrona (500ms)
        setTimeout(() => {
            mostrarInventario(dummyInventario);
            popularFiltroCategorias(dummyInventario);
        }, 500);
    }

    function popularFiltroCategorias(items) {
        // Obtiene categorías únicas
        const categorias = [...new Set(items.map(p => p.categoria))];
        
        // Limpia y añade la opción predeterminada
        comboCategorias.innerHTML = '<option value="">Todas las Categorías</option>';
        
        // Agrega las categorías encontradas
        categorias.sort().forEach(cat => {
            const option = document.createElement('option');
            option.value = cat;
            option.textContent = cat;
            comboCategorias.appendChild(option);
        });
    }

    function mostrarInventario(items) {
        tbody.innerHTML = '';
        
        // Aplicar Filtros
        const filtroNombre = inputBuscar.value.toLowerCase();
        const filtroCategoria = comboCategorias.value;
        
        const itemsFiltrados = items.filter(p => {
            const matchNombre = p.nombre.toLowerCase().includes(filtroNombre);
            const matchCategoria = !filtroCategoria || p.categoria === filtroCategoria;
            return matchNombre && matchCategoria;
        });

        // Manejo de tabla vacía
        if (itemsFiltrados.length === 0) {
            tbody.innerHTML = '<tr><td colspan="6" class="texto-vacio">No hay items que coincidan</td></tr>';
            return;
        }
        
        // Renderizar filas
        itemsFiltrados.forEach(p => {
            const tr = document.createElement('tr');
            tr.innerHTML = `
                <td>${p.id_item}</td>
                <td>${p.nombre}</td>
                <td>${p.categoria}</td>
                <td>${p.cantidad}</td>
                <td>S/ ${p.precio.toFixed(2)}</td>
                <td>
                    <button class="btn-accion btn-editar" data-id="${p.id_item}" title="Editar">✏️</button>
                    <button class="btn-accion btn-eliminar" data-id="${p.id_item}" title="Eliminar">🗑️</button>
                </td>
            `;
            tbody.appendChild(tr);
        });
    }

    // --- MANEJO DE EVENTOS ---

    // 1. Abrir modal de creación
    botonCrear.addEventListener('click', () => {
        modalTitulo.textContent = 'Crear Item';
        cerrarModalItem(); // Asegurar que el formulario esté limpio
        abrirModal(modalItem);
    });

    // 2. Delegación de eventos para Editar/Eliminar
    tbody.addEventListener('click', function(e) {
        const target = e.target.closest('.btn-accion');
        if (!target) return;
        
        const id = target.dataset.id;
        const item = dummyInventario.find(p => p.id_item == id);
        if (!item) return;

        if (target.classList.contains('btn-editar')) {
            modalTitulo.textContent = 'Editar Item';
            
            // Llenar formulario
            inputId.value = item.id_item;
            inputNombre.value = item.nombre;
            inputCategoria.value = item.categoria;
            inputCantidad.value = item.cantidad;
            inputPrecio.value = item.precio.toFixed(2);
            
            abrirModal(modalItem);
        }

        if (target.classList.contains('btn-eliminar')) {
            idParaEliminar = id;
            abrirModal(modalEliminar);
        }
    });

    // 3. Confirmar Eliminación
    botonConfirmarEliminar.addEventListener('click', () => {
        if (idParaEliminar) {
            // Eliminar de dummyInventario
            const index = dummyInventario.findIndex(p => p.id_item == idParaEliminar);
            if (index > -1) {
                dummyInventario.splice(index, 1);
            }
            
            alert(`Item ${idParaEliminar} eliminado (simulación).`);
            mostrarInventario(dummyInventario);
            popularFiltroCategorias(dummyInventario);
        }
        cerrarModalEliminar();
    });

    // 4. Guardar/Actualizar Item
    modalForm.addEventListener('submit', (e) => {
        e.preventDefault();
        
        const id = inputId.value;
        const nuevoPrecio = parseFloat(inputPrecio.value);

        const nuevoItem = {
            id_item: id ? parseInt(id) : new Date().getTime(),
            nombre: inputNombre.value,
            categoria: inputCategoria.value,
            cantidad: parseInt(inputCantidad.value),
            precio: isNaN(nuevoPrecio) ? 0 : nuevoPrecio
        };

        if (id) {
            // Actualizar
            const index = dummyInventario.findIndex(p => p.id_item == id);
            dummyInventario[index] = nuevoItem;
            alert(`Item ${id} actualizado (simulación).`);
        } else {
            // Crear
            dummyInventario.push(nuevoItem);
            alert(`Nuevo item "${nuevoItem.nombre}" creado (simulación).`);
        }
        
        cerrarModalItem();
        mostrarInventario(dummyInventario);
        popularFiltroCategorias(dummyInventario);
    });
    
    // 5. Filtrado
    inputBuscar.addEventListener('input', () => mostrarInventario(dummyInventario));
    comboCategorias.addEventListener('change', () => mostrarInventario(dummyInventario));

    // 6. Cierre de modales
    botonCancelarEliminar.addEventListener('click', cerrarModalEliminar);

    botonesCerrarModal.forEach(boton => {
        boton.addEventListener('click', (e) => {
            if (e.target.closest('#modal-item')) {
                cerrarModalItem();
            } else if (e.target.closest('#modal-eliminar')) {
                cerrarModalEliminar();
            }
        });
    });

    window.addEventListener('click', (e) => {
        if (e.target == modalItem) {
            cerrarModalItem();
        }
        if (e.target == modalEliminar) {
            cerrarModalEliminar();
        }
    });

    // 7. Cierre de sesión (función de ejemplo)
    function cerrarSesion() {
        if(confirm('¿Estás seguro que deseas cerrar sesión?')) {
            alert('Cerrando sesión...');
            // Redirigir a la página de login aquí
        }
    }
    
    // 8. Inicialización al cargar la página
    window.addEventListener('load', function() {
        cargarInventario();
    });
</script>

</body>
</html>