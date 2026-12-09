---
name: Subsingleton spaces with the homeomorphism fixed-point property are contractible
kind: implication
hypotheses:
- subsingleton
- homeomorphism-fixed-point-property
conclusion: contractible
status: lean
lean: TopologyByExample.CWComplexes.subsingleton_hfpp_contractible
---
## Statement

Every space with [at most one point](../properties/subsingleton.md) and the [homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md) is [contractible](../properties/contractible.md).

## Proof

The identity homeomorphism has a fixed point, so the space is nonempty; a nonempty space with at most one point is contractible. $\blacksquare$
