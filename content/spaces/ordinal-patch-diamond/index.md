---
name: 'Compact ordinal patches with countable extent and a $G_\delta$-diagonal'
family: ordinal-patches
hypothesis: [labelled, catches]
requires: [diamond]
hypothesis_phrase: 'there are independent neighbourhoods for a table of labels and each uncountable set meets some patch infinitely often'
order: 4
witness:
  P: TopologyByExample.OrdinalPatches.chosen required_pos_diamond
witness_proofs:
  labelled: 'TopologyByExample.OrdinalPatches.chosen_labelled required_pos_diamond'
  catches: '(TopologyByExample.OrdinalPatches.chosen required_pos_diamond).catches_of_ladders (TopologyByExample.OrdinalPatches.chosen_ladders required_pos_diamond)'
example: 'the compact patches obtained by joining blocks along ladders guessed by diamond'
example_name: 'the diamond ladder patches'
construction: base
lean:
  module: TopologyByExample.Spaces.OrdinalPatchCriteria
forms:
  subject: a compact ordinal patch space with countable extent and a $G_\delta$-diagonal
---
## Definition

Take [compact ordinal patches](../../families/ordinal-patches/index.md)
with a table of labels giving independent neighbourhoods,
and require that every uncountable subset meets some patch
infinitely often. Under [diamond](../../axioms/diamond.md),
[matching earlier labels](../../theorems/ordinal-patch-diamond-construction.md)
along ladders gives such a system.

## Description

These spaces have a [$G_\delta$-diagonal](../../families/ordinal-patches/results/diagonal.md)
and [countable extent](../../families/ordinal-patches/results/extent.md).
They cannot come from [one closed carrier](../../families/ordinal-patches/results/no-carrier.md).
A countably compact space with a $G_\delta$-diagonal
[is compact](../../theorems/countably-compact-gdelta-diagonal-implies-compact.md),
while these spaces are [not compact](../../families/ordinal-patches/values/not-compact.md).
Hence their topology is strictly finer than the order topology, and they are
[not pseudocompact](../../families/ordinal-patches/results/pseudocompactness.md).
