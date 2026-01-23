<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
  <title>Thông Tin Sản Phẩm</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<div class="container mt-5">
  <div class="row justify-content-center">
    <div class="col-md-6">
      <div class="card shadow border-0">
        <div class="card-header bg-primary text-white text-center">
          <h3 class="mb-0">
            <c:if test="${product != null}">Cập Nhật Sản Phẩm</c:if>
            <c:if test="${product == null}">Thêm Sản Phẩm Mới</c:if>
          </h3>
        </div>
        <div class="card-body p-4">

          <c:if test="${product != null}">
          <form action="update" method="post">
            <input type="hidden" name="id" value="<c:out value='${product.id}' />" />
            </c:if>
            <c:if test="${product == null}">
            <form action="insert" method="post">
              </c:if>

              <div class="mb-3">
                <label class="form-label fw-bold text-secondary">Tên sản phẩm</label>
                <input type="text" class="form-control" name="name"
                       value="<c:out value='${product.name}' />" required
                       placeholder="Ví dụ: iPhone 15 Pro Max...">
              </div>

              <div class="mb-3">
                <label class="form-label fw-bold text-secondary">Giá bán (VNĐ)</label>
                <input type="number" step="0.01" class="form-control" name="price"
                       value="<c:out value='${product.price}' />" required
                       placeholder="Ví dụ: 25000000...">
              </div>

              <div class="mb-3">
                <label class="form-label fw-bold text-secondary">Hình ảnh (URL)</label>
                <input type="text" class="form-control" name="url_image"
                       value="<c:out value='${product.urlImage}' />"
                       placeholder="Dán đường dẫn ảnh tại đây...">
              </div>

              <div class="d-grid gap-2 d-md-flex justify-content-md-end mt-4">
                <a href="list" class="btn btn-secondary me-md-2 px-4">Hủy bỏ</a>
                <button type="submit" class="btn btn-primary px-4 fw-bold">
                  <c:if test="${product != null}">Cập Nhật</c:if>
                  <c:if test="${product == null}">Lưu Mới</c:if>
                </button>
              </div>

            </form>
        </div>
      </div>
    </div>
  </div>
</div>

</body>
</html>