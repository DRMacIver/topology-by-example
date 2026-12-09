---
name: One-point compactification reflects hereditary Lindelöfness
kind: transfer
operator: one-point-compactification
clauses:
  - [~result.hereditarily-lindelof, arg1.hereditarily-lindelof]
status: lean
lean: TopologyByExample.onePoint_hereditarilyLindelofSpace_reflects
---
## Statement

If the one-point compactification $X^+$ is [hereditarily Lindelöf](../properties/hereditarily-lindelof.md), then so is $X$.

## Proof

Because $X$ embeds into $X^+$, every subset of $X$ is homeomorphic to a subset of $X^+$ and is therefore Lindelöf. $\blacksquare$
