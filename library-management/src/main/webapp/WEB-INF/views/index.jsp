<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ include file="/WEB-INF/views/common/header.jsp" %>

<h1 class="page-title">Library Overview</h1>
<p class="page-subtitle">A snapshot of every writer and title currently registered in BookNest.</p>

<c:if test="${not empty successMessage}">
    <div class="alert alert-success">&#10003; ${successMessage}</div>
</c:if>

<!-- Stats -->
<div class="stats-grid">
    <div class="stat-card">
        <div class="stat-number">${authorCount}</div>
        <div class="stat-label">Registered Writers</div>
    </div>
    <div class="stat-card">
        <div class="stat-number">${bookCount}</div>
        <div class="stat-label">Catalogued Titles</div>
    </div>
</div>

<!-- Quick Links -->
<div class="card">
    <div class="card-header">
        <span class="card-title">Shortcuts</span>
    </div>
    <div class="quick-links">
        <a class="quick-link-card" href="${pageContext.request.contextPath}/authors">
            <div class="ql-label">Browse Writers</div>
            <div class="ql-desc">Open the directory of registered authors</div>
        </a>
        <a class="quick-link-card" href="${pageContext.request.contextPath}/authors/new">
            <div class="ql-label">Register a Writer</div>
            <div class="ql-desc">Add a new author profile</div>
        </a>
        <a class="quick-link-card" href="${pageContext.request.contextPath}/books">
            <div class="ql-label">Browse Catalogue</div>
            <div class="ql-desc">Open the full title catalogue</div>
        </a>
        <a class="quick-link-card" href="${pageContext.request.contextPath}/books/new">
            <div class="ql-label">Catalogue a Title</div>
            <div class="ql-desc">Add a new book to the catalogue</div>
        </a>
        <a class="quick-link-card" href="${pageContext.request.contextPath}/books/report">
            <div class="ql-label">Catalogue Report</div>
            <div class="ql-desc">Combined writers &times; titles via JPQL inner join</div>
        </a>
    </div>
</div>

<%@ include file="/WEB-INF/views/common/footer.jsp" %>
