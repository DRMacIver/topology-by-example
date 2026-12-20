---
name: Cover selection passes from a disjoint sum to its summands
kind: transfer
operator: sum
clauses:
  - [~result.omega-menger, arg1.omega-menger]
  - [~result.omega-menger, arg2.omega-menger]
  - [~result.omega-rothberger, arg1.omega-rothberger]
  - [~result.omega-rothberger, arg2.omega-rothberger]
  - [~result.omega-lindelof, arg1.omega-lindelof]
  - [~result.omega-lindelof, arg2.omega-lindelof]
  - [~result.k-menger, arg1.k-menger]
  - [~result.k-menger, arg2.k-menger]
  - [~result.k-rothberger, arg1.k-rothberger]
  - [~result.k-rothberger, arg2.k-rothberger]
  - [~result.k-lindelof, arg1.k-lindelof]
  - [~result.k-lindelof, arg2.k-lindelof]
status: lean
lean: TopologyByExample.CoverGames.TargetTransfers.sum_factors
lean_proof: >-
  ⟨fun h ↦ (TopologyByExample.CoverGames.TargetTransfers.sum_factors (by simp) h).1,
  fun h ↦ (TopologyByExample.CoverGames.TargetTransfers.sum_factors (by simp) h).2,
  fun h ↦ (TopologyByExample.CoverGames.TargetTransfers.sum_factors (by simp) h).1,
  fun h ↦ (TopologyByExample.CoverGames.TargetTransfers.sum_factors (by simp) h).2,
  fun h ↦ (TopologyByExample.CoverGames.TargetTransfers.sum_subcovers (by simp) h).1,
  fun h ↦ (TopologyByExample.CoverGames.TargetTransfers.sum_subcovers (by simp) h).2,
  fun h ↦ (TopologyByExample.CoverGames.TargetTransfers.sum_factors (by simp) h).1,
  fun h ↦ (TopologyByExample.CoverGames.TargetTransfers.sum_factors (by simp) h).2,
  fun h ↦ (TopologyByExample.CoverGames.TargetTransfers.sum_factors (by simp) h).1,
  fun h ↦ (TopologyByExample.CoverGames.TargetTransfers.sum_factors (by simp) h).2,
  fun h ↦ (TopologyByExample.CoverGames.TargetTransfers.sum_subcovers (by simp) h).1,
  fun h ↦ (TopologyByExample.CoverGames.TargetTransfers.sum_subcovers (by simp) h).2⟩
---
## Statement

Each of the following properties passes from the
[disjoint sum](../operators/sum.md) $X\sqcup Y$ to both summands.

[$\omega$-Menger](../properties/omega-menger.md),
[$\omega$-Rothberger](../properties/omega-rothberger.md),
[$\omega$-Lindelöf](../properties/omega-lindelof.md),
[$k$-Menger](../properties/k-menger.md),
[$k$-Rothberger](../properties/k-rothberger.md) and
[$k$-Lindelöf](../properties/k-lindelof.md).

## Proof

Extend a cover of $X$ by replacing each $U$ by $U\sqcup Y$.
The trace on $X$ of a finite or compact subset of the sum is finite or
compact respectively, since $X$ is closed. Thus the extended cover is
legal. Restrict the selected members to $X$. Each target in $X$ remains
a target in the sum, so the selected traces cover the required targets.
Exchanging the roles of $X$ and $Y$ gives the same for $Y$.
$\blacksquare$
