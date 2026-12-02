<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<jsp:include page="../../include/title.jsp" />
<link href="<c:url value='/resources/css/admin/listup_admins.css' />" rel="stylesheet" type="text/css">
</head>
<body>
	<jsp:include page="../../include/header.jsp" />
	<jsp:include page="../include/nav.jsp" />
	<section>
		<div id="section_wrap">
			<div class="word">
				<h3>ADMIN LIST</h3>
			</div>
			<div class="admin_list">
				<table>
					<thead>
						<tr>
							<th>계정</th>
							<th>이름</th>
							<th>성별</th>
							<th>부서</th>
							<th>직무</th>
							<th>메일</th>
							<th>연락처</th>
							<th>승인</th>
						</tr>
					</thead>
					<tbody>
						<c:forEach var="item" items="${adminMemberVos}">
							<tr>
								<td>${item.a_m_id}</td>
								<td>${item.a_m_name}</td>
								<td>${item.a_m_gender}</td>
								<td>${item.a_m_part}</td>
								<td>${item.a_m_position}</td>
								<td>${item.a_m_mail}</td>
								<td>${item.a_m_phone}</td>
								<td>
									<c:choose>
										<%-- 									
											<c:url> : 완성된 URL 문자열을 var 속성에 지정한 변수명(approval_url, 기본 page scope)에 담는다
											<c:param name="a_m_no" value="${item.a_m_no}"/> : approval_url에 쿼리 파라미터(?a_m_no=...)를 덧붙인다.
											<a href="${approval_url}"> : EL 표현식(${...})으로 쿼리 파라미터가 추가된 URL 사용 
										--%>
										<c:when test="${item.a_m_approval eq 0}">
											<c:url value="/admin/member/setAdminApproval" var="approval_url">
												<c:param name="a_m_no" value="${item.a_m_no}"/>
											</c:url>
											<a href="${approval_url}">승인처리</a>
										</c:when>
										<c:when test="${item.a_m_approval eq 1}"> <c:out value="승인완료" /> </c:when>
									</c:choose>
								</td>
							</tr>
						</c:forEach>
					</tbody>
				</table>
			</div>
		</div>
	</section>
	<jsp:include page="../../include/footer.jsp" />
</body>
</html>