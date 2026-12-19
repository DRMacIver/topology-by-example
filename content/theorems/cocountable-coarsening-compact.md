---
name: Compactness of the cocountable coarsening
kind: transfer
operator: cocountable-coarsening
clauses:
  - [~arg1.compact, result.compact]
status: lean
lean: TopologyByExample.CocountableAt.compact
lean_proof: "fun h ↦ by let := h; exact (TopologyByExample.CocountableAt.compact (p := Classical.choice))"
---
## Statement

If $X$ is [compact](../properties/compact.md), its
[cocountable coarsening](../operators/cocountable-coarsening.md)
$\mathcal{C}(X)$ is compact.

## Proof

Every open cover of $\mathcal{C}(X)$ is an open cover of $X$,
so has a finite subcover. $\blacksquare$
