---
name: Fixed points on a rationally acyclic invariant component
kind: implication
hypotheses: [artinian, t0, countably-compact, coherent, aspherical, finite-fundamental-group, abelian-homeomorphism-group, ~finite-homeomorphism-group]
conclusion: homeomorphism-fixed-point-property
status: lean
lean: TopologyByExample.AbelianHomeomorphismGroup.fixed_aspherical
---
## Statement

Let $X$ be a countably compact [coherent](../properties/coherent.md)
[Artinian](../properties/artinian.md) T₀ space with infinite abelian
homeomorphism group. If $X$ is [aspherical](../properties/aspherical.md)
with finite fundamental groups, then every homeomorphism has a fixed point.

## Proof

Take an [invariant path component](artinian-abelian-invariant-component.md).
It is clopen, so it inherits countable compactness and coherence.
It has the same homotopy groups at each of its points as the whole
space. Hence it is [rationally acyclic](aspherical-finite-pi1-path-connected-implies-rationally-acyclic.md).
Apply the [fixed-point theorem for countably compact coherent spaces](artinian-countably-compact-coherent-rational-homeomorphism-fixed.md)
to the restriction of each homeomorphism. $\blacksquare$
