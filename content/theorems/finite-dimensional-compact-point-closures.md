---
name: Compact point closures from closed specialisations in finite dimension
kind: general
concerns:
  properties: [finite-dimensional, compact, van-douwen-d-space]
status: lean
lean: TopologyByExample.TailDimension.compact_singleton_of_closed_specializations
---
## Statement

Let $X$ be [finite-dimensional](../properties/finite-dimensional.md).
If each point specialises to a closed point, then every point has
compact closure. In particular this holds for finite-dimensional
[D-spaces](../properties/van-douwen-d-space.md).

## Proof

Suppose $\dim X\le n$ and $x\in X$. If there were $n+2$ distinct
closed points $p_0,\ldots,p_{n+1}$ in $\overline{\{x\}}$, the sets
$$
U_i=X\setminus\{p_j:j\ne i\}
$$
would form a finite open cover. In any open shrinking that still
covers $X$, the $i$th set must contain $p_i$, so it contains $x$.
This contradicts the dimension bound.

Given an open cover of $\overline{\{x\}}$, choose one member for each
of its finitely many closed points. Every $y\in\overline{\{x\}}$
specialises to a closed point still in this closure, so the member
chosen there also contains $y$.

In a D-space, assign $X$ on $\overline{\{y\}}$ and its complement
elsewhere. A closed discrete kernel must meet $\overline{\{y\}}$ to
cover $y$. Every point of the kernel is closed, as required.
$\blacksquare$
