---
name: Products of sequential spaces with Alexandrov spaces
kind: transfer
operator: product
clauses:
  - [~arg1.sequential, ~arg2.alexandrov, result.sequential]
  - [~arg1.alexandrov, ~arg2.sequential, result.sequential]
status: lean
lean: TopologyByExample.sequential_prod_alexandrov_right
lean_proof: >-
  ⟨fun _ _ ↦ TopologyByExample.sequential_prod_alexandrov_right,
  fun _ _ ↦ TopologyByExample.sequential_prod_alexandrov_left⟩
---
## Statement

The [product](../operators/product.md) of a [sequential](../properties/sequential.md)
space and an [Alexandrov](../properties/alexandrov.md) space is sequential.

## Proof

Let $X$ be sequential and $Y$ Alexandrov. Suppose $A\subseteq X\times Y$
is sequentially closed and $(x,y)\in\overline A$. The section
$A_y=\{a:(a,y)\in A\}$ is sequentially closed by continuity of
$a\mapsto(a,y)$, hence closed in $X$.

Let $N$ be the least neighbourhood of $y$. For each open neighbourhood
$U$ of $x$, choose $(a,b)\in A\cap(U\times N)$. The constant sequence
at $(a,b)$ converges to $(a,y)$, so $a\in A_y$. Thus $x\in\overline{A_y}=A_y$
and $(x,y)\in A$. Interchanging the factors gives the other order.
$\blacksquare$
