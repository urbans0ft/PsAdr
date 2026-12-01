# ADR-[NNNN]: [Short Decision Title]

> **One ADR documents one architecturally significant decision and the reasoning behind it.**  
> Keep it concise. Record *why* the decision was made, not a complete implementation specification.

## Metadata

| Field | Value |
|---|---|
| **Status** | Proposed / Accepted / Rejected / Deprecated / Superseded |
| **Date** | YYYY-MM-DD |
| **Decision owners** | [People / team / roles] |
| **Scope** | [System / component / product / domain] |
| **Supersedes** | [ADR-XXXX, if applicable] |
| **Superseded by** | [ADR-XXXX, if applicable] |
| **Related ADRs** | [ADR-XXXX, ADR-YYYY] |
| **Related artifacts** | [Issue / documentation / diagrams / code / requirements] |

---

## 1. Context & Problem

### What problem are we deciding?

[Describe the situation and the architectural problem in a few sentences.]

A useful formulation is:

**How should we [decision/question] given [relevant context or constraints]?**

### Context

Describe the relevant facts and forces influencing the decision.

Include only information necessary to understand why this decision exists, for example:

- functional requirements;
- quality attributes such as maintainability, performance, security or availability;
- technical constraints;
- organizational constraints;
- existing architecture;
- dependencies;
- cost or delivery constraints;
- assumptions;
- known risks.

Keep this section **factual and solution-neutral**.

---

## 2. Decision Drivers

What criteria matter most for this decision?

1. **[Driver 1]** — [why it matters]
2. **[Driver 2]** — [why it matters]
3. **[Driver 3]** — [why it matters]
4. **[Driver 4]** — [why it matters]

Examples:

- maintainability;
- developer experience;
- interoperability;
- performance;
- security;
- reliability;
- operational complexity;
- time to market;
- cost;
- organizational knowledge;
- vendor independence;
- reversibility.

If some criteria are mandatory, mark them explicitly as **must-have / knockout criteria**.

---

## 3. Considered Options

Only document **realistic alternatives that were actually considered**.

### Option A — [Name]

[Short description.]

**Advantages**

- [Advantage]
- [Advantage]

**Disadvantages / Risks**

- [Disadvantage]
- [Risk]

### Option B — [Name]

[Short description.]

**Advantages**

- [Advantage]

**Disadvantages / Risks**

- [Disadvantage]

### Option C — [Name]

[Short description.]

**Advantages**

- [Advantage]

**Disadvantages / Risks**

- [Disadvantage]

---

## 4. Decision

**We will [state the chosen approach clearly and actively].**

Chosen option: **[Option X]**

### Rationale

We chose this option because:

[Explain why this option best satisfies the important decision drivers.]

In particular:

- [Driver → reasoning]
- [Driver → reasoning]
- [Important trade-off → reasoning]

The purpose of this section is to answer:

> **Why is this decision reasonable given what we knew at the time?**

Do not merely repeat the selected option.

---

## 5. Consequences & Trade-offs

The decision changes the future context of the system. Capture **positive, negative and neutral consequences** explicitly.

### Positive

- **[Consequence]** — [impact]
- **[Consequence]** — [impact]

### Negative / Accepted Trade-offs

- **[Consequence]** — [what we deliberately accept]
- **[Consequence]** — [what becomes harder / more expensive / constrained]

### Neutral / Structural

- **[Consequence]** — [new dependency, constraint, convention, etc.]

Be explicit about uncomfortable consequences. They are often the most valuable information for future readers.

---

## 6. Validation / Confirmation

How will we know that the decision works as intended and is actually followed?

Examples:

- architecture review;
- code review;
- automated architecture tests;
- performance tests;
- security assessment;
- prototype / proof of concept;
- operational metrics;
- dependency checks.

**Confirmation method:**  
[Describe how compliance or success will be verified.]

**Success criteria:**  
[Optional measurable criteria.]

---

## 7. Revisit Conditions

This decision is based on the current context. It should be reconsidered if:

- [assumption changes];
- [requirement changes];
- [technology limitation disappears];
- [scale threshold is exceeded];
- [cost threshold is exceeded];
- [new evidence becomes available].

Optional review date:

**Review after:** [date / milestone / condition]

This is **not an expiry date**. It identifies circumstances under which the rationale may no longer hold.

---

## 8. Follow-up Actions

- [ ] [Implementation / migration / experiment / documentation task]
- [ ] [Required follow-up]
- [ ] [Required follow-up]

---

## 9. Additional Information

Optional supporting material:

- [Architecture diagram]
- [Benchmark / experiment]
- [Requirement]
- [RFC]
- [Issue / ticket]
- [External documentation]
- [Related ADR]

Keep supporting detail outside the ADR when it would make the ADR unnecessarily large.

---

# Compact Decision Summary

For quick scanning, summarize the ADR in one sentence:

**In the context of** [situation],  
**facing** [problem / concern],  
**we decided for** [chosen option]  
**instead of** [important alternatives],  
**to achieve** [desired qualities / benefits],  
**accepting** [important disadvantages / trade-offs],  
**because** [core rationale].

---

# ADR Lifecycle

Typical states:

**Proposed → Accepted**

Possible later outcomes:

**Proposed → Rejected**

or

**Accepted → Deprecated**

or

**Accepted → Superseded by ADR-XXXX**

When a decision changes, **do not rewrite the historical ADR to pretend the new decision was always true**.

Instead:

1. keep the old ADR;
2. mark it **Superseded**;
3. link to the new ADR;
4. let the new ADR explain the changed context and new decision.

---

# Writing Guidelines

A good ADR should be:

**One decision**  
Do not bundle several independent architectural decisions into one record.

**Short**  
Aim for roughly one or two pages for a normal ADR. If extensive background material is necessary, link to it.

**Self-contained**  
A future reader should understand the decision without reconstructing an old meeting or chat conversation.

**Factual in the context**  
Separate facts and constraints from the eventual solution.

**Explicit about alternatives**  
Document serious alternatives, not artificial straw-man options.

**Explicit about trade-offs**  
There is rarely a perfect architecture decision. State what was consciously sacrificed.

**Focused on “why”**  
Implementation documentation explains *how*. An ADR primarily explains *why this direction was selected*.

**Written for the future**  
Imagine a developer asking two years from now:

> “Why on earth did they build it this way?”

The ADR should provide the answer.

---

# Suggested File Convention

```text
docs/
└── adr/
    ├── README.md
    ├── 0000-use-architecture-decision-records.md
    ├── 0001-[short-title].md
    ├── 0002-[short-title].md
    └── ...
```

Suggested filename:

```text
NNNN-short-descriptive-title.md
```

Example:

```text
0042-use-postgresql-as-primary-database.md
```

Numbers are monotonically increasing and should **not be reused**.

---

# Minimum ADR

For small decisions where the full template would create unnecessary overhead, use:

```markdown
# ADR-NNNN: [Title]

## Status

Proposed | Accepted | Rejected | Deprecated | Superseded

## Context

[What problem or forces require a decision?]

## Decision

We will [decision], because [core rationale].

## Consequences

### Positive
- [...]

### Negative
- [...]

### Neutral
- [...]
```

If documenting the alternatives and trade-offs would materially improve understanding, use the full template instead.