<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import = "java.sql.*, javax.sql.*" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<%
String code = request.getParameter("code");
Connection conn = null;
Statement stmt = null;
ResultSet rs = null;

try {
	Class.forName("com.mysql.cj.jdbc.Driver");
	conn = DriverManager.getConnection("jdbc:mysql://localhost:3305/spring5fs", "root", "1234");
	stmt = conn.createStatement();
	String sql = String.format("select * from member");
	rs = stmt.executeQuery(sql);
%>

<table>
<tr>
<th>이름</th><th>비밀번호</th><th>이메일</th>
</tr>
<%
	while(rs.next()) {
%>

<tr>
<td><%= rs.getString("mname") %></td>
<td><%= rs.getString("memid") %></td>
<td><%= rs.getString("mempw") %></td>
</tr>
<%
	}
			
} catch (SQLException e) {
	out.println("데이터베이스 오류: " + e.getMessage());
} catch (ClassNotFoundException e) {
	out.println("드라이버를 찾을 수 없습니다: " + e.getMessage());
} finally {
	try {
		if (rs != null) rs.close();
		if (stmt != null) stmt.close();
		if (conn != null) conn.close();
	} catch (SQLException e) {
		out.println("리소스를 닫는 중 오류 발생: " + e.getMessage());
	} 
}
%>
</table>

</body>
</html>