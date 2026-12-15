---
name: Attaching lines reflects countable metacompactness
kind: transfer
operator: attached-lines
clauses:
  - [~result.countably-metacompact, arg1.countably-metacompact]
status: lean
lean: TopologyByExample.AttachedLines.metacompact
lean_proof: "fun h ↦ by let := h; exact TopologyByExample.AttachedLines.metacompact"
---
## Statement

If the space $L(X)$ with [attached lines](../operators/attached-lines.md) is
[countably metacompact](../properties/countably-metacompact.md), so is $X$.

## Proof

Collapsing each line onto its origin retracts $L(X)$ onto the
[zero section](attached-lines-zero-section.md). Countable metacompactness
[passes to retracts](retract-countably-metacompact.md). $\blacksquare$
