# AI Decision Timeline

## Purpose

This document captures **non-trivial AI-assisted decisions** so that:

- Mistakes are not rediscovered
- Framework invariants remain visible
- AI tools are guided by historical context

This is not a chat log.
This is a **governance artifact**.

---

## When to Add an Entry

Add an entry when:

- AI produced plausible but incorrect output
- A framework invariant was rediscovered
- A fix required multiple AI iterations
- The outcome should influence future AI behavior
- A refusal based on architectural or framework constraints
- A correction after multiple iterations
- Identification of an incorrect assumption

The AI MUST:

1. Propose a new entry for `Docs/ai-decision-timeline.md`
2. Ask for confirmation before writing
3. Use the canonical entry format

Failure to do so is a governance violation.

Do NOT add entries for trivial fixes.

---

## Entry Format

### YYYY-MM-DD — Short Description

**Context**  
What was being built or fixed.

**Observed Failure**  
What went wrong (symptoms).

**Incorrect Assumption**  
What assumption (human or AI) proved false.

**Root Cause**  
The actual invariant or rule that was violated.

**Correct Pattern**  
The canonical approach that resolved the issue.

**Enforcement Update**  
What rule, instruction, or prompt was updated to prevent recurrence.

---

## Current Status

### 2026-12-03 — .NET 11 Razor Build Correction

**Context**  
Upgrading RestaurantMenu to .NET 11 and Oqtane 11.0.0.

**Observed Failure**  
The upgraded client build failed because Razor could not resolve the `Label` component unambiguously and could not parse a checkbox change-handler lambda.

**Incorrect Assumption**  
Existing Razor component references and inline event-handler syntax would compile unchanged under the upgraded Razor compiler.

**Root Cause**  
Importing `Microsoft.AspNetCore.Components.Forms` exposed a generic `Label` component alongside Oqtane's `Label`, and the event-handler lambda was not expressed as an explicit Razor expression.

**Correct Pattern**  
Use the fully qualified `Microsoft.AspNetCore.Components.Forms.EditForm` component without importing the entire Forms namespace, and wrap the checkbox lambda in `@(...)`.

**Enforcement Update**  
Build upgraded modules in Debug and Release before packaging and deployment; resolve compiler errors using the precise component namespace and Razor expression syntax.

