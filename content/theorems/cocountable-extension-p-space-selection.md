---
name: Selection in co-countable extensions with a Lindelöf P-space
kind: transfer
operator: cocountable-extension
conditions: [arg1.nonempty]
clauses:
  - [~arg1.omega-menger, ~arg2.lindelof, ~arg2.p-space, result.omega-menger]
  - [~arg1.lindelof, ~arg1.p-space, ~arg2.omega-menger, result.omega-menger]
  - [~arg1.omega-rothberger, ~arg2.lindelof, ~arg2.p-space, result.omega-rothberger]
  - [~arg1.lindelof, ~arg1.p-space, ~arg2.omega-rothberger, result.omega-rothberger]
  - [~arg1.omega-lindelof, ~arg2.lindelof, ~arg2.p-space, result.omega-lindelof]
  - [~arg1.lindelof, ~arg1.p-space, ~arg2.omega-lindelof, result.omega-lindelof]
  - [~arg1.k-menger, ~arg2.lindelof, ~arg2.p-space, result.k-menger]
  - [~arg1.lindelof, ~arg1.p-space, ~arg2.k-menger, result.k-menger]
  - [~arg1.k-rothberger, ~arg2.lindelof, ~arg2.p-space, result.k-rothberger]
  - [~arg1.lindelof, ~arg1.p-space, ~arg2.k-rothberger, result.k-rothberger]
  - [~arg1.k-lindelof, ~arg2.lindelof, ~arg2.p-space, result.k-lindelof]
  - [~arg1.lindelof, ~arg1.p-space, ~arg2.k-lindelof, result.k-lindelof]
status: lean
lean: TopologyByExample.CocountableExtension.wins_sequence_iff
lean_proof: >-
  ⟨fun h hl hp ↦ TopologyByExample.CocountableExtension.wins_sequence_iff.mpr (@TopologyByExample.PSpace.wins_sum X Y _ _ TopologyByExample.CoverGames.Kind.omega TopologyByExample.CoverGames.Size.fin hp hl (by simp) h),
  fun hl hp h ↦ TopologyByExample.CocountableExtension.wins_sequence_iff.mpr (@TopologyByExample.PSpace.sum_wins Y X _ _ TopologyByExample.CoverGames.Kind.omega TopologyByExample.CoverGames.Size.fin hp hl (by simp) h),
  fun h hl hp ↦ TopologyByExample.CocountableExtension.wins_sequence_iff.mpr (@TopologyByExample.PSpace.wins_sum X Y _ _ TopologyByExample.CoverGames.Kind.omega TopologyByExample.CoverGames.Size.one hp hl (by simp) h),
  fun hl hp h ↦ TopologyByExample.CocountableExtension.wins_sequence_iff.mpr (@TopologyByExample.PSpace.sum_wins Y X _ _ TopologyByExample.CoverGames.Kind.omega TopologyByExample.CoverGames.Size.one hp hl (by simp) h),
  fun h hl hp ↦ TopologyByExample.CocountableExtension.countableSubcover_iff.mpr (@TopologyByExample.PSpace.countableSubcover_sum X Y _ _ TopologyByExample.CoverGames.Kind.omega hp hl (by simp) h),
  fun hl hp h ↦ TopologyByExample.CocountableExtension.countableSubcover_iff.mpr (@TopologyByExample.PSpace.sum_countableSubcover Y X _ _ TopologyByExample.CoverGames.Kind.omega hp hl (by simp) h),
  fun h hl hp ↦ TopologyByExample.CocountableExtension.wins_sequence_iff.mpr (@TopologyByExample.PSpace.wins_sum X Y _ _ TopologyByExample.CoverGames.Kind.compact TopologyByExample.CoverGames.Size.fin hp hl (by simp) h),
  fun hl hp h ↦ TopologyByExample.CocountableExtension.wins_sequence_iff.mpr (@TopologyByExample.PSpace.sum_wins Y X _ _ TopologyByExample.CoverGames.Kind.compact TopologyByExample.CoverGames.Size.fin hp hl (by simp) h),
  fun h hl hp ↦ TopologyByExample.CocountableExtension.wins_sequence_iff.mpr (@TopologyByExample.PSpace.wins_sum X Y _ _ TopologyByExample.CoverGames.Kind.compact TopologyByExample.CoverGames.Size.one hp hl (by simp) h),
  fun hl hp h ↦ TopologyByExample.CocountableExtension.wins_sequence_iff.mpr (@TopologyByExample.PSpace.sum_wins Y X _ _ TopologyByExample.CoverGames.Kind.compact TopologyByExample.CoverGames.Size.one hp hl (by simp) h),
  fun h hl hp ↦ TopologyByExample.CocountableExtension.countableSubcover_iff.mpr (@TopologyByExample.PSpace.countableSubcover_sum X Y _ _ TopologyByExample.CoverGames.Kind.compact hp hl (by simp) h),
  fun hl hp h ↦ TopologyByExample.CocountableExtension.countableSubcover_iff.mpr (@TopologyByExample.PSpace.sum_countableSubcover Y X _ _ TopologyByExample.CoverGames.Kind.compact hp hl (by simp) h)⟩
---
## Statement

Let $X$ be nonempty. Suppose that one of the spaces $X$ and $N$ is a [Lindelöf](../properties/lindelof.md)
[P-space](../properties/p-space.md). Then each of the following properties passes from the other space to the
[co-countable extension](../operators/cocountable-extension.md) $C(X,N)$: [ω-Menger](../properties/omega-menger.md),
[ω-Rothberger](../properties/omega-rothberger.md), [ω-Lindelöf](../properties/omega-lindelof.md),
[$k$-Menger](../properties/k-menger.md), [$k$-Rothberger](../properties/k-rothberger.md) and
[$k$-Lindelöf](../properties/k-lindelof.md).

## Proof

The [disjoint sum](../operators/sum.md) $X\sqcup N$ [has the property](sum-lindelof-p-space-selection.md). The proof
of the [theorem on cover games](cocountable-extension-cover-games.md) shows for all of these properties that $C(X,N)$
has the property if $X\sqcup N$ does. $\blacksquare$
