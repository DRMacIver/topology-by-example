---
name: Locally finite spaces have compact-open topological homeomorphism groups
kind: implication
hypotheses: [locally-finite]
conclusion: compact-open-homeo-group
status: lean
lean: TopologyByExample.LocallyFiniteSpace.compactOpen
---
## Statement

[Locally finite spaces](../properties/locally-finite.md) have
[compact-open topological homeomorphism groups](../properties/compact-open-homeo-group.md).

## Proof

These spaces are [Alexandrov](locally-finite-implies-alexandrov.md).
The least open neighbourhood $V$ of $x$ is finite. If $h(x)\in V$
then $h(V)\subseteq V$. Injectivity gives equality, so $x\in h(V)$.
This verifies the [criterion for Alexandrov spaces](alexandrov-comparable-orbits.md). $\blacksquare$
