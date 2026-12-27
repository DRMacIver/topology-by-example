---
name: 'Nonempty subsets of size at most three from a set of size $\aleph_1$'
aliases: ['One to three countable ordinals']
family: bounded-finite-subsets
hypothesis: [several, pairs, positive, first, three, triplecap]
hypothesis_phrase: '$|D|=\aleph_1$, $k=1$ and $n=3$'
witness:
  D: 'TopologyByExample.OmegaOne'
  k: '1'
  n: '3'
witness_proofs:
  triplecap: 'by decide'
  three: 'by decide'
  several: 'by decide'
  pairs: 'by decide'
  positive: 'by decide'
  first: 'TopologyByExample.OrdinalCardinalities.omegaOne'
example: 'the space of one to three countable ordinals'
example_name: 'One to three countable ordinals'
order: 4
construction: base
lean:
  module: TopologyByExample.Spaces.FiniteLevelsContinuum
forms:
  subject: 'the space of nonempty subsets of size at most three from a set of size $\aleph_1$'
---
## Definition

Take the [space of bounded finite subsets](../../families/bounded-finite-subsets/index.md)
$B_{1,3}(D)$ where $|D|=\aleph_1$. For example, take $D$ to be
the set of countable ordinals. A binary coordinate for each element of $D$
records membership in the finite subset.

## Description

The isolated triples, the pairs and the singletons are
[three distinct orbits](../../families/bounded-finite-subsets/results/orbits.md).
A [shift](../../families/bounded-finite-subsets/results/shift.md)
moves all three levels without periodic points.
