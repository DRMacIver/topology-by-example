---
name: 'Every quasi-sober $C$-space is convergently strongly Choquet'
kind: implication
hypotheses: [c-space, quasi-sober]
conclusion: convergently-strongly-choquet
status: lean
lean: TopologyByExample.ConvergentlyStronglyChoquetSpace.of_cSpace
---
## Statement

Every [quasi-sober](../properties/quasi-sober.md)
[$C$-space](../properties/c-space.md) is
[convergently strongly Choquet](../properties/convergently-strongly-choquet.md).

## Proof

Take a sequence $(y_n)$ as in the [chain criterion](convergent-choquet-chains.md).
It is increasing in the [specialisation preorder](../glossary/specialisation-preorder.md).
The closure of its range is irreducible. Indeed, each open set meeting
the closure contains a term and therefore a tail, so two such open sets
meet the range jointly. A generic point of this closure lies in it and
is an upper bound for the sequence, as required. $\blacksquare$
