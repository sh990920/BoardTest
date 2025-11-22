<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <title>게시판 목록</title>
    <style>
        * {
            box-sizing: border-box;
            font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", sans-serif;
        }

        body {
            margin: 0;
            padding: 40px 0;
            background: #f5f5f7;
        }

        .board-container {
            width: 960px;
            max-width: 95%;
            margin: 0 auto;
            background: #ffffff;
            border-radius: 16px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.06);
            padding: 24px 28px 32px;
        }

        .board-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 16px;
        }

        .board-title {
            margin: 0;
            font-size: 24px;
            font-weight: 700;
            color: #111827;
        }

        .board-subtitle {
            margin: 0;
            margin-top: 4px;
            font-size: 13px;
            color: #6b7280;
        }

        .btn-primary {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            padding: 8px 14px;
            border-radius: 999px;
            border: none;
            background: linear-gradient(135deg, #4338CA, #6366F1);
            color: #ffffff;
            font-size: 13px;
            font-weight: 600;
            cursor: pointer;
            box-shadow: 0 8px 18px rgba(99,102,241,0.35);
        }

        .btn-primary:hover {
            filter: brightness(1.03);
        }

        .board-table-wrapper {
            margin-top: 18px;
            border-radius: 12px;
            overflow: hidden;
            border: 1px solid #e5e7eb;
        }

        table.board-table {
            width: 100%;
            border-collapse: collapse;
            background: #ffffff;
        }

        .board-table thead {
            background: #f9fafb;
        }

        .board-table th,
        .board-table td {
            padding: 10px 14px;
            font-size: 13px;
        }

        .board-table th {
            text-align: left;
            color: #6b7280;
            border-bottom: 1px solid #e5e7eb;
        }

        .board-table td {
            border-bottom: 1px solid #f3f4f6;
            color: #111827;
        }

        .board-table tr:hover td {
            background: #f9fafb;
        }

        .col-id {
            width: 60px;
            text-align: center;
        }

        .col-title {
            width: auto;
        }

        .col-writer {
            width: 120px;
        }

        .col-date {
            width: 150px;
            text-align: right;
            color: #6b7280;
        }

        .title-link {
            color: #111827;
            text-decoration: none;
            font-weight: 500;
        }

        .title-link:hover {
            text-decoration: underline;
        }

        .empty-row {
            text-align: center;
            padding: 32px 0;
            color: #9ca3af;
            font-size: 13px;
        }
    </style>
</head>
<body>

<div class="board-container">
    <div class="board-header">
        <div>
            <h1 class="board-title">게시판</h1>
            <p class="board-subtitle">최근에 작성된 게시글을 확인할 수 있습니다.</p>
        </div>

        <!-- 글쓰기 이동 URL은 프로젝트에 맞게 수정 -->
        <c:url var="writeUrl" value="/board/write"/>
        <button type="button" class="btn-primary" onclick="location.href='${writeUrl}'">
        + 새 글쓰기
        </button>
    </div>

    <div class="board-table-wrapper">
        <table class="board-table">
            <thead>
            <tr>
                <th class="col-id">번호</th>
                <th class="col-title">제목</th>
                <th class="col-writer">작성자</th>
                <th class="col-date">작성일</th>
            </tr>
            </thead>
            <tbody>
            <c:choose>
                <c:when test="${not empty list}">
                    <c:forEach var="b" items="${list}">
                        <tr>
                            <td class="col-id">${b.id}</td>
                            <td class="col-title">
                                <!-- 상세보기 URL도 프로젝트에 맞게 수정 -->
                                <a class="title-link"
                                   href="<c:url value='/board/detail?id=${b.id}'/>">
                                        ${b.title}
                                </a>
                            </td>
                            <td class="col-writer">${b.writer}</td>
                            <td class="col-date">
                                <c:out value="${b.createdAt}"/>
                            </td>
                        </tr>
                    </c:forEach>
                </c:when>
                <c:otherwise>
                    <tr>
                        <td colspan="4" class="empty-row">
                            아직 등록된 게시글이 없습니다.
                        </td>
                    </tr>
                </c:otherwise>
            </c:choose>
            </tbody>
        </table>
    </div>
</div>

</body>
</html>
