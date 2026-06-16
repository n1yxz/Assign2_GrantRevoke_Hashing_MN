<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Registration Page</title>
<style>
	body { font-family: Arial, sans-serif; background-color: #f2f2f2; }
	.container { width: 620px; margin: 30px auto; background: #fff; border: 2px solid #ccccff; padding: 20px; }
	h2 { text-align: center; color: #cc00cc; border: 2px solid #ccccff; padding: 8px; }
	table { width: 100%; }
	td { padding: 7px 10px; vertical-align: middle; }
	td:first-child { width: 150px; }
	input[type="text"], input[type="password"], input[type="email"], input[type="tel"] {
		width: 200px; padding: 4px; border: 1px solid #999;
	}
	.error-msg { color: red; font-size: 12px; }
	.success { color: green; font-weight: bold; text-align: center; }
	.error { color: red; font-weight: bold; text-align: center; }
	.hash-info { color: #333; font-size: 13px; text-align: center; }
	input[type="submit"] {
		background-color: #336699; color: white; padding: 7px 22px;
		border: none; cursor: pointer; font-size: 14px; font-weight: bold;
	}
</style>
</head>
<body>

<div class="container">
	<h2>Registration Page</h2>

	<%-- Display messages from servlet --%>
	<% String msg = (String) request.getAttribute("message"); %>
	<% if (msg != null) { %>
		<p class="<%= request.getAttribute("msgType") %>"><%= msg %></p>
	<% } %>

	<% String hashInfo = (String) request.getAttribute("hashInfo"); %>
	<% if (hashInfo != null) { %>
		<p class="hash-info"><%= hashInfo %></p>
	<% } %>

	<form action="<%=request.getContextPath()%>/RegisterServlet" method="post">
		<table style="width: 90%">
			<tr>
				<td>UserName</td>
				<td>
					<input type="text" name="username" required
					       title="UserName can not be Blank" />
					<span class="error-msg">* UserName can not be Blank</span>
				</td>
			</tr>
			<tr>
				<td>Password</td>
				<td>
					<input type="password" name="password" required
					       title="password should not be Blank" />
					<span class="error-msg">* password should not be Blank</span>
				</td>
			</tr>
			<tr>
				<td>ReType Password</td>
				<td>
					<input type="password" name="retypePassword" required
					       title="Enter correct password" />
					<span class="error-msg">* Enter correct password</span>
				</td>
			</tr>
			<tr>
				<td>Mobile Number</td>
				<td>
					<input type="tel" name="mobile"
					       pattern="[0-9]{10}" maxlength="10" required
					       title="Enter Valid Number Mobile Number can not be Blank" />
					<span class="error-msg">* Enter Valid Number Mobile Number can not be Blank</span>
				</td>
			</tr>
			<tr>
				<td>Email Id</td>
				<td>
					<input type="email" name="email" required
					       title="Enter valid Email Id Email Field can not be Blank" />
					<span class="error-msg">* Enter valid Email Id Email Field can not be Blank</span>
				</td>
			</tr>
			<tr>
				<td colspan="2" align="center" style="padding-top: 12px;">
					<input type="submit" value="Submit" />
				</td>
			</tr>
		</table>
	</form>
	<p style="font-size:11px; color:#555; text-align:center;">
		(Dont have to create fields- methods for enter captcha, retype password fields)
	</p>
</div>

</body>
</html>
