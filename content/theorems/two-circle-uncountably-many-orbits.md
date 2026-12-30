---
name: 'Uncountably many homeomorphism orbits in the two-circle space'
kind: general
concerns:
  properties: [finitely-many-orbits, countable-spread, homeomorphism-fixed-point-property]
status: lean
lean: TopologyByExample.HalfLineBridges.Invariance.many_orbits
---
## Statement

Under the hypotheses of the
[common fixed point theorem](two-circle-common-fixed-point.md),
suppose in addition that the two-circle space $Y$ has
[countable spread](../properties/countable-spread.md).
Then the action of its homeomorphism group has uncountably many
[orbits](../properties/finitely-many-orbits.md).

## Proof

Use $K(p)$ from the common fixed point theorem. It is invariant and
contains every nonisolated centre. Moreover $K(p)\cap A=\{p\}$,
since $A$ is an open Hausdorff subspace and any two of its points
have disjoint open neighbourhoods in $Y$.

Consider an orbit $H$ through a nonisolated centre. It lies in $K(p)$
and misses $p$, since $p$ is fixed. Thus $H$ misses $A$ entirely.
We show $H$ has an isolated point.

If $H$ contains a junction $q_{ij}$, this point is isolated in $H$
since $J_{ij}\setminus\{q_{ij}\}$ lies in $A$. Otherwise take a
point $x$ of $H\cap X$ that is isolated in $H\cap X$. Such a point
exists by the well-founded construction of the bases. Indeed, if a
basic set meets $H\cap X$ away from its own centre, descend to one
of its constituent pieces that meets $H\cap X$. This cannot continue
indefinitely.

Take a neighbourhood of $x$ in $X$ meeting $H$ only in $x$. The
corresponding region is a neighbourhood in $Y$ and adds only points
of $A$ and junctions. This isolates $x$ in $H$.

Every orbit with an isolated point is discrete, by transitivity, so
countable spread makes each of these orbits countable. Uncountably
many are needed to cover the nonisolated centres. $\blacksquare$
