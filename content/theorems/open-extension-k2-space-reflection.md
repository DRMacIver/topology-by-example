---
name: 'Open extensions reflect compact generation'
kind: transfer
operator: open-extension
clauses: [[~result.k2-space, arg1.k2-space]]
status: lean
lean: TopologyByExample.OpenExtension.generatedBase
lean_proof: "fun h ↦ @TopologyByExample.OpenExtension.generatedBase _ _ h"
---
## Statement

If the [open extension](../operators/open-extension.md) of $X$ has
[compact generation](../properties/k2-space.md), then so does $X$.

## Proof

The copy of $X$ is open in the extension. Open subspaces [inherit compact generation](open-subspace-k2.md). $\blacksquare$
