package com.assign2.model;

/*
 * @author - Niyaz Mohamed
 * @date - 2026
 * Description - This is model class for User Registration form.
 *               Has username, password, mobile, email fields.
 */

public class UserForm {

	private String username;
	private String password;
	private String mobile;
	private String email;

	public String getUsername() {
		return username;
	}

	public void setUsername(String username) {
		this.username = username;
	}

	public String getPassword() {
		return password;
	}

	public void setPassword(String password) {
		this.password = password;
	}

	public String getMobile() {
		return mobile;
	}

	public void setMobile(String mobile) {
		this.mobile = mobile;
	}

	public String getEmail() {
		return email;
	}

	public void setEmail(String email) {
		this.email = email;
	}

}
