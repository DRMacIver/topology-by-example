---
name: Cover games on private co-countable extensions
kind: transfer
operator: private-cocountable-extension
conditions: [arg1.nonempty]
clauses:
  - [~result.lindelof, arg1.lindelof]
  - [~result.lindelof, arg2.lindelof]
  - [~arg1.lindelof, ~arg2.lindelof, result.lindelof]
  - [~result.menger, arg1.menger]
  - [~result.menger, arg2.menger]
  - [~arg1.menger, ~arg2.menger, result.menger]
  - [~result.rothberger, arg1.rothberger]
  - [~result.rothberger, arg2.rothberger]
  - [~arg1.rothberger, ~arg2.rothberger, result.rothberger]
  - [~result.strategically-menger, arg1.strategically-menger]
  - [~result.strategically-menger, arg2.strategically-menger]
  - [~arg1.strategically-menger, ~arg2.strategically-menger, result.strategically-menger]
  - [~result.strategically-rothberger, arg1.strategically-rothberger]
  - [~result.strategically-rothberger, arg2.strategically-rothberger]
  - [~arg1.strategically-rothberger, ~arg2.strategically-rothberger, result.strategically-rothberger]
  - [~result.strategically-k-menger, arg1.strategically-k-menger]
  - [~result.strategically-k-menger, arg2.strategically-k-menger]
  - [~arg1.strategically-k-menger, ~arg2.strategically-k-menger, result.strategically-k-menger]
  - [~result.strategically-k-rothberger, arg1.strategically-k-rothberger]
  - [~result.strategically-k-rothberger, arg2.strategically-k-rothberger]
  - [~arg1.strategically-k-rothberger, ~arg2.strategically-k-rothberger, result.strategically-k-rothberger]
status: lean
lean: TopologyByExample.PrivateCocountableExtension.wins_history_iff
lean_proof: >-
  ⟨fun h ↦ (TopologyByExample.lindelofSpace_sum_iff.mp (TopologyByExample.PrivateCocountableExtension.lindelofSpace_iff.mp h)).1,
  fun h ↦ (TopologyByExample.lindelofSpace_sum_iff.mp (TopologyByExample.PrivateCocountableExtension.lindelofSpace_iff.mp h)).2,
  fun h k ↦ TopologyByExample.PrivateCocountableExtension.lindelofSpace_iff.mpr (TopologyByExample.lindelofSpace_sum_iff.mpr ⟨h, k⟩),
  fun h ↦ (TopologyByExample.SumMenger.menger_sum_iff.mp (TopologyByExample.PrivateCocountableExtension.wins_sequence_iff.mp h)).1,
  fun h ↦ (TopologyByExample.SumMenger.menger_sum_iff.mp (TopologyByExample.PrivateCocountableExtension.wins_sequence_iff.mp h)).2,
  fun h k ↦ TopologyByExample.PrivateCocountableExtension.wins_sequence_iff.mpr (TopologyByExample.SumMenger.menger_sum_iff.mpr ⟨h, k⟩),
  fun h ↦ (TopologyByExample.SumMenger.rothberger_sum_iff.mp (TopologyByExample.PrivateCocountableExtension.wins_sequence_iff.mp h)).1,
  fun h ↦ (TopologyByExample.SumMenger.rothberger_sum_iff.mp (TopologyByExample.PrivateCocountableExtension.wins_sequence_iff.mp h)).2,
  fun h k ↦ TopologyByExample.PrivateCocountableExtension.wins_sequence_iff.mpr (TopologyByExample.SumMenger.rothberger_sum_iff.mpr ⟨h, k⟩),
  fun h ↦ (TopologyByExample.SumMenger.strategically_menger_sum_iff.mp (TopologyByExample.PrivateCocountableExtension.wins_history_iff.mp h)).1,
  fun h ↦ (TopologyByExample.SumMenger.strategically_menger_sum_iff.mp (TopologyByExample.PrivateCocountableExtension.wins_history_iff.mp h)).2,
  fun h k ↦ TopologyByExample.PrivateCocountableExtension.wins_history_iff.mpr (TopologyByExample.SumMenger.strategically_menger_sum_iff.mpr ⟨h, k⟩),
  fun h ↦ (TopologyByExample.SumMenger.strategically_rothberger_sum_iff.mp (TopologyByExample.PrivateCocountableExtension.wins_history_iff.mp h)).1,
  fun h ↦ (TopologyByExample.SumMenger.strategically_rothberger_sum_iff.mp (TopologyByExample.PrivateCocountableExtension.wins_history_iff.mp h)).2,
  fun h k ↦ TopologyByExample.PrivateCocountableExtension.wins_history_iff.mpr (TopologyByExample.SumMenger.strategically_rothberger_sum_iff.mpr ⟨h, k⟩),
  fun h ↦ (TopologyByExample.CoverGames.TargetTransfers.sum_history_iff.mp (TopologyByExample.PrivateCocountableExtension.wins_history_iff.mp h)).1,
  fun h ↦ (TopologyByExample.CoverGames.TargetTransfers.sum_history_iff.mp (TopologyByExample.PrivateCocountableExtension.wins_history_iff.mp h)).2,
  fun h k ↦ TopologyByExample.PrivateCocountableExtension.wins_history_iff.mpr (TopologyByExample.CoverGames.TargetTransfers.sum_history_iff.mpr ⟨h, k⟩),
  fun h ↦ (TopologyByExample.CoverGames.TargetTransfers.sum_history_iff.mp (TopologyByExample.PrivateCocountableExtension.wins_history_iff.mp h)).1,
  fun h ↦ (TopologyByExample.CoverGames.TargetTransfers.sum_history_iff.mp (TopologyByExample.PrivateCocountableExtension.wins_history_iff.mp h)).2,
  fun h k ↦ TopologyByExample.PrivateCocountableExtension.wins_history_iff.mpr (TopologyByExample.CoverGames.TargetTransfers.sum_history_iff.mpr ⟨h, k⟩)⟩
---
## Statement

Let $X$ be nonempty. For each of the following properties the [private co-countable
extension](../operators/private-cocountable-extension.md) $P(X,N)$ has the property if and only if $X$ and $N$ have
it: [Lindelöf](../properties/lindelof.md), [Menger](../properties/menger.md),
[Rothberger](../properties/rothberger.md), [strategically Menger](../properties/strategically-menger.md),
[strategically Rothberger](../properties/strategically-rothberger.md), [strategically
$k$-Menger](../properties/strategically-k-menger.md) and [strategically
$k$-Rothberger](../properties/strategically-k-rothberger.md).

## Proof

All these properties pass to closed subspaces. To see this, let $A$ be a closed subspace of $Y$, and replace each
member $V$ of a cover of $A$ by $V\cup(Y\setminus A)$. The trace on $A$ of a compact subset of $Y$ is compact. So every
cover of $A$ becomes a cover of $Y$ of the same kind, and proper subsets of $A$ become proper subsets of $Y$. A point or
compact subset of $A$ that lies in a member of the new cover lies in the corresponding member of the old one. So the
traces on $A$ of the sets selected in $Y$ are the required selection.

The space $X$ and the copies of $N$ are [closed subspaces](../operators/private-cocountable-extension.md) of $P(X,N)$.
Conversely, let $X$ and $N$ have the property. Then the co-countable extension $C(X,N)$ [has
it](cocountable-extension-cover-games.md), and $P(X,N)$ is a closed subspace of $C(X,N)$. $\blacksquare$
