---
name: 'Q-spaces and $\Delta$-spaces under cofinite row extension'
kind: transfer
operator: cofinite-row
clauses:
  - [~result.every-subset-gdelta, arg1.every-subset-gdelta]
  - [~arg1.every-subset-gdelta, result.every-subset-gdelta]
  - [~result.delta-set-space, arg1.delta-set-space]
  - [~arg1.delta-set-space, result.delta-set-space]
status: lean
lean: TopologyByExample.CofiniteRow.everySubsetGDelta_iff
lean_proof: >-
  ⟨TopologyByExample.CofiniteRow.everySubsetGDelta_iff.mp,
   TopologyByExample.CofiniteRow.everySubsetGDelta_iff.mpr,
   TopologyByExample.CofiniteRow.deltaSetSpace_iff.mp,
   TopologyByExample.CofiniteRow.deltaSetSpace_iff.mpr⟩
---
## Statement

The [cofinite row extension](../operators/cofinite-row.md) of $X$ is
a [Q-space](../properties/every-subset-gdelta.md) if and only if
$X$ is a Q-space. The same holds for the
[$\Delta$ property](../properties/delta-set-space.md).

## Proof

The original copy of $X$ is closed and each of the countably many
added points is a closed singleton. Apply the countable closed union
theorems for [Q-spaces](every-subset-gdelta-closed-unions.md)
and [$\Delta$-spaces](delta-set-space-closed-unions.md).

For the converse, intersect the open sets giving the $G_\delta$
representations or the open expansions with $X$. $\blacksquare$
