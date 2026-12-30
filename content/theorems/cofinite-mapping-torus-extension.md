---
name: 'Extending maps across missing points in a cofinite mapping torus'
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
and the labels of its surviving vertices are dense in $X$. Then
every continuous map from $S$ to a Hausdorff space extends
uniquely to $T(g,C)$.

## Proof

The preimage of $S$ in $X\times C$ has dense vertical sections
because infinite subsets of $C$ are dense. By the
[dense sections theorem](dense-vertical-sections-hyperconnected.md),
pulling the map back to this preimage gives a continuous function
$f$ of the first coordinate alone.

At every surviving vertex $q(g(x),a)=q(x,b)$ we have
$f(g(x))=f(x)$. This equality holds on a dense set since $g$ is a
homeomorphism. By continuity and Hausdorffness it holds throughout
$X$. Now [descend the invariant map](cofinite-mapping-torus-maps.md).
Uniqueness follows since $S$ is dense. $\blacksquare$
