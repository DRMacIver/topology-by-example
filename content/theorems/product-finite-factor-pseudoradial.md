---
name: Products of pseudoradial spaces with finite spaces
kind: transfer
operator: product
clauses:
  - [~arg1.pseudoradial, ~arg2.finite, result.pseudoradial]
  - [~arg1.finite, ~arg2.pseudoradial, result.pseudoradial]
status: lean
lean: TopologyByExample.RadialMore.pseudo_prod_finite
lean_proof: >-
  ⟨fun h k ↦ by let := h; let := k; exact TopologyByExample.RadialMore.pseudo_prod_finite,
  fun h k ↦ by let := h; let := k; exact TopologyByExample.RadialMore.pseudo_finite_prod⟩
---
## Statement

The [product](../operators/product.md) of a
[pseudoradial](../properties/pseudoradial.md) space $X$ and a
[finite](../properties/finite.md) space $Y$ is pseudoradial.

## Proof

Let $A\subseteq X\times Y$ contain the limits of all transfinite sequences of its points, and let
$(x,y)\in\overline{A}$. For $z\in Y$ put $B_z=\{w\in X:(w,z)\in A\}$. Let $N$ be the least
open neighbourhood of $y$, which exists because $Y$ is finite. Some $z\in N$ has $x\in\overline{B_z}$.
Otherwise each $z\in N$ has an open $U_z\ni x$ disjoint from $B_z$, and
$\bigl(\bigcap_{z\in N}U_z\bigr)\times N$ is a neighbourhood of $(x,y)$ disjoint from $A$.

The set $B_z$ contains the limits of its transfinite sequences, because a transfinite sequence
$x_\alpha\to x'$ in $B_z$ gives $(x_\alpha,z)\to(x',z)$ in $A$. So $B_z$ is closed and
$(x,z)\in A$. The constant sequence $(x,z)$ converges to $(x,y)$, so $(x,y)\in A$.
Interchanging the factors gives the same conclusion for $Y\times X$. $\blacksquare$
