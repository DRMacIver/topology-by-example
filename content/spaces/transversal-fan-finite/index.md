---
name: Transversal fans on a countably infinite alphabet with finite common incidence
family: transversal-fans
hypothesis: [countable-alphabet, full, countable-rows, sharp, captures-infinite, short]
order: 2
witness:
  K: ℕ
  M: TopologyByExample.TransversalFans.Data.finiteFan ℕ
witness_proofs:
  countable-alphabet: 'Cardinal.mk_nat'
  full: '⟨inferInstance, TopologyByExample.TransversalFans.Data.finiteFan_full ℕ⟩'
  countable-rows: 'TopologyByExample.TransversalFans.Data.countableRows_of_countable _'
  sharp: 'TopologyByExample.TransversalFans.Data.finiteFan_sharp ℕ'
  captures-infinite: '⟨inferInstance, TopologyByExample.TransversalFans.Data.finiteFan_captures ℕ⟩'
  short: 'TopologyByExample.TransversalFans.Data.natural_short'
example: 'maximal families with pairwise finite intersections on the tree of finite sequences of natural numbers'
example_name: 'the fan of maximal families with finite intersections'
construction: base
lean:
  module: TopologyByExample.Spaces.TransversalFanExamples
forms:
  subject: a transversal fan on a countably infinite alphabet with finite common incidence
---
## Definition

Take a [full transversal fan](../../families/transversal-fans/index.md)
on a countably infinite alphabet. Require distinct nodes to have
only finitely many common tips, and require each infinite partial
transversal to be captured in an infinite set. Every node has
countable incidence since its splitting coordinate distinguishes
the branches there.

For example, take a
[maximal family](../../theorems/transversal-fan-maximal.md)
at each level with finite sets as the small sets. This gives
[fullness](../../theorems/transversal-fan-full.md),
[finite intersections](../../theorems/transversal-fan-overlap.md)
and [capture](../../theorems/transversal-fan-capture.md).

## Description

The standard basis is
[weakly uniform](../../families/transversal-fans/results/uniform.md).
The zero cutoff gives a
[point-countable basis](../../families/transversal-fans/results/point-countable.md).
The fan is
[meta-Lindelöf](../../families/transversal-fans/values/meta-lindelof.md)
but [not metacompact](../../families/transversal-fans/values/not-metacompact.md).
