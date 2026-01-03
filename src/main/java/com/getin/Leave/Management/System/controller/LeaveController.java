package com.getin.Leave.Management.System.controller;

import com.getin.Leave.Management.System.Repository.LeaveRepository;
import com.getin.Leave.Management.System.entity.Employee;
import com.getin.Leave.Management.System.entity.LeaveRequest;
import jakarta.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.time.LocalDate;
import java.util.List;

@Controller
public class LeaveController {

    private final LeaveRepository leaveRepo;

    public LeaveController(LeaveRepository leaveRepo) {
        this.leaveRepo = leaveRepo;
    }

  
    @PostMapping("/submitLeave")
    public String submitLeave(@RequestParam String fromDate,
                              @RequestParam String toDate,
                              @RequestParam String reason,
                              HttpSession session,
                              Model model) {

        Employee emp = (Employee) session.getAttribute("employee");
        if (emp == null) {
            return "redirect:/login";
        }

        LocalDate from = LocalDate.parse(fromDate);
        LocalDate to = LocalDate.parse(toDate);

       
        if (from.isAfter(to)) {
            model.addAttribute("error", "Invalid date range: 'From Date' cannot be after 'To Date'.");
            model.addAttribute("emp", emp);
            return "applyLeave";
        }

        LeaveRequest leave = new LeaveRequest();
        leave.setEmployee(emp);
        leave.setFromDate(from);
        leave.setToDate(to);
        leave.setReason(reason);
        leave.setStatus("Pending");

        leaveRepo.save(leave);

        session.setAttribute("successMsg", "Leave applied successfully!");
        return "redirect:/leaveHistory";
    }

  
    @GetMapping("/leaveHistory")
    public String leaveHistory(HttpSession session, Model model) {
        Employee emp = (Employee) session.getAttribute("employee");
        if (emp == null) {
            return "redirect:/login";
        }

        List<LeaveRequest> leaves = leaveRepo.findByEmployee(emp);
        model.addAttribute("leaves", leaves);

        String successMsg = (String) session.getAttribute("successMsg");
        if (successMsg != null) {
            model.addAttribute("message", successMsg);
            session.removeAttribute("successMsg");
        }

        return "leaveHistory";
    }

    @GetMapping("/employeeDashboard")
    public String viewEmployeeLeaveRequests(HttpSession session, Model model) {
        Employee employee = (Employee) session.getAttribute("employee");
        if (employee == null) {
            return "redirect:/login";
        }
        List<LeaveRequest> leaves = leaveRepo.findByEmployee(employee);
        model.addAttribute("leaves", leaves);
        return "employeeDashboard";
    }

}
