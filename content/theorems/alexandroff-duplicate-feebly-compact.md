---
name: Feeble compactness of an Alexandroff duplicate
kind: transfer
operator: alexandroff-duplicate
clauses:
  - [~result.feebly-compact, arg1.countably-compact]
  - [~arg1.countably-compact, result.feebly-compact]
status: lean
lean: TopologyByExample.AlexandroffDuplicate.feeblyCompact_iff
lean_proof: "⟨TopologyByExample.AlexandroffDuplicate.feeblyCompact_iff.mp, TopologyByExample.AlexandroffDuplicate.feeblyCompact_iff.mpr⟩"
---
## Statement

The [Alexandroff duplicate](../operators/alexandroff-duplicate.md) of $X$ is
[feebly compact](../properties/feebly-compact.md) if and only if $X$ is [countably compact](../properties/countably-compact.md).

## Proof

*From the space to the duplicate.* Countable compactness
[passes to the duplicate](alexandroff-duplicate-countably-compact.md) and
[implies feeble compactness](countably-compact-implies-feebly-compact.md).

*From the duplicate to the space.* Feeble compactness makes the duplicate
[pseudocompact](feebly-compact-implies-pseudocompact.md).
This [forces the base to be countably compact](alexandroff-duplicate-pseudocompact.md). $\blacksquare$
