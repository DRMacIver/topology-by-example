---
name: Countable powers and $G_\delta$-diagonals
kind: transfer
operator: countable-power
rule: iff-all
property: gdelta-diagonal
status: lean
lean: TopologyByExample.gdeltaDiagonal_power_iff
---
## Statement

The [countable power](../operators/countable-power.md) $X^{\mathbb N}$
has a [$G_\delta$-diagonal](../properties/gdelta-diagonal.md) if and only if $X$ has one.

## Proof

The forward direction follows by pulling the diagonal back along the
pair of constant-sequence embeddings. The converse follows from
[countable products](countable-products-gdelta-diagonal.md). $\blacksquare$
