---
name: Uniform-height cones preserve the Hausdorff property
kind: transfer
operator: uniform-cone
rule: all-implies
property: t2
lean: instance
status: lean
---
## Statement

The [uniform-height cone](../operators/uniform-cone.md) over a Hausdorff space is Hausdorff.

## Proof

Any two distinct positive-height points lie in the open subspace $X \times (0, 1]$, which is Hausdorff as a product of Hausdorff spaces, so they are separated by disjoint open subsets of $X \times (0, 1]$. A positive-height point $(x, t)$ and the apex $v$ are separated by the disjoint open sets $X \times (t/2, 1]$ and $\{v\} \cup (X \times (0, t/2))$. $\blacksquare$
