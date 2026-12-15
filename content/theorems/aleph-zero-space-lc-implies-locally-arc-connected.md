---
name: A space that is an $\aleph_0$-space and $LC$ is locally arc connected
kind: implication
hypotheses:
- aleph-zero-space
- lc
conclusion: locally-arc-connected
status: lean
lean: TopologyByExample.ForbiddenTriples.T344
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T344 _ _ h1 h2 hn)
---
## Statement

If a space $X$ [is an $\aleph_0$-space](../properties/aleph-zero-space.md) and [is $LC$](../properties/lc.md), then $X$ [is locally arc connected](../properties/locally-arc-connected.md).

## Proof

$X$ [is regular Hausdorff](aleph-zero-space-implies-regular-hausdorff.md), [is Hausdorff](regular-hausdorff-implies-t2.md), and [is locally path connected](lc-implies-locally-path-connected.md). Thus $X$ [is locally arc connected](hausdorff-locally-path-connected-implies-locally-arc-connected.md). $\blacksquare$

## Examples

* [The circle](../spaces/circle/index.md) is an $\aleph_0$-space and is $LC$.
* [The space of rational numbers](../spaces/rationals/index.md) is an $\aleph_0$-space and is not locally arc connected.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is $LC$ and is not locally arc connected.
