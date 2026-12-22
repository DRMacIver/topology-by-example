---
name: A trivial stabilizer in a locally countable and countably compact Artinian forest
kind: implication
hypotheses: [artinian, t0, extremally-disconnected, completely-normal, abelian-homeomorphism-group, locally-countable, countably-compact, ~empty-space-property, ~has-closed-point]
conclusion: ~nontrivial-point-stabilizers
status: lean
lean: TopologyByExample.ArtinianSpace.trivial_of_omega_one
---
## Statement

Let $X$ be a nonempty locally countable and countably compact
[Artinian](../properties/artinian.md) T₀ space with no closed points.
Suppose $X$ is extremally disconnected and completely normal.
If its homeomorphism group is abelian, some point has trivial stabilizer.

## Proof

The [countable compactness argument](artinian-omega-one-components-fixed.md)
identifies every component with $\omega_1$ in the lower set topology.
They are open and [rigid](hereditarily-connected-scattered-implies-rigid.md).
Apply the [stabilizer test for homeomorphic components](equal-rigid-components-trivial-stabilizer.md).
$\blacksquare$
