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

</body>

<%
String mname = request.getParameter("mname");
String memid = request.getParameter("memid");
String mempw = request.getParameter("mempw");

if (mname == null || memid == null || mempw == null || mname.equals("") || memid.equals("") || mempw.equals("")) {
	out.println("모든 값을 입력해주세요.");
	return;
} else {

	Connection conn = null;
	Statement stmt = null;

	try {
		Class.forName("com.mysql.cj.jdbc.Driver");
		conn = DriverManager.getConnection("jdbc:mysql://localhost:3305/spring5fs", "root", "1234");
		stmt = conn.createStatement();
		String sql = String.format("insert into member(mname, memid, mempw) values ('%s', '%s', '%s')", mname, memid, mempw);
		try {
			stmt.executeUpdate(sql);
		} catch (SQLException e1) {
			e1.printStackTrace();
		}
%>

<%
			
	} catch (SQLException e) {
		out.println("데이터베이스 오류: " + e.getMessage());
	} catch (ClassNotFoundException e) {
		out.println("드라이버를 찾을 수 없습니다: " + e.getMessage());
	} finally {
		try {
			if (stmt != null) stmt.close();
			if (conn != null) conn.close();
		} catch (SQLException e) {
			out.println("리소스를 닫는 중 오류 발생: " + e.getMessage());
		} 
	}
}
%>

<h1><%= mname %>님, 회원 가입이 성공적으로 처리되었습니다.</h1>
<form action = "index.jsp">
<button>메인 화면으로</button>
</form>
</html>