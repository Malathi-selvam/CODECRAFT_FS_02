package com.getin.Leave.Management.System.controller;

import com.getin.Leave.Management.System.Repository.LeaveRepository;
import jakarta.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
public class AdminController {

    private final LeaveRepository leaveRepo;

    public AdminController(LeaveRepository leaveRepo) {
        this.leaveRepo = leaveRepo;
    }

    @GetMapping("/adminDashboard")
    public String viewAllLeaves(HttpSession session, Model model) {
        Boolean admin = (Boolean) session.getAttribute("admin");
        if (admin == null || !admin) return "redirect:/login";
        model.addAttribute("leaves", leaveRepo.findAll());
        return "adminDashboard";
    }

    @GetMapping("/approve")
    public String approveLeave(@RequestParam Long id, HttpSession session) {
        Boolean admin = (Boolean) session.getAttribute("admin");
        if (admin == null || !admin) return "redirect:/login";
        leaveRepo.findById(id).ifPresent(l -> { l.setStatus("Approved"); leaveRepo.save(l); });
        return "redirect:/adminDashboard";
    }

    @GetMapping("/reject")
    public String rejectLeave(@RequestParam Long id, HttpSession session) {
        Boolean admin = (Boolean) session.getAttribute("admin");
        if (admin == null || !admin) return "redirect:/login";
        leaveRepo.findById(id).ifPresent(l -> { l.setStatus("Rejected"); leaveRepo.save(l); });
        return "redirect:/adminDashboard";
    }
}
