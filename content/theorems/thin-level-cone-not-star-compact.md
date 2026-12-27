---
name: 'Thin level cones over nonempty spaces fail star-compactness'
kind: transfer
operator: thin-level-cone
clauses:
  - [~result.star-compact]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.StarCover.not_starCompact_thin
---
## Statement

For every nonempty $X$, the [thin level cone](../operators/thin-level-cone.md)
over $X$ is not [star-compact](../properties/star-compact.md).

## Proof

Mapping $X$ to a singleton gives a continuous surjection of cones,
sending the apex to the apex and retaining the sequence coordinate.
Continuity there follows from the tail neighbourhoods. The cone over
the singleton is T₁. Its ordinary points can be avoided by taking
a tail neighbourhood at the apex, and away from the apex the level
space is Hausdorff. The complement of the apex is open.

If the original cone were star-compact, its [continuous image](family-star-continuous-images.md)
would be star-compact and therefore [feebly compact](t1-star-compact-implies-feebly-compact.md),
contrary to the [level-zero obstruction](thin-level-cone-not-feebly-compact.md). $\blacksquare$
