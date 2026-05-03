<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ include file="/WEB-INF/views/common/header.jsp" %>

<h1 class="page-title"><span class="icon">&#128202;</span> Catalogue Report</h1>
<p class="page-subtitle">A combined view of every catalogued title with its writer, produced by a JPQL inner join.</p>

<div class="alert alert-info">
    &#128161; Each row below comes from an <strong>INNER JOIN</strong> across the
    <code>books</code> and <code>authors</code> tables, projected into a combined DTO.
</div>

<div class="card">
    <div class="card-header">
        <span class="card-title">${report.size()} matched rows</span>
        <a href="${pageContext.request.contextPath}/books" class="btn btn-secondary btn-sm">&#8592; Back to catalogue</a>
    </div>
    <div class="table-wrapper">
        <table class="report-table">
            <thead>
                <tr>
                    <th>#</th>
                    <th>Title</th>
                    <th>ISBN</th>
                    <th>Released</th>
                    <th>Genre</th>
                    <th>Writer</th>
                    <th>Origin</th>
                </tr>
            </thead>
            <tbody>
                <c:choose>
                    <c:when test="${empty report}">
                        <tr><td colspan="7" style="text-align:center;padding:2rem;color:#999;">Nothing to report yet.</td></tr>
                    </c:when>
                    <c:otherwise>
                        <c:forEach var="row" items="${report}" varStatus="status">
                            <tr>
                                <td>${status.count}</td>
                                <td><strong>${row.bookTitle}</strong></td>
                                <td><code>${row.isbn}</code></td>
                                <td>${row.publicationYear}</td>
                                <td><span class="badge badge-genre">${row.genre}</span></td>
                                <td>${row.authorName}</td>
                                <td><span class="badge badge-nation">${row.authorNationality}</span></td>
                            </tr>
                        </c:forEach>
                    </c:otherwise>
                </c:choose>
            </tbody>
        </table>
    </div>
</div>

<div class="card" style="background:#fbfdfb;border:1px dashed #cfe5dd;">
    <div class="card-title" style="margin-bottom:.75rem;">JPQL inner join used</div>
    <pre style="background:#0b3b35;color:#e8f6ee;padding:1rem 1.2rem;border-radius:8px;font-size:.85rem;overflow-x:auto;">SELECT new com.library.dto.BookWithAuthorDTO(
    b.id, b.title, b.isbn, b.publicationYear, b.genre,
    a.name, a.nationality
)
FROM Book b
INNER JOIN b.author a
ORDER BY a.name, b.title</pre>
</div>

<%@ include file="/WEB-INF/views/common/footer.jsp" %>
