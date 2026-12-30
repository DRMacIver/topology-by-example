---
name: Uncountable dyadic compacta contain Cantor sets
kind: implication
hypotheses: [dyadic, ~countable]
conclusion: contains-cantor-set
status: lean
lean: TopologyByExample.ContainsCantorSet.of_dyadic
---
## Statement

Every [uncountable](../properties/countable.md)
[dyadic](../properties/dyadic.md) compactum
[contains a Cantor set](../properties/contains-cantor-set.md).

## Proof

For a metrizable dyadic compactum this follows from the
[compact metrizable case](uncountable-compact-metrizable-cantor.md).
Every nonmetrizable dyadic compactum contains a copy of
$\{0,1\}^{\omega_1}$, as in the
[proof of the countable tightness criterion](dyadic-countable-tightness-implies-metrizable.md).
This cube [contains a Cantor set](infinite-cantor-cube-contains-cantor-set.md).
$\blacksquare$
