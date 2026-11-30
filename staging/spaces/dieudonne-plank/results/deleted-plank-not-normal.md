---
name: The plank without its corner is an open subspace that is not normal
status: lean
lean: TopologyByExample.DieudonnePlank.isOpen_deleted_and_not_normalSpace
order: 1
---
## Statement

For $X = \mathbb{R}$, the subspace $T \setminus \{(p, \omega)\}$ is open in $T$, and it is not
[normal](../../../properties/normal.md).

## Proof

The plank is a product of two Hausdorff spaces, so it is Hausdorff and its points are closed;
hence the complement of the corner is open.

The space $F$ is T₁ and $[0, \omega]$ is Hausdorff. Any countably many neighbourhoods of $p$ have
a common point other than $p$: each omits only countably many points of $X$, so together they omit
only countably many, and $X$ is uncountable. The natural numbers are distinct points of
$[0, \omega]$ converging to $\omega$. So $T \setminus \{(p, \omega)\}$ is not normal, by the theorem
that [such a product with one point removed is neither normal nor countably paracompact](../../../theorems/deleted-product-not-normal.md).
$\blacksquare$

The same argument applies to every uncountable $X$.
