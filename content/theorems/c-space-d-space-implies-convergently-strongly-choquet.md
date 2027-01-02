---
name: 'Every $C$-space that is a $d$-space is convergently strongly Choquet'
kind: implication
hypotheses: [c-space, d-space]
conclusion: convergently-strongly-choquet
status: lean
lean: TopologyByExample.ConvergentlyStronglyChoquetSpace.of_dSpace
---
## Statement

Every [$C$-space](../properties/c-space.md) that is a
[$d$-space](../properties/d-space.md) is
[convergently strongly Choquet](../properties/convergently-strongly-choquet.md).

## Proof

The range of a sequence in the [chain criterion](convergent-choquet-chains.md)
is directed, since the later of two terms bounds them both. The $d$-space
condition supplies a least upper bound in the closure of that range.
$\blacksquare$
