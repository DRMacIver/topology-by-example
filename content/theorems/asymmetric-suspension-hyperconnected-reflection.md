---
name: "Asymmetric suspensions reflect hyperconnectedness"
kind: transfer
operator: asymmetric-suspension
clauses:
  - [~result.hyperconnected, arg1.hyperconnected]
status: lean
lean: TopologyByExample.OrdinalSumLeft.preirreducibleSpace_of
lean_proof: "fun h ↦ @TopologyByExample.OrdinalSumLeft.preirreducibleSpace_of _ _ _ _ h"
---
## Statement

If [asymmetric suspension](../operators/asymmetric-suspension.md) $S_{\mathrm{asym}}(X)$ is [hyperconnected](../properties/hyperconnected.md), then $X$ is
hyperconnected.

## Proof

Because $X$ is an open subspace of $S_{\mathrm{asym}}(X)$, any two nonempty open sets of $X$ are
nonempty open sets of $S_{\mathrm{asym}}(X)$ and therefore intersect. $\blacksquare$
