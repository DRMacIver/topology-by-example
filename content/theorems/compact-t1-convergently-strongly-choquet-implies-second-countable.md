---
name: Every compact convergently strongly Choquet T₁ space is second countable
kind: implication
hypotheses: [compact, t1, convergently-strongly-choquet]
conclusion: second-countable
status: lean
lean: TopologyByExample.ConvergentlyStronglyChoquetSpace.secondCountable_of_compact
---
## Statement

Every compact [convergently strongly Choquet](../properties/convergently-strongly-choquet.md)
[$T_1$ space](../properties/t1.md) is [second countable](../properties/second-countable.md).

## Proof

Apply the [compact subset theorem](convergent-choquet-bases-on-compact-sets.md)
to the whole space. A family providing a neighbourhood base at every
point is a base for the topology. $\blacksquare$
