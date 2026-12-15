---
name: 'Closed extensions reflect compact coherence'
kind: transfer
operator: closed-extension
clauses: [[~result.k1-space, arg1.k1-space]]
status: lean
lean: TopologyByExample.ClosedExtension.coherentBase
lean_proof: "fun h ↦ @TopologyByExample.ClosedExtension.coherentBase _ _ h"
---
## Statement

If the [closed extension](../operators/closed-extension.md) of $X$ has
[compact coherence](../properties/k1-space.md), then so does $X$.

## Proof

The copy of $X$ is closed in the extension. Closed subspaces [inherit compact coherence](closed-subspace-k1.md). $\blacksquare$
