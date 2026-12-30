---
name: 'The obstruction to local second countability survives in subspaces meeting every exceptional fibre'
kind: general
concerns:
  properties: [locally-second-countable, second-countable]
status: lean
lean: TopologyByExample.LuzinResolution.Midpoint.locus
---
## Statement

Let $K$ be any subspace of a [resolved prism](resolved-prism.md)
$X_E$ meeting every exceptional fibre. Assume that
$E\subseteq[-1,1]$ satisfies the
[Luzin condition](luzin-resolution-sites.md). For $p\in K$,
there is a second countable neighbourhood of $p$ in $K$
if and only if there is one in $X_E$.

## Proof

One direction follows by intersecting a second countable
neighbourhood with $K$. For the other, suppose every
neighbourhood of $p$ in $X_E$ meets uncountably many
exceptional fibres. This is equivalent to the absence of
a second countable neighbourhood by the
[subspace criterion](resolved-prism-subspaces.md).

Given a neighbourhood in $K$, take inside it the trace of a
basic neighbourhood of $p$ in $X_E$. At an ordinary point
this basic neighbourhood is defined by the base coordinates,
so every exceptional fibre met lies entirely inside it. At a
point of $F_x$ one can also restrict $z_x$, but this coordinate
is constant on every exceptional fibre other than $F_x$.
Thus all but at most one fibre met still lie entirely inside
the basic neighbourhood. The trace on $K$ therefore meets
uncountably many exceptional fibres. The subspace criterion
again excludes second countability. $\blacksquare$
