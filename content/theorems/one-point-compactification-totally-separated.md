---
name: If a one-point compactification is totally separated, so is the space
kind: transfer
operator: one-point-compactification
clauses:
  - [~result.totally-separated, arg1.totally-separated]
status: lean
lean: TopologyByExample.totallySeparatedSpace_of_onePoint
lean_proof: "fun _ ↦ TopologyByExample.totallySeparatedSpace_of_onePoint"
---
## Statement

If $X^*$ is [totally separated](../properties/totally-separated.md), then so is
$X$.

## Proof

Let $x \ne y$ in $X$. Some set $U$, open and closed in $X^*$, contains $x$ but not
$y$ (the form of total separatedness by open and closed sets). Then $U \cap X$ is
open and closed in the subspace $X$, and contains $x$ but not $y$. $\blacksquare$
