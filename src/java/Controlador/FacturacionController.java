package Controlador;

import entidades.Facturacion;
import java.io.IOException;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import DAO.FacturacionDao; // ← asegúrate que exista esta clase

@WebServlet(name = "FacturacionController", urlPatterns = {"/FacturacionController"})
public class FacturacionController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String accion = request.getParameter("accion");

        if (accion == null) {
            accion = "listar"; // acción por defecto
        }

        switch (accion) {
            case "listar":
                listarFacturas(request, response);
                break;
            default:
                response.sendRedirect("error.jsp");
                break;
        }
    }

    private void listarFacturas(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        FacturacionDao dao = new FacturacionDao();
        List<Facturacion> lista = dao.listar();

        // Enviar la lista a la vista JSP
        request.setAttribute("listaFacturas", lista);
        request.getRequestDispatcher("dashboard.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }

    @Override
    public String getServletInfo() {
        return "Controlador de Facturación para el Dashboard";
    }

}
