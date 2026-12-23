---
name: Selection in co-countable extensions with a strategic part
kind: transfer
operator: cocountable-extension
conditions: [arg1.nonempty]
clauses:
  - [~arg1.strategically-menger, ~arg2.omega-menger, result.omega-menger]
  - [~arg1.omega-menger, ~arg2.strategically-menger, result.omega-menger]
  - [~arg1.strategically-rothberger, ~arg2.omega-rothberger, result.omega-rothberger]
  - [~arg1.omega-rothberger, ~arg2.strategically-rothberger, result.omega-rothberger]
  - [~arg1.strategically-menger, ~arg2.omega-lindelof, result.omega-lindelof]
  - [~arg1.omega-lindelof, ~arg2.strategically-menger, result.omega-lindelof]
  - [~arg1.strategically-k-menger, ~arg2.k-menger, result.k-menger]
  - [~arg1.k-menger, ~arg2.strategically-k-menger, result.k-menger]
  - [~arg1.strategically-k-rothberger, ~arg2.k-rothberger, result.k-rothberger]
  - [~arg1.k-rothberger, ~arg2.strategically-k-rothberger, result.k-rothberger]
  - [~arg1.strategically-k-menger, ~arg2.k-lindelof, result.k-lindelof]
  - [~arg1.k-lindelof, ~arg2.strategically-k-menger, result.k-lindelof]
status: lean
lean: TopologyByExample.CocountableExtension.wins_sequence_iff
lean_proof: >-
  ⟨fun h g ↦ TopologyByExample.CocountableExtension.wins_sequence_iff.mpr (TopologyByExample.CoverGames.TargetTransfers.sum_omega h g),
  fun h g ↦ TopologyByExample.CocountableExtension.wins_sequence_iff.mpr ((TopologyByExample.CoverGames.wins_iff (Homeomorph.sumComm Y X)).mp (TopologyByExample.CoverGames.TargetTransfers.sum_omega g h)),
  fun h g ↦ TopologyByExample.CocountableExtension.wins_sequence_iff.mpr (TopologyByExample.CoverGames.TargetTransfers.sum_omega h g),
  fun h g ↦ TopologyByExample.CocountableExtension.wins_sequence_iff.mpr ((TopologyByExample.CoverGames.wins_iff (Homeomorph.sumComm Y X)).mp (TopologyByExample.CoverGames.TargetTransfers.sum_omega g h)),
  fun h g ↦ TopologyByExample.CocountableExtension.countableSubcover_iff.mpr (TopologyByExample.CoverGames.TargetTransfers.sum_omega_countable h g),
  fun h g ↦ TopologyByExample.CocountableExtension.countableSubcover_iff.mpr ((TopologyByExample.CoverGames.countableSubcover_iff (Homeomorph.sumComm Y X)).mp (TopologyByExample.CoverGames.TargetTransfers.sum_omega_countable g h)),
  fun h g ↦ TopologyByExample.CocountableExtension.wins_sequence_iff.mpr (TopologyByExample.CoverGames.TargetTransfers.sum_selection h g),
  fun h g ↦ TopologyByExample.CocountableExtension.wins_sequence_iff.mpr ((TopologyByExample.CoverGames.wins_iff (Homeomorph.sumComm Y X)).mp (TopologyByExample.CoverGames.TargetTransfers.sum_selection g h)),
  fun h g ↦ TopologyByExample.CocountableExtension.wins_sequence_iff.mpr (TopologyByExample.CoverGames.TargetTransfers.sum_selection h g),
  fun h g ↦ TopologyByExample.CocountableExtension.wins_sequence_iff.mpr ((TopologyByExample.CoverGames.wins_iff (Homeomorph.sumComm Y X)).mp (TopologyByExample.CoverGames.TargetTransfers.sum_selection g h)),
  fun h g ↦ TopologyByExample.CocountableExtension.countableSubcover_iff.mpr (TopologyByExample.CoverGames.TargetTransfers.sum_countable h g),
  fun h g ↦ TopologyByExample.CocountableExtension.countableSubcover_iff.mpr ((TopologyByExample.CoverGames.countableSubcover_iff (Homeomorph.sumComm Y X)).mp (TopologyByExample.CoverGames.TargetTransfers.sum_countable g h))⟩
---
## Statement

Let $X$ be nonempty, and let $\{A,B\}=\{X,N\}$. The [co-countable extension](../operators/cocountable-extension.md)
$C(X,N)$ has the following properties.

- If $A$ is [strategically Menger](../properties/strategically-menger.md) and $B$ is
  [ω-Menger](../properties/omega-menger.md), then $C(X,N)$ is ω-Menger. If $B$ is instead
  [ω-Lindelöf](../properties/omega-lindelof.md), then $C(X,N)$ is ω-Lindelöf.
- If $A$ is [strategically Rothberger](../properties/strategically-rothberger.md) and $B$ is
  [ω-Rothberger](../properties/omega-rothberger.md), then $C(X,N)$ is ω-Rothberger.
- If $A$ is [strategically $k$-Menger](../properties/strategically-k-menger.md) and $B$ is
  [$k$-Menger](../properties/k-menger.md), then $C(X,N)$ is $k$-Menger. If $B$ is instead
  [$k$-Lindelöf](../properties/k-lindelof.md), then $C(X,N)$ is $k$-Lindelöf.
- If $A$ is [strategically $k$-Rothberger](../properties/strategically-k-rothberger.md) and $B$ is
  [$k$-Rothberger](../properties/k-rothberger.md), then $C(X,N)$ is $k$-Rothberger.

## Proof

In each case the [disjoint sum](../operators/sum.md) $X\sqcup N$ has the property, by the theorems on [finite
targets](sum-strategic-omega-selection.md) and [compact targets](sum-strategic-k-selection.md) in disjoint sums. The
proof of the [theorem on cover games](cocountable-extension-cover-games.md) shows for all of these properties that
$C(X,N)$ has the property if $X\sqcup N$ does. $\blacksquare$
