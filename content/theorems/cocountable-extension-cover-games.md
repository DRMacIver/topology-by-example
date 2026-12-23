---
name: Cover games on co-countable extensions
kind: transfer
operator: cocountable-extension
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
lean: TopologyByExample.CocountableExtension.wins_history_iff
lean_proof: >-
  ⟨fun h ↦ (TopologyByExample.lindelofSpace_sum_iff.mp (TopologyByExample.CocountableExtension.lindelofSpace_iff.mp h)).1,
  fun h ↦ (TopologyByExample.lindelofSpace_sum_iff.mp (TopologyByExample.CocountableExtension.lindelofSpace_iff.mp h)).2,
  fun h k ↦ TopologyByExample.CocountableExtension.lindelofSpace_iff.mpr (TopologyByExample.lindelofSpace_sum_iff.mpr ⟨h, k⟩),
  fun h ↦ (TopologyByExample.SumMenger.menger_sum_iff.mp (TopologyByExample.CocountableExtension.wins_sequence_iff.mp h)).1,
  fun h ↦ (TopologyByExample.SumMenger.menger_sum_iff.mp (TopologyByExample.CocountableExtension.wins_sequence_iff.mp h)).2,
  fun h k ↦ TopologyByExample.CocountableExtension.wins_sequence_iff.mpr (TopologyByExample.SumMenger.menger_sum_iff.mpr ⟨h, k⟩),
  fun h ↦ (TopologyByExample.SumMenger.rothberger_sum_iff.mp (TopologyByExample.CocountableExtension.wins_sequence_iff.mp h)).1,
  fun h ↦ (TopologyByExample.SumMenger.rothberger_sum_iff.mp (TopologyByExample.CocountableExtension.wins_sequence_iff.mp h)).2,
  fun h k ↦ TopologyByExample.CocountableExtension.wins_sequence_iff.mpr (TopologyByExample.SumMenger.rothberger_sum_iff.mpr ⟨h, k⟩),
  fun h ↦ (TopologyByExample.SumMenger.strategically_menger_sum_iff.mp (TopologyByExample.CocountableExtension.wins_history_iff.mp h)).1,
  fun h ↦ (TopologyByExample.SumMenger.strategically_menger_sum_iff.mp (TopologyByExample.CocountableExtension.wins_history_iff.mp h)).2,
  fun h k ↦ TopologyByExample.CocountableExtension.wins_history_iff.mpr (TopologyByExample.SumMenger.strategically_menger_sum_iff.mpr ⟨h, k⟩),
  fun h ↦ (TopologyByExample.SumMenger.strategically_rothberger_sum_iff.mp (TopologyByExample.CocountableExtension.wins_history_iff.mp h)).1,
  fun h ↦ (TopologyByExample.SumMenger.strategically_rothberger_sum_iff.mp (TopologyByExample.CocountableExtension.wins_history_iff.mp h)).2,
  fun h k ↦ TopologyByExample.CocountableExtension.wins_history_iff.mpr (TopologyByExample.SumMenger.strategically_rothberger_sum_iff.mpr ⟨h, k⟩),
  fun h ↦ (TopologyByExample.CoverGames.TargetTransfers.sum_history_iff.mp (TopologyByExample.CocountableExtension.wins_history_iff.mp h)).1,
  fun h ↦ (TopologyByExample.CoverGames.TargetTransfers.sum_history_iff.mp (TopologyByExample.CocountableExtension.wins_history_iff.mp h)).2,
  fun h k ↦ TopologyByExample.CocountableExtension.wins_history_iff.mpr (TopologyByExample.CoverGames.TargetTransfers.sum_history_iff.mpr ⟨h, k⟩),
  fun h ↦ (TopologyByExample.CoverGames.TargetTransfers.sum_history_iff.mp (TopologyByExample.CocountableExtension.wins_history_iff.mp h)).1,
  fun h ↦ (TopologyByExample.CoverGames.TargetTransfers.sum_history_iff.mp (TopologyByExample.CocountableExtension.wins_history_iff.mp h)).2,
  fun h k ↦ TopologyByExample.CocountableExtension.wins_history_iff.mpr (TopologyByExample.CoverGames.TargetTransfers.sum_history_iff.mpr ⟨h, k⟩)⟩
---
## Statement

Let $X$ be nonempty. For each of the following properties the [co-countable
extension](../operators/cocountable-extension.md) $C(X,N)$ has the property if and only if $X$ and $N$ have it:
[Lindelöf](../properties/lindelof.md), [Menger](../properties/menger.md), [Rothberger](../properties/rothberger.md),
[strategically Menger](../properties/strategically-menger.md), [strategically
Rothberger](../properties/strategically-rothberger.md), [strategically
$k$-Menger](../properties/strategically-k-menger.md) and [strategically
$k$-Rothberger](../properties/strategically-k-rothberger.md).

## Proof

We show that each of these properties holds for $C(X,N)$ if and only if it holds for the [disjoint
sum](../operators/sum.md) $X\sqcup N$. The statement then follows from the theorems on disjoint sums for
[Lindelöf](sum-lindelof.md), [Menger](sum-menger.md), [Rothberger](sum-rothberger.md), [strategically
Menger](sum-strategically-menger.md), [strategically Rothberger](sum-strategically-rothberger.md), [strategically
$k$-Menger](sum-strategically-k-menger.md) and [strategically $k$-Rothberger](sum-strategically-k-rothberger.md)
spaces.

Call the sets that have to lie in a selected member of a cover *targets*. They are the points, the finite sets or the
compact sets. In the last two cases the first player presents only covers without the member $C(X,N)$.

*From $C(X,N)$ to the disjoint sum.* The union of $X$ and one copy of $N$ is a closed subspace $A$ homeomorphic to
$X\sqcup N$. Replace each member $V$ of a cover of $A$ by $V\cup(C(X,N)\setminus A)$. The trace of a target on $A$ is
a target or empty. So the new family is a cover of the same kind. The traces of selected sets on $A$ are the required
selection.

*Caught sets.* Let $\mathcal U$ be a cover of $C(X,N)$ presented by the first player, and let $G$ be a finite set of
copies. For point targets let $G$ have at most one element. We say that $U\in\mathcal U$ *catches* an open set
$W\sqcup O$ of $X\sqcup N$ if $W\subseteq U$, if $U$ contains the copy of $O$ in each member of $G$, and if in case
$W\ne\varnothing$ all but countably many copies over $W$ are contained in $U$. In this case the copies over $W$ that are not
contained in $U$ are called *exceptional*. If $W=\varnothing$, there are no exceptional copies. Let $\mathcal U_G$ be the family of all
sets caught by members of $\mathcal U$.

*Claim 1: every target of $X\sqcup N$ lies in a member of $\mathcal U_G$.* Let $K\sqcup L$ be a target. The union of
$K$ and the copies of $L$ in the members of $G$ is a target or empty, so it lies in some $U\in\mathcal U$. Let $O$ be
the set of points of $N$ all of whose copies in members of $G$ belong to $U$. It is open and contains $L$. Each point
of $K$ has an open neighbourhood in $U\cap X$ over which only countably many copies are not contained in $U$. Finitely
many such neighbourhoods cover $K$. Let $W$ be their union. Then $U$ catches $W\sqcup O$.

*Claim 2.* Let $B$ be a set of copies and $T$ a target of $C(X,N)$. Then there are a finite $G\subseteq B$, with at
most one element for point targets, and a target $T'$ of $X\sqcup N$ with the following property. If $U$ catches a set
$V\supseteq T'$ with respect to $G$ and all exceptional copies belong to $B$, then $T\subseteq U$.

For point targets let $T'$ be the corresponding point of $X\sqcup N$ if $T$ is a point of $X$ or of a copy in $B$. In
the latter case let $G$ consist of this copy, and otherwise let $G=\varnothing$. If $T$ is a point of a copy not in
$B$, let $T'$ be the point of $X$ to which the copy belongs, or any point of $X$ if the copy is free. In the other two
cases $T$ meets only [finitely many copies](../operators/cocountable-extension.md). Let $G$ be the set of those in
$B$. Let $T'$ consist of $T\cap X$, one fixed point of $X$, the points of $X$ to which the copies meeting $T$ belong,
and all points of $N$ whose copy in some of these copies belongs to $T$. The points of $T$ in $X$ and in members of
$G$ lie in $U$ by the definition of a caught set. The other copies that meet $T$ are not in $B$ and hence not
exceptional. They lie over $V\cap X$, so they are contained in $U$.

*From the disjoint sum to $C(X,N)$: the games.* A winning strategy on $X\sqcup N$ can also be used if the first player
may present covers that contain the whole space, since the second player may then select it. Divide the rounds into
infinitely many infinite blocks. During the play the second player lists all exceptional copies of the sets she
selects. Before a block begins, she chooses a finite set $G$ of copies that have been listed. In the block she plays
the strategy on $X\sqcup N$ against the families $\mathcal U_G$. For each selected set she selects a member of
$\mathcal U$ that catches it, and she lists the countably many exceptional copies. The choices of $G$ can be arranged
so that every finite set $G$ of listed copies is used in some block. Here $G$ has at most one element for point
targets.

Let $B$ be the set of all listed copies and $T$ a target. Choose $G$ and $T'$ by Claim 2, and consider a block for
$G$. Some set selected in this block on $X\sqcup N$ contains $T'$, and the member that catches it contains $T$. If the
strategy on $X\sqcup N$ uses the entire sequence of covers in advance, the same argument applies with the blocks
treated one after the other. This gives the Menger and Rothberger properties.

*Countable subcovers.* Suppose that every cover of $X\sqcup N$ has a countable subcover for the same targets. A cover that
contains the whole space has a subcover with one member, so such covers may be allowed. Let
$\mathcal U$ be a cover of $C(X,N)$. For each finite $G$ choose a countable subcover of $\mathcal U_G$ and for each of
its members a member of $\mathcal U$ that catches it. Let $B$ be a countable set of copies that contains the
exceptional copies for every finite $G\subseteq B$. Such a set is obtained as the union of an increasing sequence of
countable sets. The members of $\mathcal U$ chosen for finite $G\subseteq B$ form a countable subfamily. By Claim 2
every target lies in one of them. For point targets this is the Lindelöf property. $\blacksquare$
