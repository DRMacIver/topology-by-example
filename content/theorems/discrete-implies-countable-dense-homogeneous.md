---
name: Discrete spaces are countable dense homogeneous
kind: implication
hypotheses:
- discrete
conclusion: countable-dense-homogeneous
status: lean
lean: TopologyByExample.PolishSpaces.countableDenseHomogeneous_of_discrete
---
## Statement

Every [discrete](../properties/discrete.md) space is [countable dense homogeneous](../properties/countable-dense-homogeneous.md).

## Proof

In a discrete space the whole space is the only dense subset, so the identity map witnesses countable dense homogeneity. $\blacksquare$
