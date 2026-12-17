---
name: A space that is $LC$ and monotonically normal is locally injectively path connected
kind: implication
hypotheses:
- lc
- monotonically-normal
conclusion: locally-injectively-path-connected
status: lean
lean: TopologyByExample.ForbiddenTriples.T470
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T470 _ _ h1 hn inferInstance)
---
## Statement

If a space $X$ [is $LC$](../properties/lc.md) and [is monotonically normal](../properties/monotonically-normal.md), then $X$ [is locally injectively path connected](../properties/locally-injectively-path-connected.md).

## Proof

$X$ [is hereditarily collectionwise normal](monotonically-normal-implies-hereditarily-collectionwise-normal.md), [is collectionwise normal](hereditarily-collectionwise-normal-implies-collectionwise-normal.md), and [is normal](collectionwise-normal-implies-normal.md). It follows that $X$ [is T₁](monotonically-normal-implies-t1.md), [is R₀](t1-implies-r0.md), and [is completely regular](normal-r0-implies-completely-regular.md).

It follows that $X$ [is T₀](t1-implies-t0.md), [is functionally Hausdorff](completely-regular-t0-implies-functionally-hausdorff.md), and [is Urysohn](functionally-hausdorff-implies-urysohn.md). It follows that $X$ [is Hausdorff](urysohn-implies-t2.md) and [is locally path connected](lc-implies-locally-path-connected.md).

Thus $X$ [is locally injectively path connected](hausdorff-locally-path-connected-implies-locally-injectively-path-connected.md). $\blacksquare$

## Examples

* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is $LC$ and is not locally injectively path connected.
* [The circle](../spaces/circle/index.md) is $LC$ and is monotonically normal.
* [The space of rational numbers](../spaces/rationals/index.md) is not locally injectively path connected and is monotonically normal.
