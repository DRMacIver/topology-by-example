---
name: 'Indiscrete copies over finitely many points preserve $\alpha_{1.5}$'
kind: general
concerns:
  properties: [alpha-1-5]
  operators: [single-point-blowup, single-point-countable-blowup, single-point-continuum-blowup, single-point-power-blowup, single-point-super-blowup]
status: lean
lean: TopologyByExample.Alpha.half_finite_copies
---
## Statement

Let $X$ have [$\alpha_{1.5}$](../properties/alpha-1-5.md). Over each
of finitely many points of $X$ adjoin any number of copies. Give the
enlarged space $Y$ the topology induced by the retraction $r:Y\to X$
collapsing each copy to its original. Then $Y$ has $\alpha_{1.5}$.

## Proof

Let $S_n$ be pairwise disjoint countably infinite sets converging to
$y\in Y$. Their traces $T_n=S_n\cap X$ have only finitely many points
outside each neighbourhood of $r(y)$. If infinitely many are finite,
retain those indices and put $A=\varnothing$. Otherwise apply
$\alpha_{1.5}$ to the disjoint infinite traces and obtain a set $A$
converging to $r(y)$ which almost contains $T_n$ for infinitely many
indices. Retain those indices.

Let $K$ be the intersection of all neighbourhoods of $r(y)$. For any
point $z\notin K$ a neighbourhood misses $z$, so only finitely many
points of $S_n$ can project to $z$. There are only finitely many $z$
over which copies have been added. Consequently the set
$$
\left(\bigcup_n S_n\right)\cap\left(A\cup r^{-1}K\right)
$$
almost contains each retained row. Thus it is countably infinite.
It converges to $y$, since the preimage of a neighbourhood of $r(y)$
contains $r^{-1}K$ and all but finitely many points of $A$.
$\blacksquare$
