<%@ page import="jakarta.servlet.http.Cookie" %>

<%
String username = request.getParameter("usernm");
Cookie[] cookies = request.getCookies();

int visitCount = 0;

if(cookies != null){
 for(Cookie c : cookies){
   if(c.getName().equals("visitCount")){
     visitCount = Integer.parseInt(c.getValue());
   }
 }
}

visitCount++;

Cookie visitCookie = new Cookie("visitCount", String.valueOf(visitCount));
response.addCookie(visitCookie);
%>

Hello <%= username %>
You visited <%= visitCount %> times