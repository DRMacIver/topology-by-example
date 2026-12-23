---
name: Selection properties pass from private co-countable extensions to both spaces
kind: transfer
operator: private-cocountable-extension
conditions: [arg1.nonempty]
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
  - [~result.omega-choose-groupable, arg1.omega-choose-groupable]
  - [~result.omega-choose-groupable, arg2.omega-choose-groupable]
status: lean
lean: TopologyByExample.PrivateCocountableExtension.wins_sequence_iff
lean_proof: >-
  ⟨fun h ↦ (TopologyByExample.CoverGames.TargetTransfers.sum_factors (by simp) (TopologyByExample.PrivateCocountableExtension.wins_sequence_iff.mp h)).1,
  fun h ↦ (TopologyByExample.CoverGames.TargetTransfers.sum_factors (by simp) (TopologyByExample.PrivateCocountableExtension.wins_sequence_iff.mp h)).2,
  fun h ↦ (TopologyByExample.CoverGames.TargetTransfers.sum_factors (by simp) (TopologyByExample.PrivateCocountableExtension.wins_sequence_iff.mp h)).1,
  fun h ↦ (TopologyByExample.CoverGames.TargetTransfers.sum_factors (by simp) (TopologyByExample.PrivateCocountableExtension.wins_sequence_iff.mp h)).2,
  fun h ↦ (TopologyByExample.CoverGames.TargetTransfers.sum_subcovers (by simp) (TopologyByExample.PrivateCocountableExtension.countableSubcover_iff.mp h)).1,
  fun h ↦ (TopologyByExample.CoverGames.TargetTransfers.sum_subcovers (by simp) (TopologyByExample.PrivateCocountableExtension.countableSubcover_iff.mp h)).2,
  fun h ↦ (TopologyByExample.CoverGames.TargetTransfers.sum_factors (by simp) (TopologyByExample.PrivateCocountableExtension.wins_sequence_iff.mp h)).1,
  fun h ↦ (TopologyByExample.CoverGames.TargetTransfers.sum_factors (by simp) (TopologyByExample.PrivateCocountableExtension.wins_sequence_iff.mp h)).2,
  fun h ↦ (TopologyByExample.CoverGames.TargetTransfers.sum_factors (by simp) (TopologyByExample.PrivateCocountableExtension.wins_sequence_iff.mp h)).1,
  fun h ↦ (TopologyByExample.CoverGames.TargetTransfers.sum_factors (by simp) (TopologyByExample.PrivateCocountableExtension.wins_sequence_iff.mp h)).2,
  fun h ↦ (TopologyByExample.CoverGames.TargetTransfers.sum_subcovers (by simp) (TopologyByExample.PrivateCocountableExtension.countableSubcover_iff.mp h)).1,
  fun h ↦ (TopologyByExample.CoverGames.TargetTransfers.sum_subcovers (by simp) (TopologyByExample.PrivateCocountableExtension.countableSubcover_iff.mp h)).2,
  fun h ↦ TopologyByExample.SelectionPrinciples.OmegaChooseGroupable.of_isClosedEmbedding h TopologyByExample.PrivateCocountableExtension.isClosedEmbedding_base,
  fun h ↦ TopologyByExample.SelectionPrinciples.OmegaChooseGroupable.of_isClosedEmbedding h (TopologyByExample.PrivateCocountableExtension.isClosedEmbedding_copy (Classical.arbitrary X, Classical.arbitrary _))⟩
---
## Statement

Let $X$ be nonempty. Each of the following properties passes from the [private co-countable
extension](../operators/private-cocountable-extension.md) $P(X,N)$ to $X$ and to $N$:
[ω-Menger](../properties/omega-menger.md), [ω-Rothberger](../properties/omega-rothberger.md),
[ω-Lindelöf](../properties/omega-lindelof.md), [$k$-Menger](../properties/k-menger.md),
[$k$-Rothberger](../properties/k-rothberger.md), [$k$-Lindelöf](../properties/k-lindelof.md) and having [groupable
ω-subcovers](../properties/omega-choose-groupable.md).

## Proof

The spaces $X$ and $N$ are homeomorphic to [closed subspaces](../operators/private-cocountable-extension.md) of
$P(X,N)$. Having groupable ω-subcovers [passes to closed subspaces](groupable-closed-subspaces.md). For the other
properties let $A$ be a closed subspace of $P(X,N)$. Replace each member $V$ of a cover of $A$ by
$V\cup(P(X,N)\setminus A)$. The trace on $A$ of a finite or compact set is finite or compact. So the new family is a
cover of the same kind, and none of its members is the whole space. The traces on $A$ of the selected sets are the
required selection. $\blacksquare$
