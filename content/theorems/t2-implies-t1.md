---
name: Hausdorff spaces are T₁
kind: implication
hypotheses: [t2]
conclusion: t1
status: lean
lean: instance
cross_ids:
  pi-base: [T000118]
  mathlib: T2Space.t1Space
---
## Statement

Every Hausdorff space is [T₁](../properties/t1.md).

## Proof

Let $y \in X$. Every $x \ne y$ has an open neighbourhood disjoint from some
open neighbourhood of $y$, so in particular not containing $y$. Hence
$X \setminus \{y\}$ is a union of open sets, so it is open and $\{y\}$ is
closed. $\blacksquare$
