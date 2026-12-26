---
name: Quasi-H-closedness of an Alexandroff duplicate
kind: transfer
operator: alexandroff-duplicate
clauses:
  - [~result.quasi-h-closed, arg1.compact]
  - [~arg1.compact, result.quasi-h-closed]
status: lean
lean: TopologyByExample.AlexandroffDuplicate.quasiHClosed_iff
lean_proof: "⟨TopologyByExample.AlexandroffDuplicate.quasiHClosed_iff.mp, TopologyByExample.AlexandroffDuplicate.quasiHClosed_iff.mpr⟩"
---
## Statement

The [Alexandroff duplicate](../operators/alexandroff-duplicate.md) of $X$ is
[quasi-H-closed](../properties/quasi-h-closed.md) if and only if $X$ is [compact](../properties/compact.md).

## Proof

*From the space to the duplicate.* A [compact base gives a compact duplicate](alexandroff-duplicate-compact.md),
which is [quasi-H-closed](compact-implies-quasi-h-closed.md).

*From the duplicate to the space.* Pull an open cover of $X$ back along the projection.
Finitely many inverse images have closures covering the duplicate.
Every outer point is isolated, so it must belong to one of those inverse images.
Thus the corresponding original members cover $X$. $\blacksquare$
