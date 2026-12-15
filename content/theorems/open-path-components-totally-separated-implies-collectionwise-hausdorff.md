---
name: A space that has open path components and is totally separated is collectionwise Hausdorff
kind: implication
hypotheses:
- open-path-components
- totally-separated
conclusion: collectionwise-hausdorff
status: lean
lean: TopologyByExample.ForbiddenTriples.T193
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T193 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [has open path components](../properties/open-path-components.md) and [is totally separated](../properties/totally-separated.md), then $X$ [is collectionwise Hausdorff](../properties/collectionwise-hausdorff.md).

## Proof

$X$ [has open components](open-path-components-implies-open-components.md), [is totally disconnected](totally-separated-implies-totally-disconnected.md), and [is discrete](open-components-totally-disconnected-implies-discrete.md). It follows that $X$ [is fully T₄](discrete-implies-fully-t4.md), [is strongly collectionwise normal](fully-t4-implies-strongly-collectionwise-normal.md), and [is collectionwise normal](strongly-collectionwise-normal-implies-collectionwise-normal.md).

Thus $X$ [is collectionwise Hausdorff](collectionwise-normal-implies-collectionwise-hausdorff.md). $\blacksquare$

## Examples

* [Half-disc topology](../spaces/half-disc/index.md) is not collectionwise Hausdorff and has open path components.
* [Bing's Example G](../spaces/bing-example-g/index.md) is not collectionwise Hausdorff and is totally separated.
* [The empty space](../spaces/empty-space/index.md) has open path components and is totally separated.
