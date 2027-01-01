---
name: Every σ-compact convergently strongly Choquet T₁ space is second countable
kind: implication
hypotheses: [sigma-compact, t1, convergently-strongly-choquet]
conclusion: second-countable
status: lean
lean: TopologyByExample.ConvergentlyStronglyChoquetSpace.secondCountable_of_sigmaCompact
---
## Statement

Every [σ-compact](../properties/sigma-compact.md)
[convergently strongly Choquet](../properties/convergently-strongly-choquet.md)
[$T_1$ space](../properties/t1.md) is [second countable](../properties/second-countable.md).

## Proof

Take a countable compact cover. For each member choose a
[countable family of open sets giving a neighbourhood base at each of its points](convergent-choquet-bases-on-compact-sets.md).
The union of these families is a countable base for the whole space.
$\blacksquare$
