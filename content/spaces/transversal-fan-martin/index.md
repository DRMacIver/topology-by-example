---
name: Transversal fans on $\aleph_1$ symbols with finite common incidence and uncountable capture
family: transversal-fans
hypothesis: [first-alphabet, full, sharp, captures-uncountable, short]
requires: [martins-axiom-aleph-one, continuum-aleph-two]
order: 5
witness:
  K: TopologyByExample.TransversalFans.Thinning.First
  M: TopologyByExample.TransversalFans.Data.thinned required_pos_martins_2d_axiom_2d_aleph_2d_one required_pos_continuum_2d_aleph_2d_two
witness_proofs:
  first-alphabet: 'TopologyByExample.TransversalFans.Thinning.first_size'
  full: 'TopologyByExample.TransversalFans.Data.thinned_full required_pos_martins_2d_axiom_2d_aleph_2d_one required_pos_continuum_2d_aleph_2d_two'
  sharp: 'TopologyByExample.TransversalFans.Data.thinned_sharp required_pos_martins_2d_axiom_2d_aleph_2d_one required_pos_continuum_2d_aleph_2d_two'
  captures-uncountable: 'TopologyByExample.TransversalFans.Data.thinned_captures required_pos_martins_2d_axiom_2d_aleph_2d_one required_pos_continuum_2d_aleph_2d_two'
  short: 'TopologyByExample.TransversalFans.Data.thinned_short required_pos_martins_2d_axiom_2d_aleph_2d_one required_pos_continuum_2d_aleph_2d_two'
example: 'thinning all partial transversals by recursion over the second uncountable ordinal'
example_name: 'the thinned transversal fan'
construction: base
lean:
  module: TopologyByExample.Spaces.TransversalFanExamples
forms:
  subject: a transversal fan on $\aleph_1$ symbols with finite common incidence and uncountable capture
references:
  - source: balogh-et-al-2000-weakly-uniform
    locator: 'Section 4, p. 14'
    note: 'Reports an earlier example of Davis, Reed and Wage under Martin’s axiom with $\aleph_2<\mathfrak c$. The construction here is different.'
---
## Definition

Take a [full transversal fan](../../families/transversal-fans/index.md)
on $\aleph_1$ symbols in which distinct nodes have only finitely
many common tips and every uncountable partial transversal is
captured in an uncountable set.
Under [Martin’s axiom at $\aleph_1$](../../axioms/martins-axiom-aleph-one.md)
and [$\mathfrak c=\aleph_2$](../../axioms/continuum-aleph-two.md)
such a fan is obtained by
[successive thinning](../../theorems/transversal-fan-martin-thinning.md).

## Description

The standard basis is
[weakly uniform](../../families/transversal-fans/results/uniform.md).
Yet [uncountable capture](../../families/transversal-fans/results/uncountable-capture.md)
rules out a
[point-countable basis](../../families/transversal-fans/results/point-countable.md)
and [meta-Lindelöfness](../../families/transversal-fans/values/not-meta-lindelof.md).
The fan has [more than $\aleph_1$ isolated points](../../families/transversal-fans/results/isolated.md)
and [cardinality $\mathfrak c$](../../families/transversal-fans/values/cardinality-c.md).
Under the stated assumptions it thus has exactly $\aleph_2$
isolated points.
