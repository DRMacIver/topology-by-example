---
name: A space that has open path components and is sequentially discrete is strongly Choquet
kind: implication
hypotheses:
- open-path-components
- sequentially-discrete
conclusion: strongly-choquet
status: lean
lean: TopologyByExample.ForbiddenTriples.T555
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T555 _ _ h1 inferInstance hn)
---
## Statement

If a space $X$ [has open path components](../properties/open-path-components.md) and [is sequentially discrete](../properties/sequentially-discrete.md), then $X$ [is strongly Choquet](../properties/strongly-choquet.md).

## Proof

$X$ [is totally path disconnected](sequentially-discrete-implies-totally-path-disconnected.md), [is discrete](totally-path-disconnected-open-path-components-implies-discrete.md), and [is locally finite](discrete-implies-locally-finite.md). Thus $X$ [is strongly Choquet](locally-finite-implies-strongly-choquet.md). $\blacksquare$

## Examples

* [The empty space](../spaces/empty-space/index.md) has open path components and is sequentially discrete.
* [The gap grid](../spaces/gap-grid/index.md) has open path components and is not strongly Choquet.
* [The rigid tree layer](../spaces/rigid-tree-layer/index.md) is sequentially discrete and is not strongly Choquet.
