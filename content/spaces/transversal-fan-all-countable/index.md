---
name: Fans of all countable partial transversals on $\mathfrak c$ symbols
family: transversal-fans
hypothesis: [continuum-alphabet, full, countable-rows, includes-countable, short]
order: 4
witness:
  K: ℝ
  M: TopologyByExample.TransversalFans.Data.allCountable ℝ
witness_proofs:
  continuum-alphabet: 'Cardinal.mk_real'
  full: '⟨inferInstance, TopologyByExample.TransversalFans.Data.allCountable_full ℝ⟩'
  countable-rows: 'fun u ↦ u.mem_level.2'
  includes-countable: '⟨inferInstance, TopologyByExample.TransversalFans.Data.allCountable_includes ℝ⟩'
  short: 'TopologyByExample.TransversalFans.Data.real_short'
example: 'all countable partial transversals on the tree of finite sequences of reals'
example_name: 'the fan of countable real transversals'
construction: base
lean:
  module: TopologyByExample.Spaces.TransversalFanExamples
forms:
  subject: a fan of all countable partial transversals on $\mathfrak c$ symbols
references:
  - source: pearl-2003-topology-proceedings-problems
    locator: 'Rudin’s Lecture Notes, Problem E4, p. 112'
    note: 'The point-countable basis alternative in van Douwen’s question on separable extensions.'
---
## Definition

Take an alphabet of size $\mathfrak c$. At each level of the
[transversal fan](../../families/transversal-fans/index.md)
take exactly the countable partial transversals, including
finite ones. Every pair of distinct tips shares a node, given
by the two corresponding branches at their splitting level.

## Description

This [Moore space](../../families/transversal-fans/values/moore-space.md)
has [cardinality $\mathfrak c$](../../families/transversal-fans/values/cardinality-c.md)
and [weight at most $\mathfrak c$](../../families/transversal-fans/values/weight-at-most-c.md).
The zero cutoff gives a
[point-countable basis](../../families/transversal-fans/results/point-countable.md).
It has [no weakly uniform basis](../../families/transversal-fans/results/no-weak.md)
and is [not metacompact](../../families/transversal-fans/values/not-metacompact.md).

[Single nodes test countable patterns](../../families/transversal-fans/results/embedding.md)
after arbitrary shrinking at the tips. Thus if all $\lambda$-sets
in Cantor space have size at most $\aleph_1$ and
$\mathfrak d>\aleph_1$, this fan
[cannot embed](../../theorems/transversal-fan-no-extension.md)
in a separable regular first countable space. In particular
it cannot embed in a separable [Moore space](../../properties/moore-space.md).
