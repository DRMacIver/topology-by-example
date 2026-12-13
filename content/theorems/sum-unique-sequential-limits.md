---
name: Unique sequential limits in disjoint sums
kind: transfer
operator: sum
lean_universe: shared
rule: iff-all
property: unique-sequential-limits
status: lean
lean: TopologyByExample.Factors.ClosedCover.unique_iff
lean_proof: (TopologyByExample.Factors.ClosedCover.sum (X := X) (Y := Y)).unique_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X\sqcup Y$ has [unique sequential limits](../properties/unique-sequential-limits.md) if and only if both $X$ and $Y$ have unique sequential limits.

## Proof

The two summands are closed subspaces covering the whole space. Uniqueness of sequential limits passes to every subspace. Conversely a sequence with two limits has a subsequence in one summand, since there are only two summands. Both limits of the subsequence lie in that summand by closedness. They coincide by uniqueness there. $\blacksquare$
