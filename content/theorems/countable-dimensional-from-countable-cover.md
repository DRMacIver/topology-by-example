---
name: 'Countable covers by countable-dimensional subspaces'
kind: general
concerns: {properties: [countable-dimensional]}
status: lean
lean: TopologyByExample.CountableDimensionalSpace.of_cover
---
## Statement

A space covered by countably many
[countable-dimensional](../properties/countable-dimensional.md)
subspaces is countable-dimensional.

## Proof

Cover each subspace by countably many zero-dimensional subspaces.
Together these still form a countable family, and each has the subspace
topology inherited from the whole space. $\blacksquare$
