
package com.crud.modelo;


public class Libro {
private int id;
    private String titulo;
    private String autor;
    private String sinopsis;
    private String imagenUrl;
 

    public Libro() {}

   
    public Libro(int id, String titulo, String autor, String sinopsis, String imagenUrl) {
        this.id = id;
        this.titulo = titulo;
        this.autor = autor;
        this.sinopsis = sinopsis;
        this.imagenUrl = imagenUrl;
    }

    
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public String getTitulo() { return titulo; }
    public void setTitulo(String titulo) { this.titulo = titulo; }
    public String getAutor() { return autor; }
    public void setAutor(String autor) { this.autor = autor; }
    public String getSinopsis() { return sinopsis; }
    public void setSinopsis(String sinopsis) { this.sinopsis = sinopsis; }
    public String getImagenUrl() { return imagenUrl; }
    public void setImagenUrl(String imagenUrl) { this.imagenUrl = imagenUrl; }
}

