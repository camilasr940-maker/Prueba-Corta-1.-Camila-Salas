<%-- 
    Document   : index
    Created on : 27 oct 2025, 1:52:37 p. m.
    Author     : camil
--%>
<%@page import="java.sql.*, java.util.ArrayList, com.crud.db.ConexionDB, com.crud.modelo.Libro"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>CRUD de Libros - Leer</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <div class="container my-5">
        <h1 class="mb-4">📚 Listado de Libros (CRUD)</h1>
        
        <a href="form_libro.jsp" class="btn btn-primary mb-3">
            <i class="bi bi-plus-circle"></i> Crear Nuevo Libro
        </a>
        
        <%
            String mensaje = (String) session.getAttribute("mensaje");
            if (mensaje != null) {
        %>
            <div class="alert alert-success alert-dismissible fade show" role="alert">
                <%= mensaje %>
                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
            </div>
        <%
                session.removeAttribute("mensaje"); 
            }
        %>
        
        <div class="row row-cols-1 row-cols-md-3 g-4">
            <%
                Connection conn = null;
                PreparedStatement ps = null;
                ResultSet rs = null;
                ArrayList<Libro> libros = new ArrayList<>();
                
                try {
                    conn = ConexionDB.conectar();
                    String sql = "SELECT id, titulo, autor, sinopsis, imagen_url FROM libros ORDER BY id DESC";
                    ps = conn.prepareStatement(sql);
                    rs = ps.executeQuery();
                    
                    while (rs.next()) {
                        Libro libro = new Libro(
                            rs.getInt("id"),
                            rs.getString("titulo"),
                            rs.getString("autor"),
                            rs.getString("sinopsis"),
                            rs.getString("imagen_url")
                        );
                        libros.add(libro);
                    }
                } catch (SQLException e) {
                    out.println("<div class='alert alert-danger'>Error al conectar/consultar: " + e.getMessage() + "</div>");
                    e.printStackTrace();
                } finally {
                   
                    if (rs != null) rs.close();
                    if (ps != null) ps.close();
                    ConexionDB.cerrar(conn);
                }

               
                if (libros.isEmpty()) {
            %>
                <div class="col-12"><p class="text-muted">No hay libros registrados.</p></div>
            <%
                } else {
                    for (Libro libro : libros) {
            %>
                <div class="col">
                    <div class="card h-100 shadow-sm">
                        <img src="<%= libro.getImagenUrl().isEmpty() ? "https://via.placeholder.com/400x250?text=Sin+Imagen" : libro.getImagenUrl() %>" 
                             class="card-img-top" alt="<%= libro.getTitulo() %>" 
                             style="height: 250px; object-fit: cover;">
                        
                        <div class="card-body d-flex flex-column">
                            <h5 class="card-title text-primary"><%= libro.getTitulo() %></h5>
                            <p class="card-subtitle mb-2 text-muted">Autor: **<%= libro.getAutor() %>**</p>
                            <p class="card-text flex-grow-1"><%= libro.getSinopsis().length() > 100 ? libro.getSinopsis().substring(0, 100) + "..." : libro.getSinopsis() %></p>
                            
                            <div class="mt-3">
                                <a href="form_libro.jsp?id=<%= libro.getId() %>" class="btn btn-sm btn-warning me-2">
                                    Editar
                                </a>
                                <a href="procesar_crud.jsp?accion=eliminar&id=<%= libro.getId() %>" 
                                   class="btn btn-sm btn-danger" 
                                   onclick="return confirm('¿Estás seguro de que deseas eliminar este libro?');">
                                    Eliminar
                                </a>
                            </div>
                        </div>
                    </div>
                </div>
            <%
                    }
                }
            %>
        </div>
    </div>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>