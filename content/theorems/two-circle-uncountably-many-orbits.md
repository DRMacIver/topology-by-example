---
name: 'A two-circle space of countable spread has uncountably many homeomorphism orbits'
kind: general
concerns:
  properties: [finitely-many-orbits, countable-spread, homeomorphism-fixed-point-property]
status: lean
lean: TopologyByExample.HalfLineBridges.Invariance.many_orbits
---
## Statement

Let the space $X$ of centres in the
[two-circle construction](two-circle-real-charts.md) be an uncountable
[$T_1$](../properties/t1.md) space in which each point has a
neighbourhood with countable closure. Place the intervals of each circle
inside a punctured circle parametrised by $\mathbb R$, translating their
coordinates by distinct nonnegative multiples of $8$. If the resulting
space $Y$ has [countable spread](../properties/countable-spread.md), then
the action of its homeomorphism group has uncountably many
[orbits](../properties/finitely-many-orbits.md).

## Proof

Let $A$ be the first circle and $p$ its pole, the omitted point. Let
$J_{ij}$ be the intervals on the second circle and $q_{ij}$ their
midpoints, the *junctions*. Put
$K(p)=\bigcap_{U\in\mathcal N(p)}\operatorname{int}\overline U$. Every
homeomorphism [fixes $p$](two-circle-common-fixed-point.md), so $K(p)$
is invariant. By the same theorem's proof it contains every nonisolated
centre. Moreover $K(p)\cap A=\{p\}$,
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
