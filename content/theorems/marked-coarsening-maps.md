---
name: Continuous maps between spaces coarsened at sets of marks
kind: general
concerns:
  properties: [sequential, unique-sequential-limits, gdelta-points, fixed-point-property]
status: lean
lean: TopologyByExample.MarkedCoarsening.continuous_between_iff
---
## Statement

Let $X,Y$ be [sequential](../properties/sequential.md), and let $Y$
have [unique sequential limits](../properties/unique-sequential-limits.md)
and [$G_\delta$ points](../properties/gdelta-points.md). For $A\subseteq X$,
let $X[A]$ retain exactly the old open sets missing $A$ or having countable
complement. Define $Y[B]$ similarly for $B\subseteq Y$.

A map $f\colon X[A]\to Y[B]$ is continuous precisely when $f\colon X\to Y$
is continuous and the following hold for each $a\in A$. The closure of
$B$ is taken in $Y$.

* If $f(a)\in\overline B$, every fibre except possibly the one over $f(a)$
  is countable.
* If $f(a)\notin\overline B$, the fibre over $f(a)$ is cocountable.

## Proof

*Necessity.* Every countable closed subset of $Y$ stays closed in $Y[B]$.
Compose with $X\to X[A]$ and apply the [countable closed set test for
continuity](countable-closed-test-continuity.md). This gives old continuity.
Since $Y$ has unique sequential limits, singletons are closed. For any
$y\ne f(a)$ the preimage of $Y\setminus\{y\}$ is a neighbourhood of $a$,
hence cocountable. If $f(a)$ is outside $\overline B$, write its singleton
as an intersection of countably many old open sets, removing $\overline B$
from each. The resulting sets are open in $Y[B]$ and their preimages
are cocountable, so the fibre is cocountable.

*Sufficiency.* The preimage of an open set $U$ of $Y[B]$ is old open.
If it contains $a\in A$ with $f(a)\in\overline B$, then $U$ meets $B$.
Its complement is countable and pulls back to a countable union of
countable fibres. Otherwise, if the preimage contains a mark, it contains
a cocountable fibre. $\blacksquare$
