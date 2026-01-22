package com.service;

import java.util.List;

import com.entity.StudentEntity;

public interface StudentService {

	void updateRecords(StudentEntity StudentEntity);
	List<StudentEntity> allStudentRecords();
	StudentEntity authenticateRecords(String emailId,String password);
	void deleteRecord(int studentId);
	StudentEntity studentRecordsbyId(int studentId);
	
}
