---
name: 'Hausdorff-valued maps extend uniquely across missing points of a cofinite mapping torus'
kind: general
concerns:
  properties: [t2, strongly-connected, nowhere-locally-compact]
status: lean
lean: TopologyByExample.CofiniteTorus.extension
---
## Statement

Let $S$ be a subspace of the
[cofinite mapping torus](cofinite-mapping-torus.md) $T(g,C)$.
Suppose $S$ meets each vertical section in infinitely many points
and $\{x\in X:q(x,a)\in S\}$ is dense in $X$. Then every continuous
map from $S$ to a [Hausdorff](../properties/t2.md) space extends
uniquely to a continuous map on $T(g,C)$.

## Proof

The preimage of $S$ in $X\times C$ has dense vertical sections
because infinite subsets of $C$ are dense. By the
[dense sections theorem](dense-vertical-sections-hyperconnected.md),
pulling the map back to this preimage gives a continuous function
$f$ of the first coordinate alone.

At every vertex $q(g(x),a)=q(x,b)$ in $S$ we have
$f(g(x))=f(x)$. This equality holds on a dense set since $g$ is a
homeomorphism. By continuity and Hausdorffness it holds throughout
$X$. Now [descend the invariant map](cofinite-mapping-torus-maps.md).
Uniqueness follows since $S$ is dense. $\blacksquare$
