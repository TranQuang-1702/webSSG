/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package Controller;

import Services.GameServices;
import dal.evidenceDAO;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.ArrayList;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import model.Choice;
import model.Evidence;
import model.Situation;

/**
 *
 * @author ASUS
 */
@WebServlet(name = "Start", urlPatterns = {"/Start"})
public class Start extends HttpServlet {

    private GameServices gameServices = new GameServices();
    private evidenceDAO evidenceDao= new evidenceDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // đọc id trc khi xử lí
        String idStr = request.getParameter("id");
        int currentId = 0;
        if (idStr.isEmpty()) {
            currentId = 1;
        } else {
            currentId = Integer.parseInt(idStr);
        }

        Situation sit = gameServices.getSituation(currentId);

        ArrayList<Choice> listChoices = gameServices.getChoiceBySituation(sit.getId());
        HttpSession session = request.getSession();
        ArrayList<Evidence> inventory = (ArrayList<Evidence>) session.getAttribute("inventory");

        if (inventory == null) {
            inventory = new ArrayList<>();
        }

        // Kiểm tra xem tình huống này có bằng chứng nào không
        Evidence ev = evidenceDao.getEvidenceBySituationId(currentId);

        if (ev != null) {
            // Kiểm tra xem người chơi đã nhặt bằng chứng này chưa
            boolean isAlreadyCollected = false;
            for (Evidence item : inventory) {
                if (item.getId() == ev.getId()) {
                    isAlreadyCollected = true;
                    break;
                }
            }

            // Nếu chưa có thì "bỏ túi" ngay
            if (!isAlreadyCollected) {
                inventory.add(ev);
                session.setAttribute("inventory", inventory);

                // Gửi thêm 1 thông báo nhỏ sang JSP để người chơi biết mình vừa nhặt được đồ
                request.setAttribute("notification", "Bạn đã phát hiện bằng chứng: " + ev.getEvidenceName());
            }
        }
        
        ArrayList<Situation> arrEnding =(ArrayList<Situation>) session.getAttribute("discoveredEndings");
        //Kiểm tra ending
        if(arrEnding==null)
        {
            arrEnding= new ArrayList<>();
        }
        
        if(sit.getIsEnding()==1)
        {
            boolean checkEnd=false;
            for(Situation end :arrEnding)
            {
                if(sit.getId()==end.getId())
                {
                    checkEnd=true;
                    break;
                }
            }
            
            if(!checkEnd)
            {
                arrEnding.add(sit);
                session.setAttribute("discoveredEndings", arrEnding);
            }
        }
        
        
        request.setAttribute("totalEnding", gameServices.getAllEnding(1).size());
        request.setAttribute("tinhHuong", sit);
        request.setAttribute("cacLuaChon", listChoices);

        request.getRequestDispatcher("question.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

    }

}
