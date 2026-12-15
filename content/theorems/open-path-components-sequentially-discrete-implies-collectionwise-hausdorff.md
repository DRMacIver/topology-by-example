---
name: A space that has open path components and is sequentially discrete is collectionwise Hausdorff
kind: implication
hypotheses:
- open-path-components
- sequentially-discrete
conclusion: collectionwise-hausdorff
status: lean
lean: TopologyByExample.ForbiddenTriples.T359
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T359 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [has open path components](../properties/open-path-components.md) and [is sequentially discrete](../properties/sequentially-discrete.md), then $X$ [is collectionwise Hausdorff](../properties/collectionwise-hausdorff.md).

## Proof

$X$ [is totally path disconnected](sequentially-discrete-implies-totally-path-disconnected.md), [is discrete](totally-path-disconnected-open-path-components-implies-discrete.md), and [is fully T₄](discrete-implies-fully-t4.md). It follows that $X$ [is strongly collectionwise normal](fully-t4-implies-strongly-collectionwise-normal.md) and [is collectionwise normal](strongly-collectionwise-normal-implies-collectionwise-normal.md).

Thus $X$ [is collectionwise Hausdorff](collectionwise-normal-implies-collectionwise-hausdorff.md). $\blacksquare$

## Examples

* [Half-disc topology](../spaces/half-disc/index.md) is not collectionwise Hausdorff and has open path components.
* [Katětov's subspace of βℕ](../spaces/katetov-subspace/index.md) is not collectionwise Hausdorff and is sequentially discrete.
* [The empty space](../spaces/empty-space/index.md) has open path components and is sequentially discrete.
