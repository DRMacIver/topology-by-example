---
name: A space that has open path components and is totally separated is strongly Choquet
kind: implication
hypotheses:
- open-path-components
- totally-separated
conclusion: strongly-choquet
status: lean
lean: TopologyByExample.ForbiddenTriples.T231
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T231 _ _ h1 hn inferInstance)
---
## Statement

If a space $X$ [has open path components](../properties/open-path-components.md) and [is totally separated](../properties/totally-separated.md), then $X$ [is strongly Choquet](../properties/strongly-choquet.md).

## Proof

$X$ [has open components](open-path-components-implies-open-components.md), [is totally disconnected](totally-separated-implies-totally-disconnected.md), and [is discrete](open-components-totally-disconnected-implies-discrete.md). It follows that $X$ [is weakly locally compact](discrete-implies-weakly-locally-compact.md), [is Hausdorff](totally-separated-implies-t2.md), and [is R₁](t2-implies-r1.md).

Thus $X$ [is strongly Choquet](weakly-locally-compact-r1-implies-strongly-choquet.md). $\blacksquare$

## Examples

* [The gap grid](../spaces/gap-grid/index.md) has open path components and is not strongly Choquet.
* [The empty space](../spaces/empty-space/index.md) has open path components and is totally separated.
* [The space of rational numbers](../spaces/rationals/index.md) is not strongly Choquet and is totally separated.
