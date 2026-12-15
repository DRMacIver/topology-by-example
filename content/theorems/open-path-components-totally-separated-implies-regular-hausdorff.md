---
name: A space that has open path components and is totally separated is regular Hausdorff
kind: implication
hypotheses:
- open-path-components
- totally-separated
conclusion: regular-hausdorff
status: lean
lean: TopologyByExample.ForbiddenTriples.T330
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T330 _ _ h1 hn inferInstance)
---
## Statement

If a space $X$ [has open path components](../properties/open-path-components.md) and [is totally separated](../properties/totally-separated.md), then $X$ [is regular Hausdorff](../properties/regular-hausdorff.md).

## Proof

$X$ [has open components](open-path-components-implies-open-components.md), [is totally disconnected](totally-separated-implies-totally-disconnected.md), and [is discrete](open-components-totally-disconnected-implies-discrete.md). It follows that $X$ [is metrizable](discrete-implies-metrizable.md), [is regular](metrizable-implies-regular.md), and [is Hausdorff](totally-separated-implies-t2.md).

Thus $X$ [is regular Hausdorff](conditions-imply-regular-hausdorff.md). $\blacksquare$

## Examples

* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) has open path components and is not regular Hausdorff.
* [The empty space](../spaces/empty-space/index.md) has open path components and is totally separated.
* [The countable tightness modification of Novák’s space](../spaces/tight-novak/index.md) is not regular Hausdorff and is totally separated.
