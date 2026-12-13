---
name: Every uniquely homogeneous space with the homeomorphism fixed-point property is finite
kind: implication
hypotheses: [uniquely-homogeneous, homeomorphism-fixed-point-property]
conclusion: finite
status: lean
lean: TopologyByExample.SampleTrivialResolutions.finite_of_uniquelyHomogeneous_homeomorphismFixedPointProperty
---
## Statement

Every [uniquely homogeneous](../properties/uniquely-homogeneous.md) space with the [homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md) is [finite](../properties/finite.md) (in fact, has at most one point).

## Proof

For any $x, y \in X$, choose an autohomeomorphism $h$ with $h(x) = y$. By the homeomorphism fixed-point property, $h(z) = z$ for some $z \in X$. By unique homogeneity at $z$, $h = \mathrm{id}_X$, so $x = y$. $\blacksquare$
