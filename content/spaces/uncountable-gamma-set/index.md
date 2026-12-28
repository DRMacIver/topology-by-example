---
name: An uncountable γ-set in Cantor space
requires: [ch]
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.GammaPair.gammaSet_uncountable
    lean_proof: 'letI := TopologyByExample.GammaPair.gammaSet_uncountable required_pos_ch; inferInstance'
  - condition: nontrivial
    status: lean
    lean: TopologyByExample.GammaPair.gammaSet_uncountable
    lean_proof: 'letI := TopologyByExample.GammaPair.gammaSet_uncountable required_pos_ch; inferInstance'
lean:
  type: TopologyByExample.GammaPair.GammaSet required_pos_ch
  module: TopologyByExample.Spaces.GammaSet
forms:
  subject: the uncountable γ-set in Cantor space
---
## Definition

Assume the [continuum hypothesis](../../axioms/ch.md). Fix a
[subspace $G$ of Cantor space](../../theorems/gamma-cardinal-p-under-ch.md)
of cardinality $\mathfrak p$ satisfying $S_1(\Omega,\Gamma)$.

## Description

The space is [metrizable](metrizable.md), [second countable](second-countable.md)
and of [size continuum](cardinality-c.md). Its
[$\gamma$ property](gamma-space.md) persists in the
[cocountable refinement](../cocountable-gamma-set/index.md).
