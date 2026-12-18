---
name: Discrete spaces of at most two points have abelian homeomorphism group
kind: implication
hypotheses: [discrete, ~at-least-three-points]
conclusion: abelian-homeomorphism-group
status: lean
lean: TopologyByExample.SmallPropertySets.abelianHomeomorphismGroup_of_discrete_lt_three
---
## Statement

Every [discrete](../properties/discrete.md) space with fewer than [three points](../properties/at-least-three-points.md) has an [abelian homeomorphism group](../properties/abelian-homeomorphism-group.md).

## Proof

Every bijection of a discrete space is a homeomorphism, so the homeomorphism group is the symmetric group on $0$, $1$, or $2$ elements, each of which is abelian. $\blacksquare$
