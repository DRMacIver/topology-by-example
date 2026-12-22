---
name: Discrete spaces of at most two points are uniquely homogeneous
kind: implication
hypotheses: [discrete, ~at-least-three-points]
conclusion: uniquely-homogeneous
status: lean
lean: TopologyByExample.SmallPropertySets.uniquelyHomogeneous_of_discrete_lt_three
---
## Statement

Every [discrete](../properties/discrete.md) space with fewer than [three points](../properties/at-least-three-points.md) is [uniquely homogeneous](../properties/uniquely-homogeneous.md).

## Proof

In a discrete space every bijection is a homeomorphism. When the space has at most two points, prescribing the image of a single point $x$ determines a bijection uniquely: if the space has one point only the identity exists, and if it has two points the image of the second point is forced to be the remaining element. $\blacksquare$
