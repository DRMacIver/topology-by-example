---
name: 'Star-Lindelöfness of thin level cones'
kind: transfer
operator: thin-level-cone
rule: iff-all
property: star-lindelof
status: lean
lean: TopologyByExample.StarCover.StarLindelof.level_iff
lean_proof: "by have : Countable TopologyByExample.ThinLevels := inferInstanceAs (Countable TopologyByExample.EventuallyConstant); exact TopologyByExample.StarCover.StarLindelof.level_iff"
---
## Statement

The [thin level cone](../operators/thin-level-cone.md) over $X$ is
[star-Lindelöf](../properties/star-lindelof.md) if and only if $X$ is.

## Proof

*From the base to the cone.* The cone is a union of the apex and
[countably many continuous images](star-lindelof-countable-unions.md)
of $X$, one copy $X\times\{y\}$ for each eventually constant sequence
$y$.

*From the cone to the base.* The empty base satisfies the condition vacuously.
Otherwise project onto $X$ off the apex, with any value at the apex.
This projection is continuous on the open part off the apex.
For a fixed level point $y$ the closed copy $X\times\{y\}$ maps
onto $X$. If $k$ is the level of $y$, the set of points at
levels below $2(k+1)$ is a closed neighbourhood of this copy missing
the apex. It is closed since its complement is an open tail with the
apex, and each point of the copy has a neighbourhood using only levels
at most $k+1$. Apply the [closed set criterion for families](family-star-continuity-near-closed-sets.md). $\blacksquare$
