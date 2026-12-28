---
name: Compactness of duplicates with uncountable fibres
kind: transfer
operator: uncountable-duplicate
clauses:
  - [~arg1.t1, ~arg1.compact, result.compact]
status: lean
lean: TopologyByExample.UncountableDuplicate.compact
lean_proof: 'fun _ _ ↦ TopologyByExample.UncountableDuplicate.compact'
---
## Statement

The [duplicate with uncountable fibres](../operators/uncountable-duplicate.md)
of a [compact](../properties/compact.md) [T₁](../properties/t1.md)
space is compact.

## Proof

In the notation of the definition, $X\times K$ is compact. The
complement of the duplicate is the union of the open sets
$(X\setminus\{x\})\times\{(x,r)\}$ over all $x\in X$ and
$r\in\mathbb R$. Thus the duplicate is closed in a compact space. $\blacksquare$
