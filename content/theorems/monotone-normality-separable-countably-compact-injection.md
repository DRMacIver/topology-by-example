---
name: 'Countably compact separable spaces mapping injectively into monotonically normal spaces'
kind: general
concerns:
  properties: [monotonically-normal, countably-compact, separable, compact, first-countable]
status: lean
lean: TopologyByExample.AlphaMonotone.compact_first
---
## Statement

Let $Y$ be a [countably compact](../properties/countably-compact.md)
[separable](../properties/separable.md) space. If $Y$ admits a
continuous injection into a [monotonically normal](../properties/monotonically-normal.md)
space, it is [compact](../properties/compact.md) and
[first countable](../properties/first-countable.md).

## Proof

*The image.* Let $Z$ be the image with its subspace topology.
It is [monotonically normal](subspace-monotonically-normal.md),
hence regular and Hausdorff. It is separable and countably compact
by continuity. Thus $Z$ has the
[countable chain condition](separable-implies-countable-chain-condition.md),
so is [hereditarily Lindelöf](monotonically-normal-countable-chain-condition-imply-hereditarily-lindelof.md).
In particular $Z$ is [compact](lindelof-countably-compact-implies-compact.md).
Its points are [$G_\delta$ sets](t2-hereditarily-lindelof-implies-gdelta-points.md),
so $Z$ is [first countable](countably-compact-regular-gdelta-points-implies-first-countable.md).

*The inverse map.* Each closed subset of $Y$ is countably compact.
Its image in $Z$ is countably compact and Lindelöf, hence compact
and therefore closed. The continuous bijection from $Y$ to $Z$ is
thus a homeomorphism. $\blacksquare$
