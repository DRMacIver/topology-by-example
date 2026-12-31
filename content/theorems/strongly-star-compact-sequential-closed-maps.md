---
name: Closed maps from strongly star-compact spaces
kind: general
concerns: {properties: [strongly-star-compact, t2, sequential]}
status: lean
lean: TopologyByExample.StarCover.StronglyStarCompact.isClosedMap
---
## Statement

Every continuous map from a
[strongly star-compact](../properties/strongly-star-compact.md) space
to a [sequential](../properties/sequential.md)
[Hausdorff](../properties/t2.md) space is closed.

## Proof

Let $f:X\to Y$ be such a map and $F$ a closed subset of $X$.
Since [$f(F)$ is countably compact](strongly-star-compact-closed-set-hausdorff-images.md),
each sequence in $f(F)$ has a cluster point there. If the sequence
converges in $Y$, its limit is its only cluster point by Hausdorffness.
Thus $f(F)$ contains all its sequential limits and is closed by
sequentiality. $\blacksquare$
