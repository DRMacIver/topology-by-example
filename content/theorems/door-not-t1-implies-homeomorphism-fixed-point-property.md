---
name: 'Door spaces that are not T₁ have the homeomorphism fixed-point property'
kind: implication
hypotheses: [door, ~t1]
conclusion: homeomorphism-fixed-point-property
status: lean
lean: TopologyByExample.DoorSpace.homeomorphismFixedPointProperty
---
## Statement

Every [door space](../properties/door.md) that is not [T₁](../properties/t1.md) has the [homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md).

## Proof

Let $X$ be a door space that is not T₁. There are points $a \neq b$ with $b \in \overline{\{a\}}$. Let $f$ be a
homeomorphism of $X$. Then $f(a) \neq f(b)$ and $f(b) \in \overline{\{f(a)\}}$. By the
[theorem on specialisations](door-specialisations.md), $f(a) = a$ or $f(b) = b$. $\blacksquare$
