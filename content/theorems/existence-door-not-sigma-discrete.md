---
name: 'Existence of a door space that is not $\sigma$-discrete'
kind: general
concerns: {properties: [door, sigma-discrete, below-measurable]}
status: lean
lean: TopologyByExample.DoorSpace.exists_not_sigmaDiscrete_iff
---
## Statement

A [door space](../properties/door.md) that is not
[$\sigma$-discrete](../properties/sigma-discrete.md) exists if and
only if there is a measurable cardinal.

## Proof

Every $\sigma$-discrete space is
[countable-dimensional](sigma-discrete-implies-countable-dimensional.md),
and [the converse holds for door spaces](door-countable-dimensional-imply-sigma-discrete.md).
Apply the [measurable cardinal criterion for countable dimension](existence-door-not-countable-dimensional.md).
$\blacksquare$
