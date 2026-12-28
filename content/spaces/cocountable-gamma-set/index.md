---
name: Cocountable refinement of an uncountable γ-set
requires: [ch]
construction:
  operator: cocountable-refinement
  args: [uncountable-gamma-set]
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.GammaPair.gammaSet_refined_uncountable
    lean_proof: 'letI := TopologyByExample.GammaPair.gammaSet_refined_uncountable required_pos_ch; inferInstance'
  - condition: nontrivial
    status: lean
    lean: TopologyByExample.GammaPair.gammaSet_refined_uncountable
    lean_proof: 'letI := TopologyByExample.GammaPair.gammaSet_refined_uncountable required_pos_ch; inferInstance'
lean:
  type: TopologyByExample.CocountableRefinement (TopologyByExample.GammaPair.GammaSet required_pos_ch)
  module: TopologyByExample.Spaces.GammaSet
forms:
  subject: the cocountable refinement of the uncountable γ-set
---
## Definition

Assume the [continuum hypothesis](../../axioms/ch.md). Take the
[uncountable $\gamma$-set $G$](../uncountable-gamma-set/index.md)
and give it the [cocountable refinement](../../operators/cocountable-refinement.md).
The basic open sets are $U\setminus C$ with $U$ open in $G$ and
$C$ countable.

## Description

The space retains the
[$\gamma$ property](../../theorems/cocountable-refinement-gamma.md)
and the [regular $G_\delta$-diagonal](../../theorems/cocountable-refinement-regular-gdelta-diagonal.md)
of the [metrizable subspace](../uncountable-gamma-set/metrizable.md).
It lacks countable tightness. Indeed,
[all countable subsets are closed](../../theorems/cocountable-refinement-countable-sets-closed.md),
so countable tightness would force
[discreteness](../../theorems/t1-countable-sets-closed-countable-tightness-implies-discrete.md).
But the space is [uncountable](../uncountable-gamma-set/cardinality-c.md)
and [Lindelöf](../../theorems/cocountable-refinement-lindelof.md).
