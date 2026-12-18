---
name: Finite lower Vietoris hyperspace of the Noetherian MAD space
construction:
  operator: finite-lower
  args: [noetherian-mad]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.PrivateFiniteLower.nontrivial}
lean:
  type: TopologyByExample.FiniteLower TopologyByExample.NoetherianMAD.Space
  module: TopologyByExample.Spaces.PrivateFiniteLower
forms:
  subject: the finite lower Vietoris hyperspace of the Noetherian MAD space
---
## Definition

Take the [finite lower Vietoris hyperspace](../../operators/finite-lower.md)
of the [Noetherian space of a maximal almost disjoint family](../noetherian-mad/index.md).
Its points are nonempty finite sets. A basic open set requires them
to meet each of a finite list of prescribed open sets.

## Description

The [singleton embedding](../../theorems/finite-lower-frechet-urysohn.md)
preserves a copy of the [nonsequential space](../noetherian-mad/sequential.md).
Thus the hyperspace cannot be Fréchet–Urysohn.
