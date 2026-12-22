---
name: Selection in private co-countable extensions with a strategic part
kind: transfer
operator: private-cocountable-extension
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
lean: TopologyByExample.PrivateCocountableExtension.wins_sequence_iff
lean_proof: >-
  ⟨fun h g ↦ TopologyByExample.PrivateCocountableExtension.wins_sequence_iff.mpr (TopologyByExample.CoverGames.TargetTransfers.sum_omega h g),
  fun h g ↦ TopologyByExample.PrivateCocountableExtension.wins_sequence_iff.mpr ((TopologyByExample.CoverGames.wins_iff (Homeomorph.sumComm Y X)).mp (TopologyByExample.CoverGames.TargetTransfers.sum_omega g h)),
  fun h g ↦ TopologyByExample.PrivateCocountableExtension.wins_sequence_iff.mpr (TopologyByExample.CoverGames.TargetTransfers.sum_omega h g),
  fun h g ↦ TopologyByExample.PrivateCocountableExtension.wins_sequence_iff.mpr ((TopologyByExample.CoverGames.wins_iff (Homeomorph.sumComm Y X)).mp (TopologyByExample.CoverGames.TargetTransfers.sum_omega g h)),
  fun h g ↦ TopologyByExample.PrivateCocountableExtension.countableSubcover_iff.mpr (TopologyByExample.CoverGames.TargetTransfers.sum_omega_countable h g),
  fun h g ↦ TopologyByExample.PrivateCocountableExtension.countableSubcover_iff.mpr ((TopologyByExample.CoverGames.countableSubcover_iff (Homeomorph.sumComm Y X)).mp (TopologyByExample.CoverGames.TargetTransfers.sum_omega_countable g h)),
  fun h g ↦ TopologyByExample.PrivateCocountableExtension.wins_sequence_iff.mpr (TopologyByExample.CoverGames.TargetTransfers.sum_selection h g),
  fun h g ↦ TopologyByExample.PrivateCocountableExtension.wins_sequence_iff.mpr ((TopologyByExample.CoverGames.wins_iff (Homeomorph.sumComm Y X)).mp (TopologyByExample.CoverGames.TargetTransfers.sum_selection g h)),
  fun h g ↦ TopologyByExample.PrivateCocountableExtension.wins_sequence_iff.mpr (TopologyByExample.CoverGames.TargetTransfers.sum_selection h g),
  fun h g ↦ TopologyByExample.PrivateCocountableExtension.wins_sequence_iff.mpr ((TopologyByExample.CoverGames.wins_iff (Homeomorph.sumComm Y X)).mp (TopologyByExample.CoverGames.TargetTransfers.sum_selection g h)),
  fun h g ↦ TopologyByExample.PrivateCocountableExtension.countableSubcover_iff.mpr (TopologyByExample.CoverGames.TargetTransfers.sum_countable h g),
  fun h g ↦ TopologyByExample.PrivateCocountableExtension.countableSubcover_iff.mpr ((TopologyByExample.CoverGames.countableSubcover_iff (Homeomorph.sumComm Y X)).mp (TopologyByExample.CoverGames.TargetTransfers.sum_countable g h))⟩
---
## Statement

Let $X$ be nonempty, and let $\{A,B\}=\{X,N\}$. The [private co-countable
extension](../operators/private-cocountable-extension.md) $P(X,N)$ has the following properties.

- If $A$ is [strategically Menger](../properties/strategically-menger.md) and $B$ is
  [ω-Menger](../properties/omega-menger.md), then $P(X,N)$ is ω-Menger. If $B$ is instead
  [ω-Lindelöf](../properties/omega-lindelof.md), then $P(X,N)$ is ω-Lindelöf.
- If $A$ is [strategically Rothberger](../properties/strategically-rothberger.md) and $B$ is
  [ω-Rothberger](../properties/omega-rothberger.md), then $P(X,N)$ is ω-Rothberger.
- If $A$ is [strategically $k$-Menger](../properties/strategically-k-menger.md) and $B$ is
  [$k$-Menger](../properties/k-menger.md), then $P(X,N)$ is $k$-Menger. If $B$ is instead
  [$k$-Lindelöf](../properties/k-lindelof.md), then $P(X,N)$ is $k$-Lindelöf.
- If $A$ is [strategically $k$-Rothberger](../properties/strategically-k-rothberger.md) and $B$ is
  [$k$-Rothberger](../properties/k-rothberger.md), then $P(X,N)$ is $k$-Rothberger.

## Proof

In each case the [co-countable extension](../operators/cocountable-extension.md) $C(X,N)$ [has the
property](cocountable-extension-strategic-selection.md). The space $P(X,N)$ is a [closed
subspace](../operators/private-cocountable-extension.md) of $C(X,N)$. All six properties pass to a closed subspace $Z$
of a space $Y$. Indeed, replace each member $V$ of a cover of $Z$ by $V\cup(Y\setminus Z)$. The trace on $Z$ of a
finite or compact set is finite or compact. So the new family is a cover of the same kind, and none of its members is
the whole space. The traces on $Z$ of the selected sets are the required selection. $\blacksquare$
