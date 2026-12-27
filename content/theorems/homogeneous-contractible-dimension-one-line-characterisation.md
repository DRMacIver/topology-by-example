---
name: The real line among homogeneous contractible curves
kind: characterisation
hypotheses: [homogeneous, contractible, t2, normal, second-countable, baire, nondegenerate, dim-at-most-one]
spaces: [real-line]
status: lean
lean: TopologyByExample.PolishSpaces.line_of_contractible_dimAtMostOne
---
## Statement

Every nondegenerate [homogeneous](../properties/homogeneous.md)
[contractible](../properties/contractible.md) second-countable normal
Hausdorff [Baire space](../properties/baire.md) of
[covering dimension at most one](../properties/dim-at-most-one.md)
is homeomorphic to the [real line](../spaces/real-line/index.md).

## Proof

By [the dimension bound and contractibility](dimension-one-contractible-no-circle.md)
the space contains no circle. Apply the
[recognition theorem without circles](homogeneous-contractible-no-circle-line.md).
$\blacksquare$
