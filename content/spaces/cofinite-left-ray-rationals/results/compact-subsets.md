---
name: Compact subsets
status: lean
lean: TopologyByExample.CofiniteLeftRayRat.isCompact_iff
order: 1
---
## Statement

A nonempty subset $K$ is compact if and only if it has a greatest element.

## Proof

If $K$ has a greatest element $x$, any open set containing $x$ misses only
finitely many points of $K$. Thus an open cover of $K$ has a finite subcover.

If $K$ has no greatest element, the strict lower rays $(-\infty,a)$ with
$a\in K$ cover $K$. No finite subfamily covers it, since the largest of the
chosen endpoints is missed. $\blacksquare$
