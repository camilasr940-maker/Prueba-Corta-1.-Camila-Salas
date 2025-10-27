<%-- 
    Document   : form_libro
    Created on : 27 oct 2025, 1:54:43 p. m.
    Author     : camil
--%>
<%@page import="java.sql.*, com.crud.db.ConexionDB, com.crud.modelo.Libro"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Gestión de Libro</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <div class="container my-5">
        <%
            
            int id = 0;
            Libro libro = new Libro();
            String tituloPagina = "Crear Nuevo Libro";
            
            String idParam = request.getParameter("id");
            if (idParam != null && !idParam.isEmpty()) {
                try {
                    id = Integer.parseInt(idParam);
                    Connection conn = null;
                    PreparedStatement ps = null;
                    ResultSet rs = null;
                    
                    try {
                        conn = ConexionDB.conectar();
                        String sql = "SELECT * FROM libros WHERE id = ?";
                        ps = conn.prepareStatement(sql);
                        ps.setInt(1, id);
                        rs = ps.executeQuery();
                        
                        if (rs.next()) {
                            libro.setId(rs.getInt("id"));
                            libro.setTitulo(rs.getString("titulo"));
                            libro.setAutor(rs.getString("autor"));
                            libro.setSinopsis(rs.getString("sinopsis"));
                            libro.setImagenUrl(rs.getString("imagen_url"));
                            tituloPagina = "Editar Libro";
                        }
                    } catch (SQLException e) {
                        out.println("<div class='alert alert-danger'>Error al cargar datos: " + e.getMessage() + "</div>");
                    } finally {
                        if (rs != null) rs.close();
                        if (ps != null) ps.close();
                        ConexionDB.cerrar(conn);
                    }
                } catch (Exception e) {
                   
                }
            }
        %>

        <h1 class="mb-4"><%= tituloPagina %></h1>
        <a href="index.jsp" class="btn btn-secondary mb-3">
            <i class="bi bi-arrow-left"></i> Volver al Listado
        </a>

        <div class="card p-4 shadow-sm">
            <form action="procesar_crud.jsp" method="POST">
                
                <input type="hidden" name="id" value="<%= libro.getId() %>">
                <input type="hidden" name="accion" value="<%= libro.getId() == 0 ? "crear" : "editar" %>">
                
                <div class="mb-3">
                    <label for="titulo" class="form-label">Título <span class="text-danger">*</span></label>
                    <input type="text" class="form-control" id="titulo" name="titulo" value="<%= libro.getTitulo() != null ? libro.getTitulo() : "" %>" required>
                </div>
                
                <div class="mb-3">
                    <label for="autor" class="form-label">Autor <span class="text-danger">*</span></label>
                    <input type="text" class="form-control" id="autor" name="autor" value="<%= libro.getAutor() != null ? libro.getAutor() : "" %>" required>
                </div>

                <div class="mb-3">
                    <label for="sinopsis" class="form-label">Sinopsis</label>
                    <textarea class="form-control" id="sinopsis" name="sinopsis" rows="3"><%= libro.getSinopsis() != null ? libro.getSinopsis() : "" %></textarea>
                </div>
                
                <div class="mb-3">
                    <label for="imagen_url" class="form-label">URL de Imagen</label>
                    <input type="url" class="form-control" id="imagen_url" name="imagen_url" value="<%= libro.getImagenUrl() != null ? libro.getImagenUrl() : "" %>">
                    <div class="form-text">Puedes usar una URL de imagen o dejar vacío para un placeholder.</div>
                </div>

                <button type="submit" class="btn btn-success">
                    <%= libro.getId() == 0 ? "Crear Libro" : "Guardar Cambios" %>
                </button>
            </form>
        </div>
    </div>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
