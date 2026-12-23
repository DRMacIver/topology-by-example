---
name: A Lindelöf P-space summand preserves selection for finite and compact sets
kind: transfer
operator: sum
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
lean: TopologyByExample.PSpace.wins_sum
lean_proof: >-
  ⟨fun h hl hp ↦ @TopologyByExample.PSpace.wins_sum X Y _ _ TopologyByExample.CoverGames.Kind.omega TopologyByExample.CoverGames.Size.fin hp hl (by simp) h,
  fun hl hp h ↦ @TopologyByExample.PSpace.sum_wins Y X _ _ TopologyByExample.CoverGames.Kind.omega TopologyByExample.CoverGames.Size.fin hp hl (by simp) h,
  fun h hl hp ↦ @TopologyByExample.PSpace.wins_sum X Y _ _ TopologyByExample.CoverGames.Kind.omega TopologyByExample.CoverGames.Size.one hp hl (by simp) h,
  fun hl hp h ↦ @TopologyByExample.PSpace.sum_wins Y X _ _ TopologyByExample.CoverGames.Kind.omega TopologyByExample.CoverGames.Size.one hp hl (by simp) h,
  fun h hl hp ↦ @TopologyByExample.PSpace.countableSubcover_sum X Y _ _ TopologyByExample.CoverGames.Kind.omega hp hl (by simp) h,
  fun hl hp h ↦ @TopologyByExample.PSpace.sum_countableSubcover Y X _ _ TopologyByExample.CoverGames.Kind.omega hp hl (by simp) h,
  fun h hl hp ↦ @TopologyByExample.PSpace.wins_sum X Y _ _ TopologyByExample.CoverGames.Kind.compact TopologyByExample.CoverGames.Size.fin hp hl (by simp) h,
  fun hl hp h ↦ @TopologyByExample.PSpace.sum_wins Y X _ _ TopologyByExample.CoverGames.Kind.compact TopologyByExample.CoverGames.Size.fin hp hl (by simp) h,
  fun h hl hp ↦ @TopologyByExample.PSpace.wins_sum X Y _ _ TopologyByExample.CoverGames.Kind.compact TopologyByExample.CoverGames.Size.one hp hl (by simp) h,
  fun hl hp h ↦ @TopologyByExample.PSpace.sum_wins Y X _ _ TopologyByExample.CoverGames.Kind.compact TopologyByExample.CoverGames.Size.one hp hl (by simp) h,
  fun h hl hp ↦ @TopologyByExample.PSpace.countableSubcover_sum X Y _ _ TopologyByExample.CoverGames.Kind.compact hp hl (by simp) h,
  fun hl hp h ↦ @TopologyByExample.PSpace.sum_countableSubcover Y X _ _ TopologyByExample.CoverGames.Kind.compact hp hl (by simp) h⟩
---
## Statement

Let $Y$ be a [Lindelöf](../properties/lindelof.md) [P-space](../properties/p-space.md). Then
each of the following properties of $X$ passes to the [disjoint sum](../operators/sum.md) $X\sqcup Y$:
[ω-Menger](../properties/omega-menger.md), [ω-Rothberger](../properties/omega-rothberger.md),
[ω-Lindelöf](../properties/omega-lindelof.md), [$k$-Menger](../properties/k-menger.md),
[$k$-Rothberger](../properties/k-rothberger.md) and [$k$-Lindelöf](../properties/k-lindelof.md).

## Proof

We may assume that $X\sqcup Y$ is nonempty. Let $X'$ and $Y'$ be obtained from $X$ and $Y$ by adding one isolated point,
$a$ and $b$ respectively. The one-point space has a winning strategy for the second player in the
corresponding strategic games, so $X'$ still has the property in question, by the theorems on
[ω-selection](sum-strategic-omega-selection.md) and [$k$-selection](sum-strategic-k-selection.md) in sums. The space
$Y'$ is a Lindelöf P-space. Hence $X'\times Y'$ has [the property](product-lindelof-p-space-selection.md).

The subspace $(X\times\{b\})\cup(\{a\}\times Y)$ of $X'\times Y'$ is open and closed and is homeomorphic to $X\sqcup Y$. Fixing its
points and sending all other points to one point of it defines a continuous retraction. Let $r\colon Z\to A$ be a continuous retraction and
let $Z$ have the property in question. Given open covers of $A$ of the required kind, their preimages under $r$ are such covers of $Z$.
A selection from these covers yields a selection from the original ones, since $r^{-1}(U)\cap A=U$ for each $U\subseteq A$. So the
property passes to $A$. $\blacksquare$
