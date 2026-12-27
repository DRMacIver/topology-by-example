---
name: 'Singletons and pairs from a set of size $\mathfrak c$'
aliases: ['Singletons and pairs of reals']
family: bounded-finite-subsets
hypothesis: [several, pairs, positive, continuum, onepair, wide]
hypothesis_phrase: '$|D|=\mathfrak c$, $k=1$ and $n=2$'
witness:
  D: 'ℝ'
  k: '1'
  n: '2'
witness_proofs:
  onepair: 'by decide'
  wide: 'Cardinal.mk_real.ge'
  several: 'by decide'
  pairs: 'by decide'
  positive: 'by decide'
  continuum: 'Cardinal.mk_real'
example: 'the space of singletons and pairs of reals'
example_name: 'Singletons and pairs of reals'
order: 2
construction: base
lean:
  module: TopologyByExample.Spaces.FiniteLevelsContinuum
forms:
  subject: 'the space of singletons and pairs from a set of size $\mathfrak c$'
---
## Definition

Take the [space of bounded finite subsets](../../families/bounded-finite-subsets/index.md)
$B_{1,2}(D)$ where $|D|=\mathfrak c$. For example, take $D$ to be
the set of reals. A binary coordinate for each element of $D$
records membership in the finite subset.

## Description

The pairs are isolated. Every neighbourhood of a singleton
contains all but finitely many pairs containing its element.
This yields a [failure of pseudonormality](../../families/bounded-finite-subsets/values/pseudonormal.md).
Adjoining the empty set gives the [compact space of subsets of size at most two](../finite-levels-compact-pairs/index.md).
