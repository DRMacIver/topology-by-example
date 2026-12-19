---
name: C-spaces with the fixed-point property are D-spaces
kind: implication
hypotheses: [fixed-point-property, c-space]
conclusion: van-douwen-d-space
status: lean
lean: TopologyByExample.FixedPointProperty.vanDouwen_of_cSpace
---
## Statement

Every [$C$-space](../properties/c-space.md) with the
[fixed-point property](../properties/fixed-point-property.md) is a
[D-space](../properties/van-douwen-d-space.md) in the sense of van Douwen.

## Proof

Let $Z$ be the set of closed points. For each $x\in Z$ there is a $y$
with $x\in\operatorname{int}(\uparrow y)$, where $\uparrow y$ denotes
the saturation of $\{y\}$. Thus $y\in\overline{\{x\}}$, so $y=x$.
This neighbourhood of $x$ contains no other closed point. Hence $Z$
is discrete.

Every point [specialises to a closed point](fixed-point-property-closed-specialization.md).
The [kernel argument for closed points](menger-closed-specializations.md)
therefore shows that $Z$ itself is closed discrete in the whole space
and that its assigned neighbourhoods cover the space. $\blacksquare$
