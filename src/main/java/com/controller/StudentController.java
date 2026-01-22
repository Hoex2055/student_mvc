package com.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;


import com.entity.StudentEntity;
import com.service.StudentService;

@Controller
public class StudentController {

	
	@Autowired
	StudentService studentService;	
	
@GetMapping("/register")
String performRegistration( ) {
	
	return "registration";
	
}

@PostMapping("/register")
String performRegistration(@ModelAttribute StudentEntity studentEntity, Model model ) {
	studentService.updateRecords(studentEntity);
	model.addAttribute("msg", "Registration done");
	return "registration";
}

@GetMapping("/login")
String showAuthenticationPage( ) {
	
	return "login";
	
}
@PostMapping("/login")
String performAuthenticate(@RequestParam String emailId,@RequestParam String password ,Model model) {
	StudentEntity studentEntity=studentService.authenticateRecords(emailId, password);
	if(studentEntity!=null)
	{
		model.addAttribute("studentEntity", studentEntity);
		return "result";
	}
	
	model.addAttribute("msg", "Invalid Email or password");
	return "login";
	
}
@GetMapping("/allrecords")
String showRecords(Model model)
{
	List<StudentEntity> listOfStudents=	studentService.allStudentRecords();
	
	
	model.addAttribute("listOfStudents", listOfStudents);
	return "showall";
	
}


@GetMapping("/updaterecords")
String updateRecords(@RequestParam ("studentId") int studentId,Model model) {
	
	
	StudentEntity studentEntity= studentService.studentRecordsbyId( studentId);
	model.addAttribute("studentEntity", studentEntity);

return "updaterecords";

}



@PostMapping("/updaterecords")
String updateRecords(@ModelAttribute StudentEntity studentEntity) {
	
	studentService.updateRecords(studentEntity);
	
	
	

return "redirect:/allrecords";

}




}
