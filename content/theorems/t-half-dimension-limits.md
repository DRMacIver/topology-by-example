---
name: 'Finite dimension bounds the number of limits in a $T_{1/2}$ space'
kind: general
concerns:
  properties: [t-half, finite-dimensional]
status: lean
lean: TopologyByExample.WeakLimits.bounded_half
---
## Statement

In a [finite-dimensional](../properties/finite-dimensional.md)
[$T_{1/2}$](../properties/t-half.md) space there is a uniform finite bound
on the number of points to which an infinite set converges. Here $S$
converges to $x$ when every neighbourhood of $x$ contains all but finitely
many points of $S$.

## Proof

Suppose the covering dimension is at most $d$. We show that $d+1$ is
such a bound. If an infinite set $S$ converges to $d+2$ distinct points,
each is nonisolated and therefore closed. For each of them delete the other $d+1$ from the
space. This gives an open cover in which each of the marked points
belongs to just one member. Shrink the cover to an open cover of
multiplicity at most $d+1$. Each of the $d+2$ sets still contains
its own marked point and hence almost all of $S$. Their intersection
is therefore nonempty, a contradiction. $\blacksquare$
