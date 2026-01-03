package com.getin.Leave.Management.System.controller;

import com.getin.Leave.Management.System.entity.Employee;
import com.getin.Leave.Management.System.entity.LeaveRequest;
import com.getin.Leave.Management.System.Repository.LeaveRepository;
import jakarta.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
public class EmployeeController {

    private final LeaveRepository leaveRepo;

    public EmployeeController(LeaveRepository leaveRepo) {
        this.leaveRepo = leaveRepo;
    }

    @GetMapping("/applyLeave")
    public String showApplyLeavePage(HttpSession session, Model model) {
        Employee emp = (Employee) session.getAttribute("employee");
        if (emp == null) return "redirect:/login";
        model.addAttribute("employee", emp);
        model.addAttribute("leave", new LeaveRequest());
        return "applyLeave";
    }

    @PostMapping("/applyLeave")
    public String submitLeave(@ModelAttribute LeaveRequest leave, HttpSession session) {
        Employee emp = (Employee) session.getAttribute("employee");
        if (emp == null) return "redirect:/login";
        leave.setEmployee(emp);
        leave.setStatus("Pending");
        leaveRepo.save(leave);
        return "redirect:/history";
    }

    @GetMapping("/history")
    public String viewHistory(HttpSession session, Model model) {
        Employee emp = (Employee) session.getAttribute("employee");
        if (emp == null) return "redirect:/login";
        model.addAttribute("leaves", leaveRepo.findByEmployee(emp));
        return "leaveHistory";
    }
}

