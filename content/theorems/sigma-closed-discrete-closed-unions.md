---
name: "Countable closed unions of σ-closed-discrete subspaces"
kind: general
concerns: {properties: [sigma-closed-discrete]}
status: lean
lean: TopologyByExample.SigmaClosedDiscreteSpace.of_closed_iUnion
---
## Statement

A countable union of closed [σ-closed-discrete](../properties/sigma-closed-discrete.md) subspaces
is σ-closed-discrete.

## Proof

Cover each subspace by countably many closed discrete layers.
Each layer is discrete in the whole space by transitivity
of the subspace topology. It is also closed, since the
subspace is closed. Taking all the layers gives a
countable cover. $\blacksquare$
