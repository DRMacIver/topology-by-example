---
name: A space that is a D-space in the sense of van Douwen and nonempty has a closed point
kind: implication
hypotheses:
- van-douwen-d-space
- ~empty-space-property
conclusion: has-closed-point
status: lean
lean: TopologyByExample.ForbiddenTriples.k12_3
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k12_3 _ _ h1 h2 hn)
---
## Statement

If a space $X$ [is a D-space in the sense of van Douwen](../properties/van-douwen-d-space.md) and [is nonempty](../properties/empty-space-property.md), then $X$ [has a closed point](../properties/has-closed-point.md).

## Proof

Assign the neighbourhood $X$ to every point. The D-space property gives
a closed discrete set $D$ whose assigned neighbourhoods cover $X$. Since
$X$ is nonempty, $D$ must contain some point $d$. The singleton $\{d\}$
is closed in the discrete space $D$, hence closed in $X$ since $D$ is
closed in $X$. $\blacksquare$

## Examples

* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is nonempty and has no closed point.
* [The circle](../spaces/circle/index.md) is nonempty and is a D-space in the sense of van Douwen.
* [The empty space](../spaces/empty-space/index.md) has no closed point and is a D-space in the sense of van Douwen.
