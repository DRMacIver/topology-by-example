---
name: 'Subsets of size at most three from a set of size $\aleph_1$'
aliases: ['At most three countable ordinals']
family: bounded-finite-subsets
hypothesis: [several, pairs, zero, first, three, triplecap]
hypothesis_phrase: '$|D|=\aleph_1$, $k=0$ and $n=3$'
witness:
  D: 'TopologyByExample.OmegaOne'
  k: '0'
  n: '3'
witness_proofs:
  triplecap: 'by decide'
  three: 'by decide'
  several: 'by decide'
  pairs: 'by decide'
  zero: 'by decide'
  first: 'TopologyByExample.OrdinalCardinalities.omegaOne'
example: 'the space of at most three countable ordinals'
example_name: 'At most three countable ordinals'
order: 3
construction: base
lean:
  module: TopologyByExample.Spaces.FiniteLevelsContinuum
forms:
  subject: 'the space of subsets of size at most three from a set of size $\aleph_1$'
---
## Definition

Take the [space of bounded finite subsets](../../families/bounded-finite-subsets/index.md)
$B_{0,3}(D)$ where $|D|=\aleph_1$. For example, take $D$ to be
the set of countable ordinals. A binary coordinate for each element of $D$
records membership in the finite subset.

## Description

This [Eberlein compactum](../../families/bounded-finite-subsets/values/eberlein-compact.md)
has [height four](../../families/bounded-finite-subsets/results/height.md).
Every homeomorphism fixes the empty set. Its complement is the
[space of one to three countable ordinals](../finite-levels-triples/index.md).
