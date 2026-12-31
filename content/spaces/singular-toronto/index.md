---
name: Topology of small complements on $\aleph_\omega$
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.SingularToronto.Space
  module: TopologyByExample.Spaces.SingularTorontoProfile
forms:
  subject: the topology of small complements on $\aleph_\omega$
---
## Definition

Take a set $X$ partitioned into sets $D_n$ of cardinalities $\aleph_n$
for $n\in\mathbb N$. The closed sets are $X$ and all subsets of
cardinality less than $\aleph_\omega$. These include the empty set
and are closed under arbitrary intersections and finite unions.
Indeed the union of two sets of size less than $\aleph_\omega$
still has size less than $\aleph_\omega$.

## Description

This space has [cardinality $\aleph_\omega$](results/cardinality.md)
and is [Toronto](toronto.md). Although
[countable subsets are closed](countable-sets-closed.md), it is
[not pseudoradial](pseudoradial.md).
