<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="ko">
<head>
  <meta charset="UTF-8">
  <title>게시글 상세보기</title>
  <style>
    * { box-sizing: border-box; font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", sans-serif; }

    body {
      margin: 0;
      padding: 40px 0;
      background: #f5f5f7;
    }

    .detail-container {
      width: 760px;
      max-width: 95%;
      margin: 0 auto;
      background: #ffffff;
      padding: 32px 34px 40px;
      border-radius: 16px;
      box-shadow: 0 10px 30px rgba(0,0,0,0.06);
    }

    .detail-title {
      margin: 0 0 14px;
      font-size: 26px;
      font-weight: 700;
      color: #111827;
    }

    .detail-info {
      margin-bottom: 24px;
      font-size: 14px;
      color: #6b7280;
    }

    .detail-info span {
      margin-right: 16px;
    }

    .detail-content {
      white-space: pre-line;
      font-size: 15px;
      color: #1f2937;
      line-height: 1.65;
      padding: 20px;
      border-radius: 12px;
      background: #fafafa;
      border: 1px solid #e5e7eb;
    }

    .button-group {
      margin-top: 32px;
      display: flex;
      justify-content: flex-end;
      gap: 12px;
    }

    .btn {
      padding: 10px 16px;
      font-size: 14px;
      border-radius: 10px;
      cursor: pointer;
    }

    .btn-list {
      background: #ffffff;
      border: 1px solid #ccc;
    }
    .btn-list:hover {
      background: #f3f4f6;
    }

    .btn-edit {
      border: none;
      background: #4f46e5;
      color: white;
    }
    .btn-edit:hover {
      filter: brightness(1.05);
    }

    .btn-delete {
      border: none;
      background: #d32f2f;
      color: white;
    }
    .btn-delete:hover {
      filter: brightness(1.05);
    }
  </style>
</head>
<body>

<div class="detail-container">

  <h1 class="detail-title">${dto.title}</h1>

  <div class="detail-info">
    <span>작성자: ${dto.writer}</span>
    <span>작성일: ${dto.createdAt}</span>
  </div>

  <div class="detail-content">
    ${dto.content}
  </div>

  <div class="button-group">
    <button class="btn btn-list"
            onclick="location.href='<c:url value='/board/list'/>'">
      목록
    </button>

    <button class="btn btn-edit"
            onclick="location.href='<c:url value='/board/edit?id=${dto.id}'/>'">
      수정
    </button>

    <button class="btn btn-delete"
            onclick="if(confirm('정말 삭제하시겠습니까?')) location.href='<c:url value='/board/delete?id=${dto.id}'/>'">
      삭제
    </button>
  </div>

</div>

</body>
</html>
