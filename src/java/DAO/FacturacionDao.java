
package DAO;

import Modelo.Conexion;
import entidades.Facturacion;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class FacturacionDao {
    
    public List<Facturacion> listar(){
        List<Facturacion> lista= new ArrayList<>();
        String sql= "SELECT * FROM compras ODER BY id DESC";
        
        try (Connection con = Conexion.getConexion();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            
            while (rs.next()) {
                Facturacion f = new Facturacion();
                f.setIdVenta(rs.getInt("id"));
                f.setNum_venta(rs.getInt("num_venta"));
                f.setFechaVenta(rs.getDate("fecha_venta"));
                f.setSubtotal(rs.getDouble("subtotal"));
                f.setIgv(rs.getDouble("igv"));
                f.setTotal(rs.getDouble("total"));
                f.setTipoComprobante(rs.getString("tipo_comprobante"));
                f.setEstado(rs.getString("estado"));
                f.setUsuarioCreacion(rs.getString("usuario_creacion"));
                lista.add(f);
            }
        } catch (SQLException e) {
            System.out.println("Error al listar ventas: " + e.getMessage());
        }
        return lista;
    }

    public boolean agregar(Facturacion f) {
        String sql = "INSERT INTO facturacion (num_venta, fecha_venta, subtotal, igv, total, tipo_comprobante, estado, usuario_creacion) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
        try (Connection con = Conexion.getConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setInt(1, f.getNum_venta());
            ps.setDate(2, new java.sql.Date(f.getFechaVenta().getTime()));
            ps.setDouble(3, f.getSubtotal());
            ps.setDouble(4, f.getIgv());
            ps.setDouble(5, f.getTotal());
            ps.setString(6, f.getTipoComprobante());
            ps.setString(7, f.getEstado());
            ps.setString(8, f.getUsuarioCreacion());
            
            ps.executeUpdate();
            return true;
        } catch (SQLException e) {
            System.out.println("Error al agregar venta: " + e.getMessage());
        }
        return false;
    }

    public boolean eliminar(int id) {
        String sql = "DELETE FROM facturacion WHERE id = ?";
        try (Connection con = Conexion.getConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            ps.executeUpdate();
            return true;
        } catch (SQLException e) {
            System.out.println("Error al eliminar venta: " + e.getMessage());
        }
        return false;
    }
}