package com.entity;

import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.Table;


@Entity
@Table(name="student")
public class StudentEntity {

    @Id  
    @GeneratedValue(strategy = GenerationType.IDENTITY) 
    private int id;

    private String emailId;      
    private String grade;
    private String password;    

    // getters & setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getEmailId() { return emailId; }
    public void setEmailId(String emailId) { this.emailId = emailId; }

    public String getGrade() { return grade; }
    public void setGrade(String grade) { this.grade = grade; }

    public String getPassword() { return password; }
    public void setPassword(String password) { this.password = password; }

    @Override
    public String toString() {
        return "StudentEntity [id=" + id + ", emailId=" + emailId + ", grade=" + grade + ", password=" + password + "]";
    }
}
