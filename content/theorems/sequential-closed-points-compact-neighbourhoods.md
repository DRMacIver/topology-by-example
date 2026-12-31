---
name: 'Compact neighbourhood closures at closed specialisations in sequential spaces'
kind: general
concerns:
  properties: [sequential, collectionwise-hausdorff, core-compact, weakly-locally-compact, locally-relatively-compact]
status: lean
lean: TopologyByExample.ClosedPointRetraction.relative_seq
---
## Statement

Let $X$ be [sequential](../properties/sequential.md) and
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md).
Suppose every point specialises to a closed point. If $X$ is
[weakly locally compact](../properties/weakly-locally-compact.md) or
[core-compact](../properties/core-compact.md), then $X$ is
[locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

Two distinct closed points form a closed discrete set and hence
have disjoint open neighbourhoods. Thus the closed points form a
Hausdorff subspace and each $x$ has a unique closed specialisation $r(x)$.

For $x_n\to x$, restrict to the compact convergent sequence with
its limit, mapping the terms to $x_n$ and the limit to $x$.
The [closed-specialisation argument for sequential images](compact-closures-of-sequential-images.md)
shows that $r(x_n)\to r(x)$. In that argument one separates a
closed point from a closed discrete set missing it, which is possible
here by adjoining the point to the set and using collectionwise
Hausdorffness. Sequentiality now makes $r$ continuous. Apply the
[closed-point retraction criterion](closed-point-retractions-compact-neighbourhoods.md).
$\blacksquare$
