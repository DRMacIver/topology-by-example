---
name: Homogeneous non-totally-disconnected subspaces of the real line are countable dense homogeneous
kind: implication
hypotheses:
- embeddable-in-real-line
- homogeneous
- ~totally-disconnected
conclusion: countable-dense-homogeneous
status: lean
lean: TopologyByExample.PolishSpaces.embeddableInRealLine_homogeneous_not_totallyDisconnected_countableDenseHomogeneous
---
## Statement

Every [homogeneous](../properties/homogeneous.md) space that is [embeddable in the real line](../properties/embeddable-in-real-line.md) and not [totally disconnected](../properties/totally-disconnected.md) is [countable dense homogeneous](../properties/countable-dense-homogeneous.md).

## Proof

The space is homeomorphic to a discrete union of copies of $\mathbb{R}$. Any two countable dense subsets intersect each copy of $\mathbb{R}$ in a countable dense subset, and a back-and-forth order isomorphism on each component extends to an autohomeomorphism mapping one set onto the other. $\blacksquare$
