---
name: The one-point compactification of a sequential KC space is KC
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.sequential, ~arg1.kc-space, result.kc-space]
status: lean
lean: TopologyByExample.kcSpace_onePoint_of_sequential
lean_proof: "fun h k ↦ @TopologyByExample.kcSpace_onePoint_of_sequential X _ h k"
---
## Statement

If $X$ is [sequential](../properties/sequential.md) and [KC](../properties/kc-space.md), its [one-point compactification](../operators/one-point-compactification.md) is KC.

## Proof

Let $K$ be compact in $X^*$. If $K$ misses infinity, it is compact in $X$, hence closed there and therefore closed in $X^*$. Otherwise consider any sequence in $K\cap X$ converging in $X$. Its range together with its limit is a compact set $C$, closed in $X$ and hence in $X^*$. Thus $K\cap C$ is compact and therefore closed in $X$, so it contains the limit. By sequentiality $K\cap X$ is closed in $X$. Its complement in $X$ is open in $X^*$ and equals the complement of $K$. $\blacksquare$
