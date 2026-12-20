---
name: The countably infinite indiscrete space
kind: characterisation
hypotheses: [countable, indiscrete, ~finite]
spaces: [indiscrete-naturals]
status: lean
lean: TopologyByExample.TorontoSpace.indiscrete_model
---
## Statement

Every countably infinite space with the [indiscrete topology](../properties/indiscrete.md)
is homeomorphic to the [natural numbers with that topology](../spaces/indiscrete-naturals/index.md).

## Proof

Choose a bijection onto $\mathbb N$. The only open sets on either
side are the empty set and the whole space, so the bijection is a
homeomorphism. $\blacksquare$
