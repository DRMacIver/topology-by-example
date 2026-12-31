---
name: Countable k-networks in one-point Lindelöf extensions
kind: transfer
operator: one-point-lindelof-extension
clauses:
  - [~arg1.metrizable, ~arg1.countable-k-network, result.countable-k-network]
status: lean
lean: TopologyByExample.LindelofExtension.kNetwork
lean_proof: fun _ _ ↦ TopologyByExample.LindelofExtension.kNetwork
---
## Statement

If $X$ is [metrizable](../properties/metrizable.md) with a
[countable $k$-network](../properties/countable-k-network.md), its
[one-point Lindelöf extension](../operators/one-point-lindelof-extension.md)
also has a countable $k$-network.

## Proof

Adjoin the singleton of the new point to the given family. If a compact
set $K$ in the extension is contained in an open set $U$, then
[$K\cap X$ is compact](one-point-lindelof-extension-compact-trace.md).
It has a finite cover by members of the old family contained in $U\cap X$.
Include the new singleton if its point belongs to $K$. $\blacksquare$
