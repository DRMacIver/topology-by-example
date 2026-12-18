---
name: Artinian spaces have compact-open topological homeomorphism groups
kind: implication
hypotheses: [artinian]
conclusion: compact-open-homeo-group
status: lean
lean: TopologyByExample.ArtinianSpace.compactOpen
---
## Statement

[Artinian spaces](../properties/artinian.md) have
[compact-open topological homeomorphism groups](../properties/compact-open-homeo-group.md).

## Proof

These spaces are [Alexandrov](artinian-implies-alexandrov.md).
Write $V$ for the least open neighbourhood of $x$.
If $h(x)\in V$ then $h(V)\subseteq V$. Strict inclusion would
give an infinite strictly decreasing sequence of open sets
$V,h(V),h^2(V),\ldots$, so $V=h(V)$ and $x\in h(V)$.
This verifies the [criterion for Alexandrov spaces](alexandrov-comparable-orbits.md). $\blacksquare$
