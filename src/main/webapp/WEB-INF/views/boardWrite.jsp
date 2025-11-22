<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <title>새 글쓰기</title>
    <style>
        * { box-sizing: border-box; font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", sans-serif; }

        body {
            margin: 0;
            padding: 40px 0;
            background: #f5f5f7;
        }

        .write-container {
            width: 760px;
            max-width: 95%;
            margin: 0 auto;
            background: #ffffff;
            padding: 32px 34px 40px;
            border-radius: 16px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.06);
        }

        .write-title {
            margin: 0 0 10px;
            font-size: 26px; font-weight: 700;
            color: #111827;
        }

        .write-subtitle {
            margin: 0 0 30px;
            font-size: 14px; color: #6b7280;
        }

        .form-group {
            margin-bottom: 22px;
        }

        .form-label {
            display: block;
            margin-bottom: 8px;
            font-size: 14px;
            color: #374151;
            font-weight: 600;
        }

        .form-input, .form-textarea {
            width: 100%;
            border: 1px solid #d1d5db;
            border-radius: 10px;
            padding: 12px 14px;
            font-size: 14px;
            transition: all .15s;
        }

        .form-input:focus, .form-textarea:focus {
            outline: none;
            border-color: #6366F1;
            box-shadow: 0 0 0 3px rgba(99,102,241,0.15);
        }

        .form-textarea {
            height: 180px;
            resize: none;
            line-height: 1.45;
        }

        .button-group {
            display: flex;
            justify-content: flex-end;
            gap: 12px;
            margin-top: 30px;
        }

        .btn-cancel {
            padding: 10px 16px;
            font-size: 14px;
            border-radius: 10px;
            border: 1px solid #ccc;
            background: #ffffff;
            cursor: pointer;
        }

        .btn-cancel:hover {
            background: #f3f4f6;
        }

        .btn-submit {
            padding: 10px 20px;
            font-size: 14px;
            border-radius: 10px;
            border: none;
            cursor: pointer;
            font-weight: 600;
            background: linear-gradient(135deg, #4338CA, #6366F1);
            color: #ffffff;
            box-shadow: 0 8px 18px rgba(99,102,241,0.35);
        }

        .btn-submit:hover {
            filter: brightness(1.03);
        }
    </style>
</head>
<body>

<div class="write-container">

    <h1 class="write-title">새 글쓰기</h1>
    <p class="write-subtitle">게시글을 작성하여 게시판에 공유하세요.</p>

    <!-- POST 요청 URL은 controller 매핑에 맞게 수정 -->
    <form action="<c:url value='/board/write'/>" method="post">

        <div class="form-group">
            <label class="form-label">제목</label>
            <input id="title" type="text" name="title" class="form-input" placeholder="제목을 입력하세요">
        </div>

        <div class="form-group">
            <label class="form-label">작성자</label>
            <input id="writer" type="text" name="writer" class="form-input" placeholder="이름을 입력하세요">
        </div>

        <div class="form-group">
            <label class="form-label">내용</label>
            <textarea id="content" name="content" class="form-textarea" placeholder="내용을 입력하세요"></textarea>
        </div>

        <div class="button-group">
            <button type="button" class="btn-cancel" onclick="history.back()">취소</button>
            <button type="submit" class="btn-submit" onclick="create(this.form)">등록</button>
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
