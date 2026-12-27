---
name: 'Subsets of size at most two from a set of size $\mathfrak c$'
aliases: ['Subsets of the real line of size at most two']
family: bounded-finite-subsets
hypothesis: [several, pairs, zero, continuum, three, wide, twocap]
hypothesis_phrase: '$|D|=\mathfrak c$, $k=0$ and $n=2$'
witness:
  D: 'ℝ'
  k: '0'
  n: '2'
witness_proofs:
  twocap: 'by decide'
  three: 'by decide'
  wide: 'Cardinal.mk_real.ge'
  several: 'by decide'
  pairs: 'by decide'
  zero: 'by decide'
  continuum: 'Cardinal.mk_real'
example: 'the space of subsets of the real line of size at most two'
example_name: 'Subsets of the real line of size at most two'
order: 1
construction: base
lean:
  module: TopologyByExample.Spaces.FiniteLevelsContinuum
forms:
  subject: 'the space of subsets of size at most two from a set of size $\mathfrak c$'
---
## Definition

Take the [space of bounded finite subsets](../../families/bounded-finite-subsets/index.md)
$B_{0,2}(D)$ where $|D|=\mathfrak c$. For example, take $D$ to be
the set of reals. A binary coordinate for each element of $D$
records membership in the finite subset.

## Description

The doubletons are isolated. Removing them gives the empty set
and all the singletons. One further [derivative](../../families/bounded-finite-subsets/results/height.md)
leaves the empty set alone. Deleting just this last point from the
original space gives the [nonpseudonormal subspace](../finite-levels-pairs/index.md)
of singletons and pairs.
