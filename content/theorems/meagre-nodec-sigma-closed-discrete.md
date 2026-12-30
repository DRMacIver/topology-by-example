---
name: Meagre nodec spaces are σ-closed-discrete
kind: implication
hypotheses: [nodec, ~second-category]
conclusion: sigma-closed-discrete
status: lean
lean: TopologyByExample.NodecSpace.sigmaClosedDiscrete
---
## Statement

Every [meagre](../properties/second-category.md) [nodec](../properties/nodec.md)
space is [$\sigma$-closed-discrete](../properties/sigma-closed-discrete.md).

## Proof

Write the space as a countable union of nowhere dense sets.
Each such set is closed by the nodec property. Every subset
of it is again nowhere dense, hence closed. Thus it is discrete
in its subspace topology. $\blacksquare$
