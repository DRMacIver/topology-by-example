---
name: 'Cofinite capture on every row at a point of a product'
kind: general
concerns:
  properties: [full-transversal-dichotomy, indiscrete]
  operators: [product]
status: lean
lean: TopologyByExample.Alpha.Transversal.allRowsAt_pi
---
## Statement

Let $x=(x_i)_{i\in I}$ belong to $X=\prod_{i\in I}X_i$. Suppose
fewer than $\mathfrak b$ factors are
[non-indiscrete](../properties/indiscrete.md), where $\mathfrak b$
is the [bounding number](bounding-dominating-splitting-numbers.md).
If [cofinite capture on every row](transversal-all-rows.md) holds at
$x_i$ in $X_i$ for every $i$, then it holds at $x$ in $X$.

## Proof

Write $J=\{i\in I\mid X_i\text{ is non-indiscrete}\}$. For $i\in J$
let $\tau_i$ be the topology on the set $X$ induced by the projection
$\pi_i:X\to X_i$. Since the condition holds at $x_i$, it
[holds at $x$ in $\tau_i$](transversal-all-rows-inducing.md).

A set $A\subseteq X$ converges to $x$ in $\tau_i$ precisely when
$$
 \{a\in A\mid a_i\notin U\}\text{ is finite}
$$
for every neighbourhood $U$ of $x_i$. For an indiscrete factor
this test always holds, since $U=X_i$.

Convergence in the product gives all these tests. Conversely, each
basic neighbourhood of $x$ restricts only finitely many coordinates.
The points of $A$ outside it therefore form a finite union of
finite sets. Thus convergence in the product is equivalent to
convergence in every $\tau_i$ for $i\in J$. As $|J|<\mathfrak b$,
the [common refinement theorem](transversal-all-rows-joint.md) gives
the conclusion. $\blacksquare$
