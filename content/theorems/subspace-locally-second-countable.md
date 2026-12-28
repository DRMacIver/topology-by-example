---
name: "Local second countability in subspaces"
kind: general
concerns: {properties: [locally-second-countable, second-countable]}
status: lean
lean: TopologyByExample.LocallySecondCountableSpace.of_embedding
---
## Statement

If $X$ is [locally second countable](../properties/locally-second-countable.md), then every subspace of $X$
is [locally second countable](../properties/locally-second-countable.md).

## Proof

Intersect a second countable neighbourhood of the point with the
subspace. The traces of the basis elements form a countable base for
the intersection. $\blacksquare$
