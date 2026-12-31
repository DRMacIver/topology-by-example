---
name: σ-discrete T₁ spaces are totally path disconnected
kind: implication
hypotheses: [sigma-discrete, t1]
conclusion: totally-path-disconnected
status: lean
lean: TopologyByExample.SigmaDiscreteSpace.totallyPathDisconnected
---
## Statement

Every [σ-discrete](../properties/sigma-discrete.md)
[T₁](../properties/t1.md) space is
[totally path disconnected](../properties/totally-path-disconnected.md).

## Proof

The T₁ axiom implies R₀, so any two points joined by a path are
[topologically indistinguishable](sigma-discrete-r0-path-endpoints.md).
In a T₁ space they must coincide. $\blacksquare$
