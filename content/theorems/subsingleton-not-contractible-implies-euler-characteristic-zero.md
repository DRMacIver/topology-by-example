---
name: Non-contractible subsingleton spaces have Euler characteristic zero
kind: implication
hypotheses:
- subsingleton
- ~contractible
conclusion: euler-characteristic-zero
status: lean
lean: TopologyByExample.CWComplexes.subsingleton_not_contractible_eulerCharacteristicZero
---
## Statement

Every non-[contractible](../properties/contractible.md) space with [at most one point](../properties/subsingleton.md) has [Euler characteristic zero](../properties/euler-characteristic-zero.md).

## Proof

A non-contractible space with at most one point must be empty, so all its rational singular homology groups vanish and its Euler characteristic is $0$. $\blacksquare$
