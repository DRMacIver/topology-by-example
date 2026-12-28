---
name: Local connectedness reflected by the Katětov extension
kind: transfer
operator: katetov-extension
clauses:
  - [~result.locally-connected, arg1.locally-connected]
status: lean
lean: TopologyByExample.KatetovExtension.reflect_locallyConnected
lean_proof: fun h ↦ @TopologyByExample.KatetovExtension.reflect_locallyConnected _ _ h
---
## Statement

If the [Katětov extension](../operators/katetov-extension.md) of $X$
is [locally connected](../properties/locally-connected.md), then so is $X$.

## Proof

An open neighbourhood of a point in $X$ is
[open in the extension](katetov-extension-embedding.md). Hence it
contains a connected open neighbourhood of the point, which remains
connected and open in $X$. $\blacksquare$
