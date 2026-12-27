---
name: "Locally finite families of singletons"
kind: general
concerns: {properties: [t1, discrete]}
status: lean
lean: TopologyByExample.closed_discrete_of_locallyFinite
---
## Statement

Let $D$ be a subset of a [$T_1$ space](../properties/t1.md).
If the family $\{\{x\}:x\in D\}$ is locally finite, then $D$
is closed and [discrete](../properties/discrete.md).

## Proof

Every $y$ has a neighbourhood meeting $D$ in a finite set.
Remove the finitely many points of this set other than $y$.
The result is still a neighbourhood of $y$ since the removed
points are closed. It misses $D$ if $y\notin D$ and isolates
$y$ in $D$ otherwise. $\blacksquare$
