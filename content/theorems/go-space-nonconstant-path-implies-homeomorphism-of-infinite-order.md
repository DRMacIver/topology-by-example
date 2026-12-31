---
name: 'A homeomorphism of infinite order from a path in a generalized ordered space'
kind: implication
hypotheses: [go-space, ~totally-path-disconnected]
conclusion: ~torsion-homeomorphism-group
status: lean
lean: TopologyByExample.GeneralizedOrderedSpace.not_torsionHomeomorphismGroup
---
## Statement

If a [generalized ordered space](../properties/go-space.md) contains
[a path between distinct points](../properties/totally-path-disconnected.md),
it has a [homeomorphism of infinite order](../properties/torsion-homeomorphism-group.md).

## Proof

On the [open copy of the real line](go-space-nonconstant-path-implies-uncountable-homeomorphism-group.md)
choose the increasing homeomorphism $f$ that moves $0$ to $1/2$,
interpolates linearly on each half of $[-1,1]$ and fixes the rest of the line.
Extend it by the identity. Since $f$ is strictly increasing on the
line, $0<f(0)<f^2(0)<\cdots$. No positive power is the identity.
$\blacksquare$
