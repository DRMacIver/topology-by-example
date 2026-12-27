---
name: 'Completely normal nonhitting $\gamma\mathbb N$-spaces realised by least towers'
family: gamma-towers
hypothesis: [realisable, missing, separated]
requires: [martins-axiom-aleph-one, nsv-tower]
hypothesis_phrase: 'the chain is realisable, misses an infinite set and separates all interval families with disjoint unions'
order: 6
witness:
  C: 'TopologyByExample.GammaTowers.nsv required_pos_nsv_2d_tower'
witness_proofs:
  realisable: 'TopologyByExample.GammaTowers.nsv_realisable required_pos_martins_2d_axiom_2d_aleph_2d_one required_pos_nsv_2d_tower'
  missing: 'TopologyByExample.GammaTowers.nsv_missing required_pos_martins_2d_axiom_2d_aleph_2d_one required_pos_nsv_2d_tower'
  separated: 'TopologyByExample.GammaTowers.nsv_separator required_pos_martins_2d_axiom_2d_aleph_2d_one required_pos_nsv_2d_tower'
example: 'the chain used in the Nyikos–Soukup–Veličković compactification'
construction: base
lean:
  module: TopologyByExample.Spaces.GammaTowerWitnesses
forms:
  subject: 'a completely normal nonhitting $\gamma\mathbb N$-space realised by a least tower'
---
## Definition

Use a [$\gamma\mathbb N$-space](../../families/gamma-towers/index.md)
whose chain is realisable and fails to be hitting.
Require each pair of families of basic intervals with disjoint
unions to have a separator.

Under [Martin’s axiom at $\aleph_1$](../../axioms/martins-axiom-aleph-one.md)
and the [NSV tower principle](../../axioms/nsv-tower.md), the
[chain of the NSV compactification](../../theorems/gamma-tower-nsv-choices.md)
gives an example.

## Description

The space is [completely normal](../../families/gamma-towers/results/separation.md)
and [not pseudocompact](../../families/gamma-towers/results/pseudocompactness.md).
The [realisation criterion](../../families/gamma-towers/results/realisable.md)
forces $\mathfrak t>\aleph_1$, so a
[different choice of least tower](../../theorems/gamma-tower-sparse-realisation.md)
can give a nonnormal successor subspace.
