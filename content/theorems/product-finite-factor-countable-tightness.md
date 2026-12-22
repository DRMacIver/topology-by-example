---
name: Products of countably tight spaces with finite spaces
kind: transfer
operator: product
clauses:
  - [~arg1.countable-tightness, ~arg2.finite, result.countable-tightness]
  - [~arg1.finite, ~arg2.countable-tightness, result.countable-tightness]
status: lean
lean: TopologyByExample.countablyTight_prod_finite
lean_proof: >-
  ⟨fun h k ↦ by let := h; let := k; exact TopologyByExample.countablyTight_prod_finite,
  fun h k ↦ by let := h; let := k; exact TopologyByExample.countablyTight_finite_prod⟩
---
## Statement

The [product](../operators/product.md) of a
[countably tight](../properties/countable-tightness.md) space $X$ and a
[finite](../properties/finite.md) space $Y$ is countably tight.

## Proof

Let $A\subseteq X\times Y$ and $(x,y)\in\overline{A}$. For $z\in Y$ put $B_z=\{w\in X:(w,z)\in A\}$. Let $N$ be the least
open neighbourhood of $y$, which exists because $Y$ is finite. Some $z\in N$ has $x\in\overline{B_z}$.
Otherwise each $z\in N$ has an open $U_z\ni x$ disjoint from $B_z$, and
$\bigl(\bigcap_{z\in N}U_z\bigr)\times N$ is a neighbourhood of $(x,y)$ disjoint from $A$.

Choose a countable $D\subseteq B_z$ with $x\in\overline{D}$. Every neighbourhood of $(x,y)$ contains
$U\times\{z\}$ for some neighbourhood $U$ of $x$, and hence a point of the countable set
$D\times\{z\}\subseteq A$.
Interchanging the factors gives the same conclusion for $Y\times X$. $\blacksquare$
