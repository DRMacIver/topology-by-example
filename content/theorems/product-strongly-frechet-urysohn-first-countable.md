---
name: Strong Fréchet–Urysohn selection with a first-countable factor
kind: transfer
operator: product
clauses:
  - [~arg1.strongly-frechet-urysohn, ~arg2.first-countable, result.strongly-frechet-urysohn]
exchange: true
lean_proof: "fun h _ ↦ TopologyByExample.StronglyFrechetUrysohn.prod h"
status: lean
lean: TopologyByExample.StronglyFrechetUrysohn.prod
---
## Statement

The [product](../operators/product.md) of a [strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md) space
and a [first-countable](../properties/first-countable.md) space, in
either order, is strongly Fréchet–Urysohn.

## Proof

Write the product as $X\times Y$ with $Y$ first countable. Let $A_n$ decrease and
$(x,y)\in\bigcap_n\overline{A_n}$ and take a decreasing neighbourhood
base $(V_n)$ at $y$. Let $B_n$ be the projection of $A_n\cap(X\times V_n)$
onto $X$. For each neighbourhood $U$ of $x$, the set $U\times V_n$
meets $A_n$, so $x\in\overline{B_n}$. The sets $B_n$ decrease if the
$A_n$ decrease.

Choose $x_n\in B_n$ with $x_n\to x$ and then $y_n\in V_n$ such that
$(x_n,y_n)\in A_n$. The decreasing base ensures $y_n\to y$,
so these pairs converge to $(x,y)$. $\blacksquare$
