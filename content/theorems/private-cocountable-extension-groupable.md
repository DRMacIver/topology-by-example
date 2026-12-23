---
name: Groupable ω-subcovers in private co-countable extensions
kind: transfer
operator: private-cocountable-extension
conditions: [arg1.nonempty]
clauses:
  - [~arg1.strategically-menger, ~arg2.omega-menger, ~arg2.omega-choose-groupable, result.omega-choose-groupable]
  - [~arg1.omega-menger, ~arg1.omega-choose-groupable, ~arg2.strategically-menger, result.omega-choose-groupable]
status: lean
lean: TopologyByExample.PrivateCocountableExtension.omegaChooseGroupable_lift
lean_proof: >-
  ⟨fun h hm hg ↦ TopologyByExample.PrivateCocountableExtension.omegaChooseGroupable_lift (TopologyByExample.CoverGames.TargetTransfers.sum_omega h hm) ((TopologyByExample.SelectionPrinciples.OmegaChooseGroupable.invariant (Homeomorph.sumComm Y X)).mp (TopologyByExample.SelectionPrinciples.OmegaChooseGroupable.sum_of_strategicMenger h hm hg)),
  fun hm hg h ↦ TopologyByExample.PrivateCocountableExtension.omegaChooseGroupable_lift ((TopologyByExample.CoverGames.wins_iff (Homeomorph.sumComm Y X)).mp (TopologyByExample.CoverGames.TargetTransfers.sum_omega h hm)) (TopologyByExample.SelectionPrinciples.OmegaChooseGroupable.sum_of_strategicMenger h hm hg)⟩
---
## Statement

Let $X$ be nonempty. Suppose that one of the spaces $X$ and $N$ is [strategically
Menger](../properties/strategically-menger.md) and that the other is [ω-Menger](../properties/omega-menger.md) and has
[groupable ω-subcovers](../properties/omega-choose-groupable.md). Then the [private co-countable
extension](../operators/private-cocountable-extension.md) $P(X,N)$ has groupable ω-subcovers.

## Proof

The [co-countable extension](../operators/cocountable-extension.md) $C(X,N)$ [has groupable
ω-subcovers](cocountable-extension-groupable.md). This property [passes to closed
subspaces](groupable-closed-subspaces.md), and $P(X,N)$ is a [closed
subspace](../operators/private-cocountable-extension.md) of $C(X,N)$. $\blacksquare$
