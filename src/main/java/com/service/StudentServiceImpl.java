package com.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.entity.StudentEntity;
import com.repository.StudentRepository;

@Service
public class StudentServiceImpl implements StudentService {

	@Autowired
	StudentRepository studentRepository;

	@Override
	public void updateRecords(StudentEntity StudentEntity) {
		
		studentRepository.save(StudentEntity);
	}

	@Override
	public List<StudentEntity> allStudentRecords() {
		return studentRepository.findAll();
		
	}

	@Override
	public StudentEntity authenticateRecords(String emailId, String password) {
		return studentRepository.findByEmailIdAndPassword(emailId,password);
		
	}

	@Override
	public void deleteRecord(int studentId) {
		studentRepository.deleteById(studentId);
		
	}

	@Override
	public StudentEntity studentRecordsbyId(int studentId) {
		// TODO Auto-generated method stub
		return studentRepository.findById(studentId).get();
	}
	

	
	
}
