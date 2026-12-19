---
name: Counting points by images of orbit representatives in a sequential space
kind: implication
hypotheses: [sequential, semiregular, abelian-homeomorphism-group, finitely-many-orbits, density-at-most-c]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.OrbitRestrictions.sequential
---
## Statement

Let $X$ be [sequential](../properties/sequential.md) and
[semiregular](../properties/semiregular.md), with an
[abelian homeomorphism group](../properties/abelian-homeomorphism-group.md)
and [finitely many orbits](../properties/finitely-many-orbits.md).
If $X$ has [density at most $\mathfrak c$](../properties/density-at-most-c.md),
then it has [cardinality at most $\mathfrak c$](../properties/cardinality-at-most-c.md).
Countably many orbits also suffice.

## Proof

Take a [cover](sequential-cover-by-neighbourhood-intersections.md)
of size at most $\mathfrak c$ in which no member meets two disjoint
open sets. Fix a representative of each orbit. For every homeomorphism
$f$, record one member of the cover containing $f(p)$ for each
representative $p$.

Suppose $f$ and $g$ have the same record. For a nonempty open set $U$
choose a representative $p$ and a homeomorphism $t$ with $t(p)\in U$.
Since the homeomorphisms commute, $t^{-1}[f[U]]$ contains $f(p)$
and $t^{-1}[g[U]]$ contains $g(p)$. These open sets meet the same
member of the cover, so they intersect. Thus $f[U]$ meets $g[U]$.

As in the [argument with local $\pi$-bases](semiregular-abelian-finite-orbits-countable-pi-character-density-bound.md),
semiregularity implies $f(x)$ and $g(x)$ are indistinguishable for
every $x$. Indeed, for regular open $V$ the open set $g[f^{-1}[V]]$
lies in $\overline V$, since otherwise some nonempty open set would
have disjoint images under $f$ and $g$. Thus it lies in $V$.

Three distinct indistinguishable points would admit two noncommuting
transpositions. Hence in each orbit at most two points arise from
one record. There are at most $\mathfrak c^{\aleph_0}=\mathfrak c$
records, giving the bound. $\blacksquare$
