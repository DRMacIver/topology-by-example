---
name: The countably infinite cofinite space
kind: characterisation
hypotheses: [countable, has-cofinite-topology, ~finite]
spaces: [cofinite-naturals]
status: lean
lean: TopologyByExample.TorontoSpace.cofinite_model
---
## Statement

Every countably infinite space with the [cofinite topology](../properties/has-cofinite-topology.md)
is homeomorphic to the [natural numbers with that topology](../spaces/cofinite-naturals/index.md).

## Proof

Choose a bijection onto $\mathbb N$. The bijection and its inverse
preserve finiteness of complements, so they carry nonempty open sets to
nonempty open sets. $\blacksquare$
