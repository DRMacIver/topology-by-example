---
name: A space that is an $\aleph_0$-space and $LC$ is locally injectively path connected
kind: implication
hypotheses:
- aleph-zero-space
- lc
conclusion: locally-injectively-path-connected
status: lean
lean: TopologyByExample.ForbiddenTriples.T344
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T344 _ _ h1 h2 hn)
---
## Statement

If a space $X$ [is an $\aleph_0$-space](../properties/aleph-zero-space.md) and [is $LC$](../properties/lc.md), then $X$ [is locally injectively path connected](../properties/locally-injectively-path-connected.md).

## Proof

$X$ [is regular Hausdorff](aleph-zero-space-implies-regular-hausdorff.md), [is Hausdorff](regular-hausdorff-implies-t2.md), and [is locally path connected](lc-implies-locally-path-connected.md). Thus $X$ [is locally injectively path connected](hausdorff-locally-path-connected-implies-locally-injectively-path-connected.md). $\blacksquare$

## Examples

* [The circle](../spaces/circle/index.md) is an $\aleph_0$-space and is $LC$.
* [The space of rational numbers](../spaces/rationals/index.md) is an $\aleph_0$-space and is not locally injectively path connected.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is $LC$ and is not locally injectively path connected.
