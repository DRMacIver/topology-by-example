---
name: 'The obstruction to both transversal dichotomies at a prescribed product point'
kind: general
concerns:
  properties: [full-transversal-dichotomy, partial-transversal-dichotomy]
  operators: [product]
status: lean
lean: TopologyByExample.Alpha.Transversal.Grid.failure_pi_at
---
## Statement

Let $x=(x_i)_{i\in I}$ be a point of $X=\prod_{i\in I}X_i$.
Write $R(x)$ for the set of $i$ such that $x_i$ has a neighbourhood
different from $X_i$. If $|R(x)|\ge\mathfrak b$, the
[bounding number](bounding-dominating-splitting-numbers.md), then
both the [full](../properties/full-transversal-dichotomy.md) and
[partial](../properties/partial-transversal-dichotomy.md)
transversal dichotomies fail at $x$.

## Proof

*Encoding convergence at a point of a cube.* Write $R=R(x)$.
Fix any $d\in\{0,1\}^R$, with the discrete topology on each
two-point factor. For each $i\in R$ choose a neighbourhood $V_i$
of $x_i$ and a point $y_i$ outside $V_i$. Define $p$ from the cube
to $X$ by
$$
 p(z)_i=
 \begin{cases}
 y_i & i\in R\text{ and }z_i\ne d_i,\\
 x_i & \text{otherwise}.
 \end{cases}
$$
Membership of $p(z)_i$ in $V_i$ tells whether $z_i=d_i$, so $p$
is injective.

For a set $A$ of points of the cube, convergence to $d$ means
that for each $i\in R$ only finitely many $z\in A$ have $z_i\ne d_i$.
These are exactly the points whose images miss $\pi_i^{-1}(V_i)$.
Thus $p[A]\to x$ implies $A\to d$ by injectivity. Conversely, if
$A\to d$, then for each $i\in I$ all but finitely many $z\in A$
satisfy $p(z)_i=x_i$. A basic neighbourhood restricts only finitely
many coordinates, giving $p[A]\to x$.

*Transferring a failure.* By the
[large product theorem](transversal-grid-product.md), each dichotomy
fails somewhere in the cube. For each one take a point $d$ of failure
and the corresponding $p$. Send its witnessing rows through $p$.
Disjointness is preserved and thinnings pull back to thinnings, so
the required converging transversals map to converging transversals.
Any proposed capture at $x$ can be intersected with the range of $p$
and pulled back to a converging set at $d$. This preserves both
cofinite and infinite intersections with the rows, contradicting
the chosen failure. $\blacksquare$
