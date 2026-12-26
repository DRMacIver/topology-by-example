---
name: Almost Lindelöfness of an Alexandroff duplicate
kind: transfer
operator: alexandroff-duplicate
clauses:
  - [~result.almost-lindelof, arg1.lindelof]
  - [~arg1.lindelof, result.almost-lindelof]
status: lean
lean: TopologyByExample.AlexandroffDuplicate.almostLindelof_iff
lean_proof: "⟨TopologyByExample.AlexandroffDuplicate.almostLindelof_iff.mp, TopologyByExample.AlexandroffDuplicate.almostLindelof_iff.mpr⟩"
---
## Statement

The [Alexandroff duplicate](../operators/alexandroff-duplicate.md) of $X$ is
[almost Lindelöf](../properties/almost-lindelof.md) if and only if $X$ is [Lindelöf](../properties/lindelof.md).

## Proof

*From the space to the duplicate.* The duplicate of a Lindelöf space is
[Lindelöf](alexandroff-duplicate-lindelof.md), hence
[almost Lindelöf](lindelof-implies-almost-lindelof.md).

*From the duplicate to the space.* The duplicate is
[weakly Lindelöf](almost-lindelof-implies-weakly-lindelof.md),
which [forces the base to be Lindelöf](alexandroff-duplicate-weakly-lindelof.md). $\blacksquare$
