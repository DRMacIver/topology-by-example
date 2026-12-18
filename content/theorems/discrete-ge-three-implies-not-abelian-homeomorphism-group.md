---
name: Discrete spaces of at least three points do not have abelian homeomorphism group
kind: implication
hypotheses: [discrete, at-least-three-points]
conclusion: ~abelian-homeomorphism-group
status: lean
lean: TopologyByExample.SmallPropertySets.not_abelianHomeomorphismGroup_of_discrete_ge_three
---
## Statement

No [discrete](../properties/discrete.md) space with [at least three points](../properties/at-least-three-points.md) has an [abelian homeomorphism group](../properties/abelian-homeomorphism-group.md).

## Proof

Choose three distinct points $a, b, c$. Because the space is discrete, the transpositions $(a\;b)$ and $(b\;c)$ are autohomeomorphisms, and $(a\;b) \circ (b\;c)$ sends $c$ to $a$ whereas $(b\;c) \circ (a\;b)$ sends $c$ to $b$. $\blacksquare$
