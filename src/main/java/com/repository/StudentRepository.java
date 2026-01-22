package com.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.entity.StudentEntity;

public interface StudentRepository extends JpaRepository<StudentEntity,Integer>{

	StudentEntity findByEmailIdAndPassword(String emailId, String password);
	

}
