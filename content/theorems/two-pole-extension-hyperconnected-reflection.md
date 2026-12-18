---
name: Two-pole extensions reflect hyperconnectedness
kind: transfer
operator: two-pole-extension
clauses:
  - [~result.hyperconnected, arg1.hyperconnected]
status: lean
lean: TopologyByExample.TwoPoleExtension.preirreducibleSpace_of
lean_proof: "fun h ↦ @TopologyByExample.TwoPoleExtension.preirreducibleSpace_of _ _ h"
---
## Statement

If the [two-pole extension](../operators/two-pole-extension.md) $S(X)$ is
[hyperconnected](../properties/hyperconnected.md), then $X$ is hyperconnected.

## Proof

Let $U$ and $V$ be nonempty open sets of $X$. Because
[$X$ is an open subspace of $S(X)$](two-pole-extension-open-embedding.md), $U$ and $V$
are nonempty open sets of $S(X)$ and therefore intersect. $\blacksquare$
