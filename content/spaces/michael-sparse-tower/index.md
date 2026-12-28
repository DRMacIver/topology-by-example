---
name: Michael modification of a sparse tower
requires: [ch]
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.MichaelTower.full_uncountable
    lean_proof: 'letI := TopologyByExample.MichaelTower.full_uncountable required_pos_ch; inferInstance'
  - condition: nontrivial
    status: lean
    lean: TopologyByExample.MichaelTower.full_uncountable
    lean_proof: 'letI := TopologyByExample.MichaelTower.full_uncountable required_pos_ch; inferInstance'
lean:
  type: TopologyByExample.MichaelTower.Full required_pos_ch
  module: TopologyByExample.Spaces.TowerFirstHits
forms:
  subject: the Michael modification of a sparse tower
---
## Definition

Assume the [continuum hypothesis](../../axioms/ch.md) and choose a
[sparse tower](../../theorems/michael-sparse-tower-under-ch.md)
$(x_\alpha)_{\alpha<\omega_1}$. Adjoin to it all finite subsets of
$\mathbb N$. View the resulting set $M$ as a subset of
[Cantor space](../cantor-set/index.md) by identifying sets with
their characteristic functions. At finite sets keep the ordinary
relative neighbourhoods. Make each $x_\alpha$ isolated.

## Description

The singletons of the tower members form an uncountable
[disjoint family of open sets](countable-chain-condition.md).
Nevertheless $M$ is a [γ-space](gamma-space.md). The gaps in the
tower also obstruct the amalgamation of sequences in
[the pointwise function space on $M$](../cp-michael-tower/alpha-1-5.md).
