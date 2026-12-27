---
name: "Countable unions of σ-discrete subspaces"
kind: general
concerns: {properties: [sigma-discrete]}
status: lean
lean: TopologyByExample.SigmaDiscreteSpace.of_iUnion
---
## Statement

A countable union of [σ-discrete](../properties/sigma-discrete.md) subspaces
is σ-discrete.

## Proof

Cover each subspace by countably many discrete layers.
Each layer is discrete in the whole space by transitivity
of the subspace topology. Taking all the layers gives a
countable cover. $\blacksquare$
