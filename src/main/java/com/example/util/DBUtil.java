package com.example.util;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBUtil {
	private static final String URL = "jdbc:mysql://localhost:3306/schooldb";
	private static final String USERNAME = "root";
	private static final String PASSWORD = "ijay8888";
	private static final String DRIVER = "com.mysql.cj.jdbc.Driver";
	
	public static Connection getConnection() throws Exception{
		Class.forName(DRIVER);
		return DriverManager.getConnection(URL, USERNAME, PASSWORD);
	}
}	
