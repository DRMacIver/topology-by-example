---
name: Transversal fans with countable common incidence capturing all uncountable partial transversals
family: transversal-fans
hypothesis: [continuum-alphabet, full, thin, captures-uncountable, includes-countable]
order: 3
witness:
  K: ℝ
  M: TopologyByExample.TransversalFans.Data.countableFan ℝ
witness_proofs:
  continuum-alphabet: 'Cardinal.mk_real'
  full: '⟨inferInstance, TopologyByExample.TransversalFans.Data.countableFan_full ℝ⟩'
  thin: 'TopologyByExample.TransversalFans.Data.countableFan_thin ℝ'
  captures-uncountable: '⟨inferInstance, TopologyByExample.TransversalFans.Data.countableFan_captures ℝ⟩'
  includes-countable: '⟨inferInstance, TopologyByExample.TransversalFans.Data.countableFan_includes ℝ⟩'
example: 'maximal families with pairwise countable intersections on the tree of finite sequences of reals'
example_name: 'the fan of maximal families with countable intersections'
construction: base
lean:
  module: TopologyByExample.Spaces.TransversalFanExamples
forms:
  subject: a transversal fan with countable common incidence capturing all uncountable partial transversals
---
## Definition

Use a [full transversal fan](../../families/transversal-fans/index.md)
on an alphabet of size $\mathfrak c$. Require at most countably
many common tips for distinct nodes. Include all countable
partial transversals and require every uncountable one to be
captured in an uncountable set.

For example, take [maximal families](../../theorems/transversal-fan-zfc.md)
for countable intersections at each level. These contain
[all countable partial transversals](../../theorems/transversal-fan-all.md).

## Description

The fan is
[strongly monotonically monolithic](../../families/transversal-fans/results/monolithic.md)
but [not meta-Lindelöf](../../families/transversal-fans/values/not-meta-lindelof.md).
It has no [point-countable basis](../../families/transversal-fans/results/point-countable.md)
since [uncountable capture](../../families/transversal-fans/results/uncountable-capture.md)
prevents countable cutoffs. It has
[more than $\aleph_1$ isolated points](../../families/transversal-fans/results/isolated.md),
and [no weakly uniform basis](../../families/transversal-fans/results/no-weak.md).
