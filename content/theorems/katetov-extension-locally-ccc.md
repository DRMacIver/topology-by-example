---
name: The local countable chain condition reflected by the Katětov extension
kind: transfer
operator: katetov-extension
clauses:
  - [~result.locally-ccc, arg1.locally-ccc]
status: lean
lean: TopologyByExample.KatetovExtension.reflect_locallyCCC
lean_proof: fun h ↦ @TopologyByExample.KatetovExtension.reflect_locallyCCC _ _ h
---
## Statement

If the [Katětov extension](../operators/katetov-extension.md)
of $X$ is [locally ccc](../properties/locally-ccc.md), then so is $X$.

## Proof

The local countable chain condition
[passes to open subspaces](open-subspace-locally-ccc.md).
Apply this to the [open copy of $X$](katetov-extension-embedding.md).
$\blacksquare$
