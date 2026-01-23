<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>

<!DOCTYPE html>
<html>
<head>
    <title>Quản Lý Sản Phẩm</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
</head>
<body class="bg-light">

<div class="container mt-5">
    <div class="card shadow-sm border-0">
        <div class="card-header bg-primary text-white d-flex justify-content-between align-items-center">
            <h3 class="mb-0"><i class="fas fa-box-open me-2"></i>Danh Sách Sản Phẩm</h3>
            <a href="new" class="btn btn-light btn-sm fw-bold text-primary shadow-sm">
                <i class="fas fa-plus me-1"></i> Thêm Mới
            </a>
        </div>
        <div class="card-body p-0">
            <div class="table-responsive">
                <table class="table table-hover table-striped mb-0 align-middle">
                    <thead class="table-dark">
                    <tr>
                        <th class="text-center">ID</th>
                        <th>Tên Sản Phẩm</th>
                        <th>Giá (VND)</th>
                        <th class="text-center">Hình Ảnh</th>
                        <th class="text-center">Hành Động</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach var="product" items="${listProduct}">
                        <tr>
                            <td class="text-center fw-bold text-secondary"><c:out value="${product.id}" /></td>
                            <td class="fw-bold"><c:out value="${product.name}" /></td>

                            <td class="text-primary fw-bold">
                                <fmt:formatNumber value="${product.price}" type="number" maxFractionDigits="0" /> ₫
                            </td>

                            <td class="text-center">
                                <img src="<c:out value='${product.urlImage}' />"
                                     class="img-thumbnail"
                                     style="width: 60px; height: 60px; object-fit: cover;"
                                     onerror="this.src='https://via.placeholder.com/60?text=No+Img'">
                            </td>
                            <td class="text-center">
                                <a href="edit?id=<c:out value='${product.id}' />" class="btn btn-warning btn-sm me-2 text-white" title="Sửa">
                                    <i class="fas fa-edit"></i>
                                </a>
                                <a href="delete?id=<c:out value='${product.id}' />"
                                   class="btn btn-danger btn-sm"
                                   title="Xóa"
                                   onclick="return confirm('Bạn có chắc chắn muốn xóa sản phẩm này?');">
                                    <i class="fas fa-trash-alt"></i>
                                </a>
                            </td>
                        </tr>
                    </c:forEach>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>

</body>
</html>