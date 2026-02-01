# Compound Tools for SDLC Workflows

This document outlines proposed compound tools that combine multiple atomic operations to streamline Software Development Life Cycle (SDLC) workflows and optimize context usage for AI assistants.

## Overview

Compound tools address two key challenges in SDLC automation:

1. **Context Efficiency**: Reduce token usage by performing multi-step operations server-side
2. **Workflow Optimization**: Automate repetitive task sequences with consistent execution

## Proposed Compound Tools

### Priority 1: High Impact Tools

#### 1. `edit-description` - Context-Efficient Description Editing

**Purpose**: Allow targeted edits to issue descriptions without fetching/sending entire content.

**Parameters**:
```python
{
    "issue_key": "PROJECT-123",
    "insertion_point": "requirements",  # or line number, or marker
    "content": "New requirement text...",
    "operation": "insert|replace|append|prepend"
}
```

**Implementation Flow**:
1. Fetch current description from Jira
2. Parse for insertion markers (e.g., `<!-- INSERT_POINT:requirements -->`)
3. Perform specified operation at target location
4. Update issue with modified description
5. Return success confirmation with change summary

**Context Savings**: 50-80% reduction in token usage vs full description replacement

**Use Cases**:
- Adding requirements to existing PRDs
- Appending test results to issue descriptions
- Inserting code review feedback
- Updating acceptance criteria

---

#### 2. `design-review-pass` - Approve Design Review

**Purpose**: Streamline design review approval workflow.

**Parameters**:
```python
{
    "issue_key": "PROJECT-123",
    "reviewer": "john.doe@company.com",
    "feedback": "Design approved with minor suggestions...",
    "next_assignee": "developer@company.com",  # optional
    "labels": ["design-approved"]  # optional
}
```

**Implementation Flow**:
1. Transition issue to "Design Approved" status
2. Add standardized approval comment with reviewer and feedback
3. Update assignee to next stage (development)
4. Add approval labels/components
5. Log review completion metrics

---

#### 3. `design-review-fail` - Reject Design Review

**Parameters**:
```python
{
    "issue_key": "PROJECT-123",
    "reviewer": "john.doe@company.com",
    "feedback": "Requires architectural changes...",
    "required_changes": ["Performance considerations", "Security review"],
    "reassign_to": "architect@company.com"
}
```

**Implementation Flow**:
1. Transition issue back to "Design In Progress" 
2. Add detailed rejection comment with required changes
3. Create subtasks for each required change (optional)
4. Reassign to appropriate team member
5. Add "needs-revision" label

---

#### 4. `code-review-pass` - Approve Code Review

**Parameters**:
```python
{
    "issue_key": "PROJECT-123",
    "reviewer": "senior.dev@company.com",
    "feedback": "LGTM - clean implementation",
    "merge_eligible": true,
    "next_stage": "testing"  # or "ready-for-merge"
}
```

**Implementation Flow**:
1. Transition to appropriate status (Testing/Ready for Merge)
2. Add approval comment with review outcome
3. Update assignee for next workflow stage
4. Add "code-reviewed" label
5. Update merge eligibility flags

---

#### 5. `code-review-fail` - Reject Code Review

**Parameters**:
```python
{
    "issue_key": "PROJECT-123",
    "reviewer": "senior.dev@company.com",
    "feedback": "Requires refactoring before merge",
    "issues": ["Memory leak in loop", "Missing error handling"],
    "severity": "blocking|minor",
    "reassign_to_author": true
}
```

**Implementation Flow**:
1. Transition back to "In Development"
2. Add detailed rejection with specific issues
3. Create TODO checklist for required fixes
4. Reassign to original developer
5. Add "needs-rework" label

---

#### 6. `get-next-work-item` - Intelligent Work Assignment

**Purpose**: Find and assign next optimal work item for a developer.

**Parameters**:
```python
{
    "assignee": "developer@company.com",
    "skills": ["javascript", "react", "api"],  # optional
    "max_priority": "High",  # High, Medium, Low
    "sprint_only": true,  # limit to current sprint
    "max_story_points": 8,  # optional
    "exclude_types": ["Bug"]  # optional
}
```

**Implementation Flow**:
1. Query backlog with filters (priority, sprint, skills match)
2. Apply business rules (WIP limits, dependencies)
3. Score items based on developer history/skills
4. Select optimal item and assign to developer
5. Transition to "In Progress"
6. Return item details and reasoning

---

### Priority 2: Process Optimization Tools

#### 7. `sprint-health-check` - Sprint Progress Analysis

**Parameters**:
```python
{
    "sprint_id": 42,
    "board_id": 15,  # optional
    "include_burndown": true,
    "risk_threshold": 0.7  # percentage for at-risk identification
}
```

**Implementation Flow**:
1. Analyze sprint progress vs timeline
2. Calculate completion velocity and projected finish
3. Identify blocked/at-risk items
4. Generate executive summary with recommendations
5. Return health score and action items

---

#### 8. `promote-to-production` - Release Promotion Workflow

**Parameters**:
```python
{
    "version": "1.2.3",
    "issues": ["PROJECT-123", "PROJECT-124"],  # or auto-detect
    "deployment_notes": "Hotfix for critical bug...",
    "notify_stakeholders": true
}
```

**Implementation Flow**:
1. Validate all issues are tested and approved
2. Generate release notes from issue summaries
3. Transition all issues to "Released" status
4. Create deployment tracking issue
5. Update version fields across issues
6. Send stakeholder notifications

---

#### 9. `create-feature-epic` - Epic Creation with Story Breakdown

**Parameters**:
```python
{
    "epic_title": "User Authentication System",
    "description": "Full requirements document...",
    "project_key": "PROJECT",
    "target_sprint": 15,
    "story_templates": ["frontend", "backend", "testing"]
}
```

**Implementation Flow**:
1. Create epic with standardized template
2. Parse requirements to identify potential stories
3. Generate child stories from requirements sections
4. Apply story point estimates (if configured)
5. Set up sprint planning structure
6. Return epic and generated stories

---

#### 10. `trigger-testing-cycle` - QA Workflow Initiation

**Parameters**:
```python
{
    "issue_key": "PROJECT-123",
    "test_type": "regression|smoke|full",
    "qa_assignee": "qa.team@company.com",
    "test_environment": "staging",
    "automation_results": "https://ci.company.com/run/456"  # optional
}
```

**Implementation Flow**:
1. Transition issue to "Testing" status
2. Assign to QA team member
3. Create standardized testing checklist
4. Link to automation results if provided
5. Set testing deadline based on type
6. Create test execution tracking

---

#### 11. `bug-triage-workflow` - Automated Bug Analysis

**Parameters**:
```python
{
    "issue_key": "PROJECT-123",
    "error_logs": "Stack trace or error details...",
    "reproduction_steps": ["Step 1", "Step 2"],
    "affected_users": 1500,  # optional impact data
    "customer_tier": "enterprise"  # optional priority factor
}
```

**Implementation Flow**:
1. Analyze error patterns for severity classification
2. Search for similar existing bugs
3. Assign priority based on impact metrics
4. Route to appropriate team based on component
5. Create investigation checklist
6. Set SLA deadlines based on severity

---

#### 12. `merge-ready-check` - Pre-Merge Validation

**Parameters**:
```python
{
    "issue_key": "PROJECT-123",
    "branch": "feature/PROJECT-123",
    "checks": ["tests", "reviews", "conflicts", "policies"],
    "auto_merge": false
}
```

**Implementation Flow**:
1. Verify all required criteria are met
2. Check for merge conflicts
3. Validate CI/CD pipeline status
4. Confirm review approvals
5. Check branch protection policies
6. Generate merge-ready report or block list

---

### Priority 3: Communication & Documentation

#### 13. `sync-requirements-to-confluence` - Documentation Sync

**Parameters**:
```python
{
    "issue_key": "PROJECT-123",
    "confluence_page_id": "123456789",
    "sync_mode": "append|replace|smart_merge",
    "sections": ["requirements", "acceptance_criteria", "technical_notes"]
}
```

**Implementation Flow**:
1. Extract specified sections from Jira issue
2. Format content for technical documentation
3. Update or create Confluence page
4. Create cross-links between systems
5. Notify documentation stakeholders

---

#### 14. `generate-release-notes` - Automated Release Documentation

**Parameters**:
```python
{
    "version": "1.2.3",
    "project_key": "PROJECT",
    "format": "customer|technical|executive",
    "publish_to_confluence": true,
    "confluence_space": "RELEASES"
}
```

**Implementation Flow**:
1. Query completed issues for version
2. Categorize by type (features/fixes/breaking changes)
3. Format according to audience template
4. Generate customer-friendly descriptions
5. Publish to Confluence if requested
6. Create distribution list notifications

---

#### 15. `stakeholder-update` - Executive Reporting

**Parameters**:
```python
{
    "sprint_id": 42,
    "project_keys": ["PROJECT1", "PROJECT2"],
    "report_type": "weekly|monthly|milestone",
    "stakeholders": ["cto@company.com", "pm@company.com"],
    "include_risks": true
}
```

**Implementation Flow**:
1. Generate executive summary from sprint data
2. Highlight key achievements and metrics
3. Identify and escalate risks/blockers
4. Create stakeholder-friendly visualizations
5. Format for executive consumption
6. Send automated reports

---

## Implementation Architecture

### Compound Tool Pattern

```python
class CompoundTool:
    def __init__(self, jira_client, confluence_client=None):
        self.jira = jira_client
        self.confluence = confluence_client
        self.transaction_log = []
    
    def execute(self, **params):
        try:
            # 1. Validate inputs
            self._validate_params(params)
            
            # 2. Execute atomic operations with logging
            result = self._execute_workflow(params)
            
            # 3. Return consolidated result
            return self._format_result(result)
            
        except Exception as e:
            # 4. Handle rollback on failures
            self._rollback_operations()
            raise
    
    def _rollback_operations(self):
        # Implement compensation logic for failed operations
        pass
```

### Context Optimization Strategies

1. **Smart Fetching**: Only retrieve necessary fields for compound operations
2. **Batch Operations**: Group related API calls to reduce round trips
3. **Result Caching**: Cache intermediate results for multi-step workflows
4. **Incremental Updates**: Use delta operations where possible

### Error Handling Strategy

1. **Atomic Operations**: Each step can be independently rolled back
2. **Partial Success**: Return successful steps with failure details
3. **Workflow State**: Track compound operation progress for debugging
4. **Compensation Logic**: Automatic rollback for failed compound operations

## Configuration & Customization

### Workflow Templates
```yaml
workflows:
  design_review:
    pass_status: "Design Approved"
    fail_status: "Design In Progress" 
    approval_template: "Design approved by {reviewer} on {date}"
    
  code_review:
    pass_status: "Ready for Testing"
    fail_status: "In Development"
    required_approvers: 2
```

### Team-Specific Rules
```yaml
teams:
  frontend:
    skills: ["javascript", "react", "css"]
    max_wip: 3
    default_reviewer: "frontend-lead@company.com"
    
  backend:
    skills: ["python", "api", "database"]
    max_wip: 5
    default_reviewer: "backend-lead@company.com"
```

## Benefits & ROI

### Context Efficiency Gains
- **edit-description**: 50-80% reduction in description-related token usage
- **review workflows**: 60-70% reduction in multi-step review processes
- **work assignment**: 40-50% reduction in backlog querying overhead

### Workflow Automation Benefits
- **Consistency**: Standardized process execution across teams
- **Speed**: Automated multi-step workflows reduce manual effort
- **Quality**: Built-in validation and error checking
- **Visibility**: Automated reporting and status updates

### Developer Productivity Impact
- **Reduced Context Switching**: Compound operations minimize tool switching
- **Faster Reviews**: Streamlined approval/rejection workflows
- **Better Assignment**: Intelligent work item selection
- **Less Manual Work**: Automated documentation and reporting

## Implementation Roadmap

### Phase 1 (High Impact)
1. `edit-description` - Maximum context savings
2. `get-next-work-item` - Developer productivity
3. Review workflow tools (`design-review-pass/fail`, `code-review-pass/fail`)

### Phase 2 (Process Optimization)  
4. `sprint-health-check` - Management visibility
5. `bug-triage-workflow` - Quality improvement
6. `merge-ready-check` - Quality gates

### Phase 3 (Communication Enhancement)
7. `generate-release-notes` - Documentation automation
8. `stakeholder-update` - Executive reporting
9. Cross-platform sync tools

## Technical Considerations

### Performance
- **Caching Strategy**: Cache frequently accessed data (user profiles, project configs)
- **Async Operations**: Non-blocking execution for independent operations
- **Rate Limiting**: Respect Atlassian API rate limits with backoff strategies

### Security
- **Permission Validation**: Verify user permissions for each atomic operation
- **Audit Logging**: Track all compound operations for compliance
- **Error Sanitization**: Avoid leaking sensitive data in error messages

### Extensibility
- **Plugin Architecture**: Allow custom compound tools via configuration
- **Webhook Integration**: Trigger compound tools from external systems
- **Template System**: Configurable templates for different team workflows

---

**Document Version**: 1.0  
**Last Updated**: February 2026  
**Repository**: https://github.com/BenjaminMRidler/mcp-atlassian