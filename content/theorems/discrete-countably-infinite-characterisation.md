---
name: The countably infinite discrete space
kind: characterisation
hypotheses: [countable, discrete, ~finite]
spaces: [discrete-naturals]
status: lean
lean: TopologyByExample.TorontoSpace.discrete_model
---
## Statement

Every countably infinite space with the [discrete topology](../properties/discrete.md)
is homeomorphic to the [natural numbers with that topology](../spaces/discrete-naturals/index.md).

## Proof

Choose a bijection onto $\mathbb N$. Every subset on each side is open,
so the bijection is a homeomorphism. $\blacksquare$
