---
name: Path connected σ-discrete R₀ spaces are indiscrete
kind: implication
hypotheses: [sigma-discrete, r0, path-connected]
conclusion: indiscrete
status: lean
lean: TopologyByExample.SigmaDiscreteSpace.indiscrete
---
## Statement

Every [path connected](../properties/path-connected.md)
[σ-discrete](../properties/sigma-discrete.md) [R₀](../properties/r0.md)
space is [indiscrete](../properties/indiscrete.md).

## Proof

Any two points are joined by a path and hence
[belong to the same open sets](sigma-discrete-r0-path-endpoints.md).
Thus every nonempty open set contains every point. $\blacksquare$
