---
name: Weak Lindelöfness of an Alexandroff duplicate
kind: transfer
operator: alexandroff-duplicate
clauses:
  - [~result.weakly-lindelof, arg1.lindelof]
  - [~arg1.lindelof, result.weakly-lindelof]
status: lean
lean: TopologyByExample.AlexandroffDuplicate.weaklyLindelof_iff
lean_proof: "⟨TopologyByExample.AlexandroffDuplicate.weaklyLindelof_iff.mp, TopologyByExample.AlexandroffDuplicate.weaklyLindelof_iff.mpr⟩"
---
## Statement

The [Alexandroff duplicate](../operators/alexandroff-duplicate.md) of $X$ is
[weakly Lindelöf](../properties/weakly-lindelof.md) if and only if $X$ is [Lindelöf](../properties/lindelof.md).

## Proof

*From the space to the duplicate.* The duplicate of a Lindelöf space is
[Lindelöf](alexandroff-duplicate-lindelof.md), hence
[weakly Lindelöf](lindelof-implies-weakly-lindelof.md).

*From the duplicate to the space.* Pull an open cover of $X$ back along the projection.
Countably many inverse images have dense union, so they cover all the isolated outer points.
The corresponding cover members therefore cover $X$. $\blacksquare$
