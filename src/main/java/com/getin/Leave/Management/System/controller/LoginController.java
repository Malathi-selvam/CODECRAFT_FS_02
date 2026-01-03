package com.getin.Leave.Management.System.controller;

import com.getin.Leave.Management.System.entity.Employee;
import com.getin.Leave.Management.System.Repository.EmployeeRepository;
import jakarta.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
public class LoginController {

    private final EmployeeRepository employeeRepo;

    public LoginController(EmployeeRepository employeeRepo) {
        this.employeeRepo = employeeRepo;
    }

    
    @GetMapping({"/", "/login"})
    public String loginPage(@RequestParam(value = "error", required = false) String error, Model model) {
        model.addAttribute("error", error);
        return "login";
    }


    @PostMapping("/checkLogin")
    public String checkLogin(@RequestParam String email,
                             @RequestParam String password,
                             HttpSession session) {

      
        System.out.println("Email entered: " + email);
        System.out.println("Password entered: " + password);

      
        if ("admin@gmail.com".equals(email) && "admin123".equals(password)) {
            session.setAttribute("admin", true);
            return "redirect:/adminDashboard";
        }

        // 🔹 Employee login
        Employee emp = employeeRepo.findByEmailAndPassword(email, password);
        System.out.println("Employee found: " + emp);

        if (emp != null) {
            session.setAttribute("employee", emp);
            
            return "redirect:/employeeDashboard";
        }

  
        return "redirect:/login?error=Invalid credentials";
    }
   
    @GetMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/login";
    }
}
