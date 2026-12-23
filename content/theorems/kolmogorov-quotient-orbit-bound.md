---
name: Counting distinguishable points from homeomorphism orbits
kind: general
concerns:
  operators: [kolmogorov-quotient]
  properties: [r1, r0, finite-dimensional, countable-pi-character, density-at-most-c, finitely-many-orbits, open-orbits]
status: lean
lean: TopologyByExample.QuotientOrbitBounds.quotient_bound
---
## Statement

Let $X$ have [countable $\pi$-character](../properties/countable-pi-character.md)
and [density at most $\mathfrak c$](../properties/density-at-most-c.md).
Suppose its homeomorphism orbits are [open](../properties/open-orbits.md)
or [finite in number](../properties/finitely-many-orbits.md).
If $X$ is [$R_1$](../properties/r1.md), or if it is both
[$R_0$](../properties/r0.md) and [finite-dimensional](../properties/finite-dimensional.md),
its [Kolmogorov quotient](../operators/kolmogorov-quotient.md) has at
most $\mathfrak c$ points.

## Proof

Pass to the quotient $Q$. Both [openness of the orbits](kolmogorov-quotient-open-orbits.md)
and [finiteness of their number](kolmogorov-quotient-finitely-many-orbits.md)
pass to $Q$, as does [countable $\pi$-character](kolmogorov-quotient-countable-pi-character.md).
The image of a dense set gives a dense subset $D$ of $Q$ of size
at most $\mathfrak c$.

In the first case $Q$ is [Hausdorff](kolmogorov-quotient-r1.md), so
distinct points have disjoint neighbourhoods. In the second case $Q$
is [$T_1$](kolmogorov-quotient-r0.md) and has
[finite covering dimension](kolmogorov-quotient-finite-dimensional.md),
say at most $n$. Any $n+2$ distinct points then have neighbourhoods
with empty common intersection. Indeed, for each point take the open
set omitting all the others. These sets cover $Q$ and admit an open
shrinking of order at most $n+1$. Each chosen point can belong only to
its own set, so the shrinking gives the required neighbourhoods.

In either case fix one point $x$ of an orbit and a countable local
$\pi$-base $(B_k)$ there. For each point $y$ in the orbit choose a
homeomorphism $h_y$ taking $x$ to $y$. Assign $y$ a sequence whose
$k$th term lies in $D\cap h_y[B_k]$. If a finite list of points
receives the same sequence, any neighbourhoods of those points have
a common point. Their inverse images under the respective $h_y$ have
intersection containing some $B_k$, so the shared $k$th term works.

Thus each sequence represents at most one point in the Hausdorff case
and at most $n+1$ in the finite-dimensional case. There are at most
$\mathfrak c^{\aleph_0}=\mathfrak c$ sequences per orbit. The orbits
are finite in number or each meets $D$, so $|Q|\leq\mathfrak c$. $\blacksquare$

The same count bounds the size of
[Hausdorff spaces with open orbits](t2-open-orbits-pi-character-small-density.md)
and of [finite-dimensional $T_1$ spaces with finitely many orbits](t1-finite-dimensional-finitely-many-orbits-pi-character-small-density.md)
that have countable $\pi$-character and density at most $\mathfrak c$.
