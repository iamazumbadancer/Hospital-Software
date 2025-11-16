package com.sample.demo.dto;

import java.util.Set;
import lombok.Data;

@Data
public class IndoorAdmissionDetailsRequest {
    private Set<Long> conditionAtAdmissionIds;
    private Set<Long> conditionAtDischargeIds;
    private Set<Long> treatmentGivenIds;
    private Set<Long> operationNoteIds;
    private Set<Long> investigationDoneIds;
    private Set<Long> treatmentAtDischargeIds;
}
