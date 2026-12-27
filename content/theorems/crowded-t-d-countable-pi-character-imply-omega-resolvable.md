---
name: "Crowded $T_D$ spaces of countable π-character are ω-resolvable"
kind: implication
hypotheses: [t-d, countable-pi-character, ~has-isolated-point]
conclusion: omega-resolvable
status: lean
lean: TopologyByExample.OmegaResolvableSpace.of_countablePiCharacter
---
## Statement

A [$T_D$](../properties/t-d.md) space of
[countable π-character](../properties/countable-pi-character.md)
without [isolated points](../properties/has-isolated-point.md)
is [ω-resolvable](../properties/omega-resolvable.md).

## Proof

Every [dense subspace remains crowded](t-d-dense-crowded.md).
It also has countable π-character, since the trace of a local
π-base at any of its points is a local π-base there. Thus it
[has two disjoint dense subsets](countable-pi-character-crowded-implies-resolvable.md).
Start with the whole space, set aside one of these subsets and
repeat inside the other. This gives a sequence of pairwise disjoint
dense subsets of the original space. $\blacksquare$
