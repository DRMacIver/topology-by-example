---
name: The countable chain condition for extremally disconnected spaces of Euler characteristic zero
kind: implication
hypotheses: [extremally-disconnected, euler-characteristic-zero]
conclusion: countable-chain-condition
status: lean
lean: TopologyByExample.DegreeZeroHomology.ccc_of_euler
---
## Statement

Every [extremally disconnected](../properties/extremally-disconnected.md)
space with [Euler characteristic zero](../properties/euler-characteristic-zero.md)
satisfies the [countable chain condition](../properties/countable-chain-condition.md).

## Proof

The zeroth rational Betti number is finite. The
[bound on disjoint open families](degree-zero-disjoint-open-families.md)
with $R=\mathbb Q$ makes every such family of nonempty sets finite.
$\blacksquare$
