---
name: Products of $G_\delta$ spaces with a second countable factor
kind: transfer
operator: product
clauses:
- - ~arg1.gdelta-space
  - ~arg2.gdelta-space
  - ~arg2.second-countable
  - result.gdelta-space
- - ~arg1.gdelta-space
  - ~arg2.gdelta-space
  - ~arg1.second-countable
  - result.gdelta-space
status: lean
lean: TopologyByExample.GDeltaSpace.product_second
---
## Statement

If $X,Y$ are $G_\delta$ spaces and at least one factor is second countable, then $X\times Y$ is a $G_\delta$ space.

## Proof

Suppose $Y$ has a countable basis $\mathcal B$. For an open set $W\subseteq X\times Y$ and each $B\in\mathcal B$, let $U_B$ be the union of all open sets $U\subseteq X$ with $U\times B\subseteq W$. By the product topology $W=\bigcup_{B\in\mathcal B} U_B\times B$. Each open rectangle in the union is a countable union of closed rectangles, by writing each side as a countable union of closed sets. Thus $W$ is a countable union of closed sets. The other case follows by interchanging the factors. $\blacksquare$
