---
name: Finite covering dimension bounds simultaneous limits
kind: general
concerns:
  properties: [t1, finite-dimensional]
status: lean
lean: TopologyByExample.WeakLimits.bounded_of_dimension
---
## Statement

In a [$T_1$](../properties/t1.md)
[finite-dimensional](../properties/finite-dimensional.md) space there
is a uniform finite bound on the number of limits of an infinite set.
Here $S$ converges to $x$ when every neighbourhood of $x$ contains
all but finitely many points of $S$.

## Proof

Suppose the covering dimension is at most $d$. Given $d+2$ distinct
points $x_i$, let $U_i$ be the complement of the other $d+1$ points.
These open sets cover the space. Shrink them to an open cover
$(V_i)$ of multiplicity at most $d+1$. Each $x_i$ belongs to $V_i$,
as it belonged to no other member of the original cover. If an
infinite set converged to all the $x_i$, all but finitely many of
its points would lie in every $V_i$, contradicting the multiplicity
bound. $\blacksquare$
