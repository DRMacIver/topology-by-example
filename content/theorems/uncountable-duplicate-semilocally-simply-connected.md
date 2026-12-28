---
name: Small loops in duplicates with uncountable fibres
kind: transfer
operator: uncountable-duplicate
clauses:
  - [~result.semilocally-simply-connected, arg1.semilocally-simply-connected]
status: lean
lean: TopologyByExample.UncountableDuplicate.semiSimple
---
## Statement

If the [duplicate with uncountable fibres](../operators/uncountable-duplicate.md)
of $X$ is [semilocally simply connected](../properties/semilocally-simply-connected.md),
then so is $X$.

## Proof

At $i(x)$ take a neighbourhood whose loops based at $i(x)$ contract
in the duplicate. Its inverse image under $i$ is a neighbourhood
of $x$. For each loop based at $x$ in this neighbourhood, include
it in the duplicate and project its contraction back to $X$.
This keeps the base point fixed. $\blacksquare$
