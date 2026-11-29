---
name: Compact spaces are σ-compact
kind: implication
hypotheses: [compact]
conclusion: sigma-compact
status: lean
lean: instance
cross_ids:
  pi-base: [T000121]
---
## Statement

Every compact space is [σ-compact](../properties/sigma-compact.md).

## Proof

A compact space $X$ is the union of the countably many compact sets $K_n = X$,
$n \in \mathbb{N}$. $\blacksquare$
