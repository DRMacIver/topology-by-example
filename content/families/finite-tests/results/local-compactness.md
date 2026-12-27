---
name: 'Local compactness'
order: 16
status: lean
lean: TopologyByExample.FiniteTests.Data.locallyCompact_iff
---
## Statement

The space is [locally compact](../../../properties/locally-compact.md)
if and only if $I$ is finite.

## Proof

*Sufficiency.* At $y$ use $V(y,I,0)$. There is just one record
at each height with the full prescription of $y$, and the sequence
of these records converges to $y$. The resulting neighbourhood is
compact. The same holds after raising the threshold, and the
records themselves are isolated.

*Necessity.* Suppose $I$ is infinite and choose $i\notin J$ for
a basic neighbourhood $V(y,J,k)$. The records omitting $i$ form a
closed discrete set, since each tip has a neighbourhood requiring
$i$. Its intersection with $V(y,J,k)$ contains a record of domain
exactly $J$ at every height above $k$. A compact set containing
this neighbourhood would contain an infinite closed discrete
subspace. $\blacksquare$
