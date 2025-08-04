<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<h2>회원 가입</h2>
<table>
<form action ="regMember.jsp" method = "post">
<tr><td>이름:<input type = "text" name = "kname" /><br /></td></tr>
<tr><td>주소:<input type = "text" name = "addr"/><br /></td></tr>
<tr><td>email:<input type = "text" name = "email"/><br /></td></tr>
<tr><td>전화번호:<input type = "text" name = "phone"/><br /></td></tr>
<tr><td><input type = "submit" /></td>
<td><input type = "reset" /></td></tr>
</form>
</table>
</body>
</html>