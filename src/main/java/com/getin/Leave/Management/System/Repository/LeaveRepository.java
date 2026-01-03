package com.getin.Leave.Management.System.Repository;

import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;
import com.getin.Leave.Management.System.entity.LeaveRequest;
import com.getin.Leave.Management.System.entity.Employee;

public interface LeaveRepository extends JpaRepository<LeaveRequest, Long> {
    List<LeaveRequest> findByEmployee(Employee employee);
}

