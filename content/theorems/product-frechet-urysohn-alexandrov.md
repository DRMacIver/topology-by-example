---
name: Products of Fréchet–Urysohn spaces with Alexandrov spaces
kind: transfer
operator: product
clauses:
  - [~arg1.frechet-urysohn, ~arg2.alexandrov, result.frechet-urysohn]
  - [~arg1.alexandrov, ~arg2.frechet-urysohn, result.frechet-urysohn]
status: lean
lean: TopologyByExample.frechet_prod_alexandrov_right
lean_proof: >-
  ⟨fun _ _ ↦ TopologyByExample.frechet_prod_alexandrov_right,
  fun _ _ ↦ TopologyByExample.frechet_prod_alexandrov_left⟩
---
## Statement

The [product](../operators/product.md) of a
[Fréchet–Urysohn](../properties/frechet-urysohn.md) space and an
[Alexandrov](../properties/alexandrov.md) space is Fréchet–Urysohn.

## Proof

Let $X$ be Fréchet–Urysohn and $Y$ Alexandrov. Take $A\subseteq X\times Y$
and $(x,y)\in\overline A$. Write $N$ for the least neighbourhood of $y$
and $B$ for the projection of $A\cap(X\times N)$ onto $X$. Every open
neighbourhood $U$ of $x$ meets $B$, since $U\times N$ meets $A$.

Choose a sequence $a_n\in B$ converging to $x$. For each $n$ choose
$b_n\in N$ with $(a_n,b_n)\in A$. Every neighbourhood of $y$ contains
all $b_n$, so $(a_n,b_n)$ converges to $(x,y)$. Interchanging the
factors gives the other order. $\blacksquare$
