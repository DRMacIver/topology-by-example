---
name: 'The ordered pair extension of a compact zero-dimensional Hausdorff space has a basis of compact open sets'
kind: general
concerns: {properties: [compact, zero-dimensional, t2, compact-open-basis]}
status: lean
lean: TopologyByExample.OrderedCantorPairs.Extension.prespectral
---
## Statement

If $X$ is [compact](../properties/compact.md), [zero-dimensional](../properties/zero-dimensional.md) and [Hausdorff](../properties/t2.md), then its [ordered pair extension](ordered-pair-extension.md) has a [basis of compact open sets](../properties/compact-open-basis.md).

## Proof

Given a neighbourhood of a point, intersect it with a [compact open totally separated neighbourhood](ordered-pair-extension-compact-charts.md) of that point. Inside the latter, clopen sets form a basis, by compactness and total separation. A clopen neighbourhood contained in the intersection is compact and open in the whole extension. $\blacksquare$
