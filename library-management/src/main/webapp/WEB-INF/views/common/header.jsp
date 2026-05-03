<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${not empty pageTitle ? pageTitle.concat(' · ') : ''}BookNest</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<header>
    <div class="header-inner">
        <a class="brand" href="${pageContext.request.contextPath}/">
            <span class="brand-mark">&#128218;</span>
            <span class="brand-text">Book<em>Nest</em></span>
        </a>
        <nav>
            <a href="${pageContext.request.contextPath}/">Home</a>
            <a href="${pageContext.request.contextPath}/authors">Writers</a>
            <a href="${pageContext.request.contextPath}/authors/new">+ Writer</a>
            <a href="${pageContext.request.contextPath}/books">Catalogue</a>
            <a href="${pageContext.request.contextPath}/books/new">+ Title</a>
            <a href="${pageContext.request.contextPath}/books/report">Catalogue Report</a>
        </nav>
    </div>
</header>
<div class="container">
