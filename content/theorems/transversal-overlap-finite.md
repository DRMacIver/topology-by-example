---
name: Testing arbitrary overlaps with finite sets of copies
kind: general
concerns:
  properties: [full-transversal-dichotomy]
status: lean
lean: TopologyByExample.Alpha.unrestrictedFull_iff_finite_inducing
---
## Statement

A space $Y$ satisfies the
[unrestricted full dichotomy](transversal-overlap.md) if and only if
the [full transversal dichotomy](../properties/full-transversal-dichotomy.md)
holds on every space $X$ admitting a finite-to-one surjection
$f:X\to Y$ that [induces the topology](transversal-row-lift.md) of
$X$ and has at most countably many fibres of size greater than one.

## Proof

*From arbitrary overlaps to finite sets of copies.* The full
dichotomy holds on [every space with topology induced by a map
to $Y$](transversal-overlap-inducing.md). This includes the
surjections in the statement.

*From finite sets of copies to arbitrary overlaps.* The identity of
$Y$ is one of these surjections, so the ordinary full dichotomy holds
on $Y$. Fix $y\in Y$ and any sequence of countably infinite rows
$S_n$ converging to $y$. Only points of the countable set
$E=\bigcup_n S_n$ can occur in these rows.

Choose an injection $p:E\to\mathbb N$. Take
$$
 X=(Y\times\{0\})\cup\{(z,k):z\in E,\ 1\le k\le p(z)\},
$$
where $k$ ranges over the natural numbers. Give $X$ the topology
induced by $f(z,k)=z$. Thus all copies of a point belong to exactly
the same open sets. The map is onto and the fibres are singletons
off $E$. Over $E$ the fibre sizes $p(z)+1$ are finite and distinct,
so only finitely many fall below any given bound.

The hypothesis gives the full dichotomy at $(y,0)$. The
[criterion for growing fibres](transversal-overlap-growth.md)
now gives the unrestricted test at $y$ for all rows in $E$,
in particular for the original $S_n$. $\blacksquare$
