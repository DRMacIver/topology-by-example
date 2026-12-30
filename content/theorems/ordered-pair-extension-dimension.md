---
name: Two zero-dimensional pieces in an ordered pair extension
kind: general
concerns: {properties: [zero-dimensional, countable-dimensional]}
status: lean
lean: TopologyByExample.OrderedCantorPairs.Extension.countable_dimension
---
## Statement

The [ordered pair extension](ordered-pair-extension.md) of a zero-dimensional space is [countable-dimensional](../properties/countable-dimensional.md).

## Proof

The old space is zero-dimensional. The subspace of added points is discrete since each of its points has a neighbourhood meeting no other added point. These two zero-dimensional subspaces cover the extension. $\blacksquare$
