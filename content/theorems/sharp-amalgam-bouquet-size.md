---
name: Cardinality of sharp amalgam bouquets
kind: transfer
operator: sharp-amalgam-bouquet
conditions: [arg1.nonempty]
clauses:
  - [~arg1.cardinality-at-most-c, result.cardinality-c]
  - [~arg1.cardinality-2-to-c, result.cardinality-2-to-c]
  - [~result.cardinality-at-most-2-to-c, arg1.cardinality-at-most-2-to-c]
  - [~arg1.cardinality-at-most-2-to-c, result.cardinality-at-most-2-to-c]
  - [~result.cardinality-at-most-c, arg1.cardinality-at-most-c]
status: lean
lean: TopologyByExample.LiphamAmalgam.cardinality
lean_proof: >-
  ⟨TopologyByExample.LiphamAmalgam.cardinality_eq X,
  fun h ↦ by rw [TopologyByExample.LiphamAmalgam.cardinality X, h, max_eq_left (Cardinal.cantor _).le],
  fun h ↦ (le_max_left _ _).trans ((TopologyByExample.LiphamAmalgam.cardinality X).symm.trans_le h),
  fun h ↦ (TopologyByExample.LiphamAmalgam.cardinality X).trans_le (max_le h (Cardinal.cantor _).le),
  fun h ↦ (le_max_left _ _).trans ((TopologyByExample.LiphamAmalgam.cardinality X).symm.trans_le h)⟩
---
## Statement

For nonempty $X$ the [sharp amalgam bouquet](../operators/sharp-amalgam-bouquet.md) has cardinality $\max\{|X|,\mathfrak c\}$.

## Proof

The model $Y$ of the bouquet, the [Cantor tree metric amalgam](../spaces/cantor-tree-metric-amalgam/index.md), [has cardinality $\mathfrak c$](../spaces/cantor-tree-metric-amalgam/cardinality-c.md). The bouquet contains $X$ and, since $X\ne\varnothing$, a copy of $Y$. It is the union of $|X|$ copies of $Y$, so it has at most $|X|\cdot\mathfrak c=\max\{|X|,\mathfrak c\}$ points. $\blacksquare$
