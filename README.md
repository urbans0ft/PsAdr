# ADR

## 1. ADR Status Lifecycle

An ADR progresses through the statuses shown in Figure 1. Its status is one of the following:
- `Draft`  
  A new ADR initially becomses a _draft_.
- `Proposed`  
  If the draft is finialized it can be _proposed_ as a valid ADR.
- `Rejected`  
  Proposals may be _rejected_ (for different reasons).
- `Accepted`  
  Proposals may be _accepted_ to become active.
- `Deprecated`  
  Accepted ADRs may become _deprecated_.
- `Superseded`  
  Accepted ADRs may be _superseded_ by (a) other ADR(s).

> `Rejected`, `Deprecated`, and `Superseded` are terminal statuses. Once an ADR enters
> one of these states, its status cannot be changed or reopened. The ADR remains part of
> the record history.

> Once `Accepted` or `Rejected` the ADR's content CANNOT be adapted any more.

**Figure 1. ADR status lifecycle**

```mermaid
stateDiagram-v2
    [*] --> Draft
    Draft --> Proposed
    Proposed --> Accepted
    Proposed --> Rejected
    Accepted --> Deprecated
    Accepted --> Superseded

    Rejected --> [*]
    Deprecated --> [*]
    Superseded --> [*]
```

## 2. Program Flow Lifecycle

```mermaid
flowchart TD
    Start([Start]) --> NewEnvironment["New-AdrEnvironment"]
    NewEnvironment --> AddRecord["Add-Adr"]
    AddRecord --> Draft["Draft"]

    Draft --> Submit["Submit-Adr"]
    Submit --> Proposed["Proposed"]
    Draft --> Remove["Remove-Adr"]
    Remove --> Removed([Removed])

    Proposed --> Review{"Review outcome?"}
    Review -->|Approve| Approve["Approve-Adr"]
    Approve --> Accepted["Accepted"]
    Accepted -->|No number| SetAcceptedNumber["Set-AdrNumber"]
    SetAcceptedNumber --> NumberedAccepted["Accepted<br/>Number assigned"]

    NumberedAccepted --> SetDeprecated["Set-AdrStatus<br/>-Status Deprecated"]
    SetDeprecated --> Deprecated["Deprecated<br/>Terminal status"]

    NumberedAccepted --> SetSuperseded["Set-AdrStatus<br/>-Status Superseded"]
    SetSuperseded --> Superseded["Superseded<br/>Terminal status"]

    Review -->|Deny| Deny["Deny-Adr"]
    Deny --> Rejected["Rejected<br/>Terminal status"]
    Rejected -. No number; optional .-> SetRejectedNumber["Set-AdrNumber"]
    SetRejectedNumber --> NumberedRejected["Rejected<br/>Terminal status; number assigned"]
```

## 3. PowerShell Interface

### 3.1. Status and Content Rules

An ADR's status is changed only by the status commands defined below.
`Set-Adr` modifies ADR content; it does not change status.

ADR content is immutable after its status becomes `Accepted` or `Rejected`.
This restriction continues to apply if an accepted ADR later becomes
`Deprecated` or `Superseded`. Number assignment is a separate metadata
operation described in Section 3.7.

`Rejected`, `Deprecated`, and `Superseded` are terminal statuses. An ADR in
one of these states cannot be reopened or moved to another status.

### 3.2. Environment

`New-AdrEnvironment` creates an ADR environment.
Its `-Path` parameter defaults to `ADR`. Relative paths are resolved against
the current PowerShell location, including when the directory does not exist yet.

### 3.3. Creation and Editing

`New-Adr` creates an ADR that is not associated with an ADR environment.

`Add-Adr` creates an ADR in an ADR environment.

`Set-Adr` modifies ADR content. It is valid only while the ADR is `Draft` or
`Proposed`; it MUST NOT change the ADR's status. It (re-)sets the `content-sha256`.

`Remove-Adr` removes an ADR. It is valid only while the ADR is `Draft`.

### 3.4. Retrieval

`Get-Adr` retrieves ADRs by filter.

`Search-Adr` is not specified by this document. Its behavior must be defined
before it is treated as part of the interface.

### 3.5. Review

`Submit-Adr` transitions an ADR from `Draft` to `Proposed`.

`Approve-Adr` transitions an ADR from `Proposed` to `Accepted`.

`Deny-Adr` transitions an ADR from `Proposed` to `Rejected`.

### 3.6. Status Changes

Transitions to `Deprecated` or `Superseded` require an `Accepted` ADR with
an assigned publication number. `Set-AdrStatus` MUST reject either
transition if the ADR's `number` is `null`. Use `Set-AdrNumber` to publish
the ADR before performing either transition.

`Set-AdrStatus -Record <ADR> -Status Deprecated` transitions an `Accepted`
ADR to `Deprecated`.

`Set-AdrStatus -Record <ADR> -Status Superseded -SupersededBy <ADR>`
transitions an `Accepted` ADR to `Superseded` and identifies its replacement.

### 3.7. Number Assignment

`Set-AdrNumber` assigns a number only to an ADR whose status is `Accepted` or
`Rejected` and that does not already have a number. Number assignment does
not change the ADR's status. It constitutes publication and renames the ADR
file as described in Sections 4 and 5.3.

`Unpublish-Adr` is not specified because its intended behavior is undecided.

### 3.8. Content Integrity

`Get-AdrContentHash` calculates and returns the SHA-256 digest of the ADR
body, as defined in Section 5.2.1.

`Test-AdrContentIntegrity` recalculates the digest and compares it with the
ADR's `content-sha256` value.

## 4. Numbering Workflow

An ADR is unpublished until it receives a number. Acceptance or rejection
alone does not constitute publication.

To publish an ADR, use `Set-AdrNumber` after it becomes `Accepted` or
`Rejected` and while its `number` is `null`. The command performs the
following operations:

1. Assigns the next number in the shared publication sequence.
2. Records the assigned number in the ADR's front matter.
3. Renames the file from `ADR-<UUIDv7>-<kebab-case-title>.md` to
  `ADR-<NNNN>-<kebab-case-title>.md`.

Accepted and rejected ADRs use the same sequence. Each newly assigned number
must be greater than every previously assigned number. Numbers must never
be reused, and an existing number must not be reassigned or replaced.

Publication preserves the UUIDv7, lifecycle status, and decision content.
The number and filename are metadata; updating them does not violate the
content immutability rule in Section 3.1.

The starting number, handling of values beyond four digits, and detailed
command parameter syntax remain to be specified.

```mermaid
flowchart TD
    Start([Unpublished ADR]) --> Status{"Status is Accepted or Rejected?"}
    Status -->|No| Ineligible([Not eligible for numbering])
    Status -->|Yes| HasNumber{"number is null?"}
    HasNumber -->|No| AlreadyNumbered([Already numbered])
    HasNumber -->|Yes| SetNumber["Set-AdrNumber"]
    SetNumber --> Allocate["Assign next number<br/>Shared sequence; greater than all assigned<br/>Never reused"]
    Allocate --> Update["Update front matter"]
    Update --> Rename["Rename file<br/>ADR-UUID-title.md to ADR-NNNN-title.md"]
    Rename --> Published(["Published<br/>UUIDv7, status, and decision content unchanged"])
```

## 5. Record Format and Storage

### 5.1. Identity and Numbering

Every ADR has a permanent UUIDv7 identifier. Assigning a publication number
or renaming the file does not change this identifier.

The publication number is optional metadata assigned by `Set-AdrNumber`.
An unpublished ADR has no number; its front matter contains `number: null`.
A published ADR retains its number through subsequent lifecycle changes.
Publication numbers are displayed in the `NNNN` format.

### 5.2. Front Matter

ADR files begin with YAML front matter. The following example describes an
unpublished draft; `UUIDv7` is a placeholder for its permanent identifier.

```yaml
---
id: UUIDv7
number: null
status: Draft
content-sha256: "<64 lowercase hexadecimal characters>"
---
```

After publication, `number` contains the assigned publication number rather
than `null`. The `status` field contains one of the values defined in
Section 1.

The relationship fields `supersedes`, `superseded-by`, and `related-to`
MUST contain only publication numbers of existing published ADRs. UUIDs
and filenames MUST NOT be used as relationship values. Unpublished ADRs
(those with `number: null`) MUST NOT be referenced by these fields.

#### 5.2.1. Content Integrity

`content-sha256` contains the lowercase hexadecimal SHA-256 digest of the
ADR body, excluding YAML front matter.

The ADR body is the exact byte sequence after the LF that terminates the
closing front-matter delimiter through the end of the file. This includes
the blank line after the delimiter, if present, and any final newline.
The body MUST NOT be trimmed or otherwise normalized before hashing.
Files MUST use the UTF-8 encoding and LF line endings defined in
Section 5.6.

`New-Adr` and `Set-Adr` MUST calculate `content-sha256` from the body
they write. Status changes, number assignment, and filename changes MUST
NOT alter the ADR body or its digest.

When an ADR is read or modified, its calculated digest MUST be compared
with `content-sha256`. A mismatch MUST be reported; software MUST NOT
silently replace the stored digest. An intentional content edit through
`Set-Adr` recalculates the digest while the ADR is `Draft` or `Proposed`.

### 5.3. File Naming

The filename stem follows `ADR-<UUIDv7|NNNN>-<kebab-case-title>`; ADR files
use the `.md` extension.

- Before publication: `ADR-<UUIDv7>-<kebab-case-title>.md`.
- After publication: `ADR-<NNNN>-<kebab-case-title>.md`.

The title component is kebab-case. Publication replaces the UUIDv7 component
of the filename with the assigned number; the UUIDv7 remains in the metadata.

### 5.4. Environment Files

The environment contains `.adr.json`, ADR files, a README, and a template.
`.adr.json` contains environment configruation data. Its schema 
remain to be specified.

The following illustrative layout includes published and unpublished ADRs:

```text
ADR
├── .adr.json
├── ADR-0000-use-architecture-decisions-records.md
├── ADR-0001-short-title.md
├── ...
├── ADR-01a168f8-a8ab-7c42-9773-b2b515f668a7-short-title.md
├── ...
├── README.md
└── TEMPLATE.md
```

### 5.5. ADR Template

New ADRs begin as unpublished drafts. Relationship lists below are empty
until applicable references are supplied using the convention discussed
in Section 5.2.

```markdown
---
id: UUIDv7
number: null
status: Draft
date: YYYY-MM-DD
supersedes: []
superseded-by: []
related-to: []
---

# [Title]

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

### 5.6. Text Encoding and Line Endings

ADR Markdown files MUST be encoded as UTF-8 without a byte order mark
(BOM). They MUST use LF (U+000A) line endings throughout. CRLF and CR
line endings MUST NOT be used. These requirements apply to the entire
file, including YAML front matter.