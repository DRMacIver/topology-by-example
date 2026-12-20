---
name: Counting images of orbit representatives in sequential semi-Hausdorff spaces
kind: implication
hypotheses: [semi-hausdorff, abelian-homeomorphism-group, finitely-many-orbits, sequential, density-at-most-c]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.OrbitRestrictions.semi_sequential
---
## Statement

A [sequential](../properties/sequential.md)
[semi-Hausdorff](../properties/semi-hausdorff.md) space $X$ with
[abelian homeomorphism group](../properties/abelian-homeomorphism-group.md)
and [finitely many orbits](../properties/finitely-many-orbits.md)
has [cardinality at most $\mathfrak c$](../properties/cardinality-at-most-c.md)
if it has [density at most $\mathfrak c$](../properties/density-at-most-c.md).

## Proof

Take a [cover of size at most $\mathfrak c$](sequential-cover-by-neighbourhood-intersections.md)
in which no member meets two disjoint open sets. Choose one point $p$
from each orbit. For every homeomorphism $f$, record a cover member
containing $f(p)$ for each of these points.

Suppose $f,g$ give the same record. For a nonempty open set $U$ take
a chosen $p$ and a homeomorphism $t$ with $t(p)\in U$. Commutativity
gives $f(p)\in t^{-1}[f[U]]$ and $g(p)\in t^{-1}[g[U]]$. These open
sets meet the same cover member, so they intersect. Consequently
$f[U]$ meets $g[U]$.

The [regular open set argument](semi-hausdorff-abelian-orbits-pi-density-bound.md)
now gives $f=g$. There are at most $\mathfrak c$ records, since each
has only finitely many entries. Each orbit therefore has size at most
$\mathfrak c$, and their finite union does too. $\blacksquare$
