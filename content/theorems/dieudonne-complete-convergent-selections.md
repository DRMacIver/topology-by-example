---
name: In a Dieudonné complete space a map converges along a filter exactly when all neighbourhood assignments have convergent selections
kind: general
concerns: {properties: [dieudonne-complete]}
status: lean
lean: TopologyByExample.Independence.converges_iff_selections
---
## Statement

Let $X$ be [Dieudonné complete](../properties/dieudonne-complete.md),
let $\mathcal F$ be a proper filter on a set $I$ and let
$x:I\to X$. The following are equivalent.

* The map $x$ converges along $\mathcal F$.
* For every choice of a neighbourhood $U_i$ of each $x_i$, there
  are points $y_i\in U_i$ such that $y$ converges along $\mathcal F$.

The limit in the second condition is allowed to depend on the selection.

## Proof

If $x$ converges, take $y=x$. Conversely, fix a compatible complete
uniformity and an entourage $V$. Choose a symmetric entourage $W$ with
$W\circ W\circ W\subseteq V$. Apply the hypothesis to the $W$-balls
about the points $x_i$. The resulting map $y$ converges, so it is
Cauchy. There is $A\in\mathcal F$ such that $(y_i,y_j)\in W$ for
all $i,j\in A$. Then $(x_i,x_j)\in V$ for all $i,j\in A$ by the
choice of $W$. This makes $x$ Cauchy and hence convergent. $\blacksquare$
