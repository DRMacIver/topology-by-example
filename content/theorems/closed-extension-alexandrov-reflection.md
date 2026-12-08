---
name: Closed extensions reflect Alexandrovness
kind: transfer
operator: closed-extension
clauses:
  - [~result.alexandrov, arg1.alexandrov]
status: lean
lean: TopologyByExample.ClosedExtension.alexandrovDiscrete_iff
lean_proof: "fun h ↦ TopologyByExample.ClosedExtension.alexandrovDiscrete_iff.1 h"
---
## Statement

If $X^+$ is [Alexandrov](../properties/alexandrov.md), then $X$ is Alexandrov.

## Proof

Because $X$ is a subspace of $X^+$ and arbitrary intersections of open sets in a subspace are traces of intersections of open sets in the ambient space, $X$ is Alexandrov whenever $X^+$ is. $\blacksquare$
