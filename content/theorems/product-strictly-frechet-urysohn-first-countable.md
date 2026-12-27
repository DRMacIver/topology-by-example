---
name: Strict Fréchet–Urysohn selection with a first-countable factor
kind: transfer
operator: product
clauses:
  - [~arg1.strictly-frechet-urysohn, ~arg2.first-countable, result.strictly-frechet-urysohn]
exchange: true
lean_proof: "fun h _ ↦ TopologyByExample.StrictlyFrechetUrysohn.prod h"
status: lean
lean: TopologyByExample.StrictlyFrechetUrysohn.prod
---
## Statement

The [product](../operators/product.md) of a [strictly Fréchet–Urysohn](../properties/strictly-frechet-urysohn.md) space
and a [first-countable](../properties/first-countable.md) space, in
either order, is strictly Fréchet–Urysohn.

## Proof

Write the product as $X\times Y$ with $Y$ first countable. Let
$(x,y)\in\bigcap_n\overline{A_n}$ and take a decreasing neighbourhood
base $(V_n)$ at $y$. Let $B_n$ be the projection of $A_n\cap(X\times V_n)$
onto $X$. For each neighbourhood $U$ of $x$, the set $U\times V_n$
meets $A_n$, so $x\in\overline{B_n}$.

Choose $x_n\in B_n$ with $x_n\to x$ and then $y_n\in V_n$ such that
$(x_n,y_n)\in A_n$. The decreasing base ensures $y_n\to y$,
so these pairs converge to $(x,y)$. $\blacksquare$
