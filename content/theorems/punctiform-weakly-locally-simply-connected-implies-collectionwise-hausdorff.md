---
name: A space that is punctiform and weakly locally simply connected is collectionwise Hausdorff
kind: implication
hypotheses:
- punctiform
- weakly-locally-simply-connected
conclusion: collectionwise-hausdorff
status: lean
lean: TopologyByExample.ForbiddenTriples.T525
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T525 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [is punctiform](../properties/punctiform.md) and [is weakly locally simply connected](../properties/weakly-locally-simply-connected.md), then $X$ [is collectionwise Hausdorff](../properties/collectionwise-hausdorff.md).

## Proof

$X$ [has open path components](weakly-locally-simply-connected-implies-open-path-components.md), [is totally path disconnected](punctiform-implies-totally-path-disconnected.md), and [is discrete](totally-path-disconnected-open-path-components-implies-discrete.md). It follows that $X$ [is fully T₄](discrete-implies-fully-t4.md), [is strongly collectionwise normal](fully-t4-implies-strongly-collectionwise-normal.md), and [is collectionwise normal](strongly-collectionwise-normal-implies-collectionwise-normal.md).

Thus $X$ [is collectionwise Hausdorff](collectionwise-normal-implies-collectionwise-hausdorff.md). $\blacksquare$

## Examples

* [Bing's Example G](../spaces/bing-example-g/index.md) is not collectionwise Hausdorff and is punctiform.
* [The Niemytzki plane](../spaces/niemytzki-plane/index.md) is not collectionwise Hausdorff and is weakly locally simply connected.
* [The one-point space](../spaces/one-point-space/index.md) is punctiform and is weakly locally simply connected.
