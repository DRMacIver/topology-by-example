---
name: The Pytkeev property in pseudoradial spaces of countable tightness
kind: implication
hypotheses: [pseudoradial, countable-tightness, t1]
conclusion: pytkeev
status: lean
lean: TopologyByExample.PytkeevSpace.of_pseudoradial
---
## Statement

Every [pseudoradial](../properties/pseudoradial.md)
[$T_1$](../properties/t1.md) space of
[countable tightness](../properties/countable-tightness.md) has the
[Pytkeev property](../properties/pytkeev.md).

## Proof

In a pseudoradial space each open neighbourhood of a cluster point of a
sequence contains [a limit of a subsequence](pseudoradial-cluster-subsequence.md).
The [subsequence criterion](pytkeev-subsequence-criterion.md) now
applies. $\blacksquare$
