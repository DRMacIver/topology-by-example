---
name: A subparacompact space with a generic point is ultraconnected
kind: implication
hypotheses: [has-generic-point, subparacompact]
conclusion: ultraconnected
status: lean
lean: TopologyByExample.ultraconnected_of_generic_subpara
---
## Statement

Every [subparacompact space](../properties/subparacompact.md) with
a [generic point](../properties/has-generic-point.md) is
[ultraconnected](../properties/ultraconnected.md).

## Proof

The generic point belongs to every nonempty open set. If there were
two disjoint nonempty closed sets, their complements would give an
open cover by two proper subsets. Each open cover refining it would
have at least two nonempty members, both containing the generic point.
This contradicts subparacompactness. $\blacksquare$
