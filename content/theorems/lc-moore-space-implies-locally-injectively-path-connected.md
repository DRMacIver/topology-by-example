---
name: A space that is $LC$ and a Moore space is locally injectively path connected
kind: implication
hypotheses:
- lc
- moore-space
conclusion: locally-injectively-path-connected
status: lean
lean: TopologyByExample.ForbiddenTriples.T653
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T653 _ _ h1 hn inferInstance)
---
## Statement

If a space $X$ [is $LC$](../properties/lc.md) and [is a Moore space](../properties/moore-space.md), then $X$ [is locally injectively path connected](../properties/locally-injectively-path-connected.md).

## Proof

$X$ [is regular Hausdorff](moore-space-implies-regular-hausdorff.md), [is Hausdorff](regular-hausdorff-implies-t2.md), and [is locally path connected](lc-implies-locally-path-connected.md). Thus $X$ [is locally injectively path connected](hausdorff-locally-path-connected-implies-locally-injectively-path-connected.md). $\blacksquare$

## Examples

* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is $LC$ and is not locally injectively path connected.
* [The circle](../spaces/circle/index.md) is $LC$ and is a Moore space.
* [The space of rational numbers](../spaces/rationals/index.md) is not locally injectively path connected and is a Moore space.
