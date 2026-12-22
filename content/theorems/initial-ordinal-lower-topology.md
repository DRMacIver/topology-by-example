---
name: Toronto spaces of prescribed infinite cardinality from initial ordinals
kind: general
concerns: {properties: [artinian, hereditarily-connected, toronto, compact, lindelof]}
status: lean
lean: TopologyByExample.LowerOrdinal.initial
---
## Statement

Let $\kappa$ be an infinite cardinal, viewed as its initial ordinal. Give it
the [lower set topology](ordinal-lower-topology-sizes-and-covers.md).
The resulting space has cardinality $\kappa$, is
[Toronto](../properties/toronto.md), and fails to be
[compact](../properties/compact.md). It is [Lindelöf](../properties/lindelof.md)
if and only if $\operatorname{cf}(\kappa)=\aleph_0$.

## Proof

The [ordinal criteria](ordinal-lower-topology-sizes-and-covers.md) give
the cardinality and the Toronto property immediately. An infinite initial
ordinal has no largest element, since removing a largest element would
give a smaller ordinal of the same cardinality. Hence no finite subset is
cofinal. This rules out compactness and leaves $\aleph_0$ as the only
possible countable cofinality. $\blacksquare$
