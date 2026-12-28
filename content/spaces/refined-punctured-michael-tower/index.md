---
name: Cocountable refinement of the sum of punctured Michael towers
requires: [ch]
construction:
  operator: cocountable-refinement
  args: [punctured-michael-tower]
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.MichaelTower.example_uncountable
    lean_proof: 'letI := TopologyByExample.MichaelTower.example_uncountable required_pos_ch; ⟨TopologyByExample.CocountableRefinement.ofOrig (Classical.arbitrary _)⟩'
  - condition: nontrivial
    status: lean
    lean: TopologyByExample.MichaelTower.example_uncountable
    lean_proof: 'letI := TopologyByExample.MichaelTower.example_uncountable required_pos_ch; TopologyByExample.CocountableRefinement.toOrig_surjective.nontrivial'
lean:
  type: TopologyByExample.CocountableRefinement (TopologyByExample.MichaelTower.Example required_pos_ch)
  module: TopologyByExample.Spaces.PuncturedTower
forms:
  subject: the cocountable refinement of the sum of punctured Michael towers
---
## Definition

Under the [continuum hypothesis](../../axioms/ch.md), give the
[sum of punctured copies of a Michael tower](../punctured-michael-tower/index.md)
its [cocountable refinement](../../operators/cocountable-refinement.md).
From each open set we may delete any countable set to obtain a basic open set.

## Description

The [countable power of the sum](../punctured-michael-tower/powerfully-lindelof.md)
fails to be Lindelöf, so the
[same holds after refinement](../../theorems/cocountable-refinement-powerfully-lindelof.md).
The [γ property of the sum](../punctured-michael-tower/gamma-space.md)
[survives the refinement](../../theorems/cocountable-refinement-gamma.md).
This gives the
[$\omega$-Rothberger property](../../theorems/gamma-space-implies-omega-rothberger.md).
Since [all countable sets are closed](../../theorems/cocountable-refinement-countable-sets-closed.md),
[compact sets are finite](../../theorems/countable-sets-closed-implies-anticompact.md).
Thus the space is
[$k$-Rothberger](../../theorems/anticompact-omega-rothberger-implies-k-rothberger.md).
