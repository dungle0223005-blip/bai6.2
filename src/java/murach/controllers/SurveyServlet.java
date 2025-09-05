package murach.controllers;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import murach.business.User;

public class SurveyServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
                          throws ServletException, IOException {

        // Lấy dữ liệu từ form
        String firstName = request.getParameter("firstName");
        String lastName = request.getParameter("lastName");
        String email = request.getParameter("email");
        String heardFrom = request.getParameter("heardFrom");
        String wantsUpdates = request.getParameter("wantsUpdates");
        String contactVia = request.getParameter("contactVia");

        // Xử lý giá trị mặc định nếu thiếu
        if (heardFrom == null || heardFrom.isEmpty()) {
            heardFrom = "NA";
        }

        // Nếu checkbox không được chọn, giá trị sẽ là null
        if (wantsUpdates == null) {
            wantsUpdates = "No";
        }

        // Tạo đối tượng User và gán dữ liệu
        User user = new User();
        user.setFirstName(firstName);
        user.setLastName(lastName);
        user.setEmail(email);
        user.setHeardFrom(heardFrom);
        user.setWantsUpdates(wantsUpdates);
        user.setContactVia(contactVia);

        // Đưa user vào request để JSP hiển thị
        request.setAttribute("user", user);

        // Chuyển đến survey.jsp
        getServletContext()
            .getRequestDispatcher("/survey.jsp")
            .forward(request, response);
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
                         throws ServletException, IOException {
        doPost(request, response);
    }
}