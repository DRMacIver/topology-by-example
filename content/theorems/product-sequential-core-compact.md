---
name: 'Sequential products with a core-compact factor'
kind: transfer
operator: product
clauses:
  - [~arg1.sequential, ~arg1.core-compact, ~arg2.sequential, result.sequential]
exchange: true
status: lean
lean: TopologyByExample.Alpha.CompactProducts.sequential_core
lean_proof: >-
  fun _ _ _ ↦ TopologyByExample.Alpha.CompactProducts.sequential_core
---
## Statement

The [product](../operators/product.md) of two
[sequential](../properties/sequential.md) spaces is sequential
if one factor is [core-compact](../properties/core-compact.md).

## Proof

Let $X$ be the core-compact factor and $Y$ the other.
Take a sequentially closed $A\subseteq X\times Y$ and $(x,y)\notin A$.
For $z\in Y$ the set $U_z=\{w:(w,z)\notin A\}$ is open in $X$,
as its complement is sequentially closed. Choose an open
neighbourhood $V$ of $x$ with [$V\ll U_y$](../glossary/way-below-relation.md). We claim that
$B=\{z:V\ll U_z\}$ is open.

Suppose $z_n\notin B$ and $z_n\to z\in B$. By
[interpolation](way-below-interpolation.md) take open $W$ with
$V\ll W\ll U_z$. Then $W$ cannot be contained in any $U_{z_n}$.
Choose $w_n\in W$ with $(w_n,z_n)\in A$. The sequence $(w_n)$
clusters in $U_z$, since otherwise the open sets meeting only finitely
many terms would cover $U_z$ and finitely many would cover $W$.
As $X$ is [pseudoradial](sequential-implies-pseudoradial.md), a
[subsequence converges](pseudoradial-cluster-subsequence.md) to
some $w\in U_z$. This gives $(w,z)\in A$, a contradiction.

Thus $Y\setminus B$ is sequentially closed and hence closed.
Now $V\times B$ is an open neighbourhood of $(x,y)$ missing $A$.
$\blacksquare$
