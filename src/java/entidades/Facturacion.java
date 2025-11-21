package entidades;

import java.util.Date;

public class Facturacion {
    
    private int idVenta;
    private int num_venta;
    private Date FechaVenta;
    private double subtotal;
    private double igv;
    private double total;
    private String tipoComprobante;
    private String estado;
    private String usuarioCreacion;
    
    
    public Facturacion() {}
    
    public Facturacion (int idVenta, int num_venta, Date FechaVenta, double subtotal, double igv, double total, String tipoComprobante, String estado, String usuarioCreacion){
    
        this.idVenta=idVenta;
        this.num_venta=num_venta;
        this.FechaVenta=FechaVenta;
        this.subtotal=subtotal;
        this.igv=igv;
        this.total=total;
        this.tipoComprobante=tipoComprobante;
        this.estado=estado;
        this.usuarioCreacion=usuarioCreacion;
    }

    public int getIdVenta() {
        return idVenta;
    }

    public void setIdVenta(int idVenta) {
        this.idVenta = idVenta;
    }

    public int getNum_venta() {
        return num_venta;
    }

    public void setNum_venta(int num_venta) {
        this.num_venta = num_venta;
    }

    public Date getFechaVenta() {
        return FechaVenta;
    }

    public void setFechaVenta(Date FechaVenta) {
        this.FechaVenta = FechaVenta;
    }

    public double getSubtotal() {
        return subtotal;
    }

    public void setSubtotal(double subtotal) {
        this.subtotal = subtotal;
    }

    public double getIgv() {
        return igv;
    }

    public void setIgv(double igv) {
        this.igv = igv;
    }

    public double getTotal() {
        return total;
    }

    public void setTotal(double total) {
        this.total = total;
    }

    public String getTipoComprobante() {
        return tipoComprobante;
    }

    public void setTipoComprobante(String tipoComprobante) {
        this.tipoComprobante = tipoComprobante;
    }
    
    
    
    public String getEstado(){
    return estado;
    }
    
    public void setEstado(String estado){
     this.estado=estado;
    }
    
    public String getUsuarioCreacion(){
    return usuarioCreacion;
    }
    
    public void setUsuarioCreacion(String usuarioCreacion){
        this.usuarioCreacion=usuarioCreacion;
    }
    
}
