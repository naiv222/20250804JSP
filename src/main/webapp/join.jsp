<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="UTF-8" />
<title>회원 등록 페이지</title>
<style>
    body {
        font-family: '맑은 고딕', Arial, sans-serif;
        background-color: #f7f9fc;
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
        margin: 0;
    }
    form {
        background-color: #fff;
        padding: 30px 40px;
        border-radius: 10px;
        box-shadow: 0 4px 15px rgba(0,0,0,0.1);
        width: 320px;
    }
    h1 {
        text-align: center;
        margin-bottom: 25px;
        color: #333;
    }
    label {
        display: block;
        margin-bottom: 8px;
        font-weight: 600;
        color: #555;
    }
    input[type="text"] {
        width: 100%;
        padding: 10px 12px;
        margin-bottom: 20px;
        border: 1px solid #ccc;
        border-radius: 6px;
        box-sizing: border-box;
        font-size: 14px;
        transition: border-color 0.3s ease;
    }
    input[type="text"]:focus {
        border-color: #4a90e2;
        outline: none;
        box-shadow: 0 0 5px rgba(74,144,226,0.5);
    }
    input[type="password"]:focus {
        border-color: #4a90e2;
        outline: none;
        box-shadow: 0 0 5px rgba(74,144,226,0.5);
    }
    input[type="submit"] {
        width: 100%;
        padding: 12px;
        background-color: #4a90e2;
        border: none;
        border-radius: 6px;
        color: white;
        font-size: 16px;
        font-weight: 600;
        cursor: pointer;
        transition: background-color 0.3s ease;
    }
    input[type="submit"]:hover {
        background-color: #357ABD;
    }
</style>
</head>
<body>
<form action="joinDone.jsp" method="get">
    <h1>회원 등록</h1>

    <label for="mname">이름</label>
    <input type="text" name="mname" id="mname" placeholder="이름을 입력하세요" />

    <label for="memid">아이디</label>
    <input type="text" name="memid" id="memid" placeholder="아이디를 입력하세요" />

    <label for="mempw">비밀번호</label>
    <input type="text" name="mempw" id="mempw" placeholder="비밀번호를 입력하세요" />

    <input type="submit" value="가입" />
</form>
</body>
</html>
