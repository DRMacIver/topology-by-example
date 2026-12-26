---
name: Compact neighbourhoods and large levels
order: 15
when: [bounded-remainder]
status: lean
lean: TopologyByExample.LevelRefinement.Beta.local_iff
---
## Statement

Suppose $h$ is bounded on $R$. The space $X_h$ is weakly locally
compact if and only if only finitely many levels contain infinitely
many principal ultrafilters.

## Proof

*Finitely many large levels give compact neighbourhoods.*
Call a level large if it contains infinitely many principal points.
Take $n$ bounding all the large levels. The complement of the
[compact set $K_n$](compact-stages.md) consists of principal points
and is finite on each level. These points have disjoint singleton
neighbourhoods in $\beta\mathbb N$, so the complement is small.
Thus $K_n$ is open, and all other points are isolated.

*Compact neighbourhoods bound the large levels.*
The [compact remainder](compact-remainder.md) is covered by the interiors
of finitely many compact neighbourhoods. Let $K$ be their compact union.
Its [heights are bounded](../../../theorems/level-ideal-compactness.md).
For each $m$ above that bound the compact set $K_m$ has a closed subset
$K_m\setminus\operatorname{int}K$ consisting entirely of isolated
principal points. This subset is compact and discrete, hence finite.
It contains all principal points of height $m$. Thus every large level
lies below the chosen bound. $\blacksquare$
