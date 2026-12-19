---
name: The Kolmogorov quotient when local path connectedness fails
kind: general
concerns: {operators: [kolmogorov-quotient], properties: [strongly-locally-homogeneous, homogeneous, locally-path-connected, totally-path-disconnected]}
status: lean
lean: TopologyByExample.StrongLocalPaths.pathless_quotient
---
## Statement

If a [homogeneous](../properties/homogeneous.md),
[strongly locally homogeneous](../properties/strongly-locally-homogeneous.md)
space $X$ fails to be [locally path connected](../properties/locally-path-connected.md),
its [Kolmogorov quotient](../operators/kolmogorov-quotient.md) is
[totally path disconnected](../properties/totally-path-disconnected.md).

## Proof

Choose one representative of each class of indistinguishable points.
The resulting section of the quotient map is continuous, since every
open set in $X$ is a union of whole classes. A path between distinct
classes would give, by composition with the section, a path in $X$
between distinguishable points. This would
[force local path connectedness](strong-local-distinguishable-path.md).
$\blacksquare$
