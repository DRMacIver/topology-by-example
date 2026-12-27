---
name: 'Strong star-Lindelöfness of thin level cones'
kind: transfer
operator: thin-level-cone
rule: iff-all
property: strongly-star-lindelof
status: lean
lean: TopologyByExample.StarCover.StronglyStarLindelof.level_iff
lean_proof: "by have : Countable TopologyByExample.ThinLevels := inferInstanceAs (Countable TopologyByExample.EventuallyConstant); exact TopologyByExample.StarCover.StronglyStarLindelof.level_iff"
---
## Statement

The [thin level cone](../operators/thin-level-cone.md) over $X$ is
[strongly star-Lindelöf](../properties/strongly-star-lindelof.md) if and only if $X$ is.

## Proof

*From the base to the cone.* The cone is a union of the apex and
[countably many continuous images](strongly-star-lindelof-countable-unions.md)
of $X$, one copy $X\times\{y\}$ for each eventually constant sequence
$y$.

*From the cone to the base.* The empty base satisfies the condition vacuously.
Otherwise project onto $X$ off the apex, with any value at the apex.
This projection is continuous on the open part off the apex.
For a fixed level point $y$ the closed copy $X\times\{y\}$ maps
onto $X$. Apply the [closed set criterion for points](point-star-continuity-near-closed-sets.md). $\blacksquare$
