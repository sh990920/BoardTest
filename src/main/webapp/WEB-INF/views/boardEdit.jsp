<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <title>게시글 수정</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f5f5f5;
            margin: 0;
            padding: 40px;
        }
        .container {
            width: 700px;
            margin: 0 auto;
            background: white;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.1);
        }
        h2 {
            margin-bottom: 25px;
            font-size: 24px;
        }
        label {
            font-weight: bold;
            display: block;
            margin: 20px 0 8px;
        }
        input[type="text"], textarea {
            width: 100%;
            padding: 12px;
            border-radius: 8px;
            border: 1px solid #ccc;
            font-size: 15px;
        }
        textarea {
            height: 180px;
            resize: none;
        }
        .btn-group {
            margin-top: 30px;
            text-align: right;
        }
        .btn {
            padding: 10px 18px;
            font-size: 14px;
            border-radius: 8px;
            cursor: pointer;
            border: none;
        }
        .btn-cancel {
            background: #ccc;
            margin-right: 10px;
        }
        .btn-submit {
            background: #4f46e5;
            color: white;
        }
    </style>
</head>
<body>

<div class="container">
    <h2>게시글 수정</h2>

    <!-- 기존 데이터는 model에 board 로 넘어온다고 가정 -->
    <form method="post" action="<c:url value='/board/edit'/>">
        <input type="hidden" name="id" value="${dto.id}" />

        <label>제목</label>
        <input type="text" name="title" value="${dto.title}" required />

        <label>작성자</label>
        <input type="text" name="writer" value="${dto.writer}" required />

        <label>내용</label>
        <textarea name="content" required>${dto.content}</textarea>

        <div class="btn-group">
            <button type="button" class="btn btn-cancel" onclick="location.href='<c:url value='/board/list'/>';">
                취소
            </button>
            <button type="submit" class="btn btn-submit" onclick="create(this.form)">수정 완료</button>
        </div>
    </form>
</div>

</body>
<script>
    function create(f) {
        if (f.title.value == '') {
            alert("제목을 입력해주세요.");
            return;
        }
        if (f.writer.value == '') {
            alert("작성자를 입력해주세요.");
            return;
        }
        if (f.content.value == '') {
            alert("내용을 입력해주세요");
            return;
        }
        f.submit();
    }
</script>
</html>
