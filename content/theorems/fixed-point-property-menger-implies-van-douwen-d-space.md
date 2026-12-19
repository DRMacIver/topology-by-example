---
name: Menger spaces with the fixed-point property are D-spaces
kind: implication
hypotheses: [fixed-point-property, menger]
conclusion: van-douwen-d-space
status: lean
lean: TopologyByExample.FixedPointProperty.vanDouwen_of_menger
---
## Statement

Every [Menger](../properties/menger.md) space with the
[fixed-point property](../properties/fixed-point-property.md)
is a [D-space](../properties/van-douwen-d-space.md) in the sense of van Douwen.

## Proof

By the [fixed-point property](fixed-point-property-closed-specialization.md),
every $x\in X$ specialises to a closed point.
The [closed specialisation criterion](menger-closed-specializations.md)
for Menger spaces applies. Indeed, an open family covering the closed
points covers the whole space. One can therefore find a closed discrete
kernel for the restricted neighbourhood assignment on the closed points
and use the same kernel in $X$. $\blacksquare$
