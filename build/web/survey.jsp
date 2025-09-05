<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Survey Results</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/styles/main.css">
</head>
<body>
    <div class="header">
        <img src="${pageContext.request.contextPath}/images/murachlogo.jpg" alt="Murach Logo">
    </div>

    <h1>Thanks for taking our survey!</h1>
    <p class="intro">Here is the information that you entered:</p>

    <div class="highlight">
        <p><strong>First Name:</strong> ${user.firstName}</p>
        <p><strong>Last Name:</strong> ${user.lastName}</p>
        <p><strong>Email:</strong> ${user.email}</p>
        <p><strong>Heard From:</strong> ${user.heardFrom}</p>
        <p><strong>Wants Updates:</strong> ${user.wantsUpdates}</p>
        <p><strong>Contact Via:</strong> ${user.contactVia}</p>
    </div>

    <c:if test="${user.wantsUpdates == 'No'}">
        <p class="note">You chose not to receive updates.</p>
    </c:if>
</body>
</html>