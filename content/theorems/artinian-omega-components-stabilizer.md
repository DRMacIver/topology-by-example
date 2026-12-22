---
name: A trivial stabilizer in a locally finite Artinian forest
kind: implication
hypotheses: [artinian, t0, extremally-disconnected, completely-normal, abelian-homeomorphism-group, locally-finite, ~empty-space-property, ~has-closed-point]
conclusion: ~nontrivial-point-stabilizers
status: lean
lean: TopologyByExample.ArtinianSpace.trivial_of_omega
---
## Statement

Let $X$ be a nonempty locally finite [Artinian](../properties/artinian.md)
T₀ space with no closed points. Suppose $X$ is extremally disconnected
and completely normal. If its homeomorphism group is abelian,
some point has trivial stabilizer.

## Proof

As in the [local finiteness argument](artinian-omega-components-fixed.md),
every component is a copy of $\omega$ with the lower set topology.
These components are open and
[rigid](hereditarily-connected-scattered-implies-rigid.md).
The result follows from the
[stabilizer test](equal-rigid-components-trivial-stabilizer.md).
$\blacksquare$
