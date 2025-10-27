<%-- 
    Document   : procesar_crud
    Created on : 27 oct 2025, 1:56:33 p. m.
    Author     : camil
--%>

<%@page import="java.sql.*, com.crud.db.ConexionDB, com.crud.modelo.Libro"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
  
    if (request.getMethod().equals("GET") && !request.getParameter("accion").equals("eliminar")) {
        response.sendRedirect("index.jsp");
        return;
    }

    String accion = request.getParameter("accion");
    String mensaje = "";
    Connection conn = null;
    PreparedStatement ps = null;

    try {
        conn = ConexionDB.conectar();

        if ("crear".equals(accion) || "editar".equals(accion)) {
           
            String titulo = request.getParameter("titulo");
            String autor = request.getParameter("autor");
            String sinopsis = request.getParameter("sinopsis");
            String imagenUrl = request.getParameter("imagen_url");
            
            if (titulo == null || titulo.isEmpty() || autor == null || autor.isEmpty()) {
                
                session.setAttribute("mensaje", "⚠️ Error: El título y el autor son obligatorios.");
                response.sendRedirect("index.jsp"); 
                return;
            }

            if ("crear".equals(accion)) { 
                String sql = "INSERT INTO libros (titulo, autor, sinopsis, imagen_url) VALUES (?, ?, ?, ?)";
                ps = conn.prepareStatement(sql);
                ps.setString(1, titulo);
                ps.setString(2, autor);
                ps.setString(3, sinopsis);
                ps.setString(4, imagenUrl);
                ps.executeUpdate();
                mensaje = "✅ Libro creado exitosamente.";

            } else if ("editar".equals(accion)) {
                int id = Integer.parseInt(request.getParameter("id"));
                String sql = "UPDATE libros SET titulo=?, autor=?, sinopsis=?, imagen_url=? WHERE id=?";
                ps = conn.prepareStatement(sql);
                ps.setString(1, titulo);
                ps.setString(2, autor);
                ps.setString(3, sinopsis);
                ps.setString(4, imagenUrl);
                ps.setInt(5, id);
                ps.executeUpdate();
                mensaje = "✅ Libro actualizado exitosamente.";
            }

        } else if ("eliminar".equals(accion)) { 
            int id = Integer.parseInt(request.getParameter("id"));
            String sql = "DELETE FROM libros WHERE id=?";
            ps = conn.prepareStatement(sql);
            ps.setInt(1, id);
            ps.executeUpdate();
            mensaje = "🗑️ Libro eliminado exitosamente.";
        }

    } catch (SQLException e) {
        mensaje = "❌ Error en la base de datos: " + e.getMessage();
        e.printStackTrace();
    } catch (Exception e) {
        mensaje = "❌ Error inesperado: " + e.getMessage();
        e.printStackTrace();
    } finally {
        if (ps != null) ps.close();
        ConexionDB.cerrar(conn);
    }
    
   
    session.setAttribute("mensaje", mensaje);
    response.sendRedirect("index.jsp");

%>
