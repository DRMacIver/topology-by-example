---
name: A Cantor copy is an uncountable compact subset
kind: implication
hypotheses: [contains-cantor-set]
conclusion: ~compact-sets-countable
status: lean
lean: TopologyByExample.ContainsCantorSet.not_compactSetsCountable
---
## Statement

Every space containing a [Cantor set](../properties/contains-cantor-set.md) has
[an uncountable compact subset](../properties/compact-sets-countable.md).

## Proof

The copy is compact by the product theorem and has cardinality
$2^{\aleph_0}$. $\blacksquare$
