---
name: Biconnected hyperconnected CDH spaces are irresolvable
kind: implication
hypotheses: [biconnected, countable-dense-homogeneous, hyperconnected]
conclusion: ~resolvable
conditions: [nontrivial]
status: lean
lean: TopologyByExample.ThinCDH.not_resolvable
---
## Statement

A [biconnected](../properties/biconnected.md)
[hyperconnected](../properties/hyperconnected.md)
[countable dense homogeneous](../properties/countable-dense-homogeneous.md)
space with at least two points is not
[resolvable](../properties/resolvable.md).

## Proof

There is no dense singleton, since a homeomorphism would then have
to map it to the dense set obtained by adding a second point.
Every dense subset is connected, because any two open sets which
meet it have nonempty open intersection and hence meet in the
subset. Two disjoint dense subsets would therefore contradict
[the obstruction to disjoint nondegenerate connected sets](disjoint-connected-subsets-of-biconnected.md). $\blacksquare$
