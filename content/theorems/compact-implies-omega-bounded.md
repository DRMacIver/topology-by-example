---
name: Compact spaces are ω-bounded
kind: implication
hypotheses: [compact]
conclusion: omega-bounded
status: lean
lean: IsClosed.isCompact
lean_proof: "fun _ _ ↦ isClosed_closure.isCompact"
---
## Statement

Every [compact](../properties/compact.md) space is
[ω-bounded](../properties/omega-bounded.md).

## Proof

The closure of any countable subset is closed, hence compact as a closed
subset of a compact space. $\blacksquare$
