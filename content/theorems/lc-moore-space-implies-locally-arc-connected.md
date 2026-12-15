---
name: A space that is $LC$ and a Moore space is locally arc connected
kind: implication
hypotheses:
- lc
- moore-space
conclusion: locally-arc-connected
status: lean
lean: TopologyByExample.ForbiddenTriples.T653
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T653 _ _ h1 hn inferInstance)
---
## Statement

If a space $X$ [is $LC$](../properties/lc.md) and [is a Moore space](../properties/moore-space.md), then $X$ [is locally arc connected](../properties/locally-arc-connected.md).

## Proof

$X$ [is regular Hausdorff](moore-space-implies-regular-hausdorff.md), [is Hausdorff](regular-hausdorff-implies-t2.md), and [is locally path connected](lc-implies-locally-path-connected.md). Thus $X$ [is locally arc connected](hausdorff-locally-path-connected-implies-locally-arc-connected.md). $\blacksquare$

## Examples

* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is $LC$ and is not locally arc connected.
* [The circle](../spaces/circle/index.md) is $LC$ and is a Moore space.
* [The space of rational numbers](../spaces/rationals/index.md) is not locally arc connected and is a Moore space.
