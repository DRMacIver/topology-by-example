---
name: Groupable ω-subcovers in co-countable extensions
kind: transfer
operator: cocountable-extension
conditions: [arg1.nonempty]
clauses:
  - [~arg1.strategically-menger, ~arg2.omega-menger, ~arg2.omega-choose-groupable, result.omega-choose-groupable]
  - [~arg1.omega-menger, ~arg1.omega-choose-groupable, ~arg2.strategically-menger, result.omega-choose-groupable]
status: lean
lean: TopologyByExample.CocountableExtension.omegaChooseGroupable_lift
lean_proof: >-
  ⟨fun h hm hg ↦ TopologyByExample.CocountableExtension.omegaChooseGroupable_lift (TopologyByExample.CoverGames.TargetTransfers.sum_omega h hm) ((TopologyByExample.SelectionPrinciples.OmegaChooseGroupable.invariant (Homeomorph.sumComm Y X)).mp (TopologyByExample.SelectionPrinciples.OmegaChooseGroupable.sum_of_strategicMenger h hm hg)),
  fun hm hg h ↦ TopologyByExample.CocountableExtension.omegaChooseGroupable_lift ((TopologyByExample.CoverGames.wins_iff (Homeomorph.sumComm Y X)).mp (TopologyByExample.CoverGames.TargetTransfers.sum_omega h hm)) (TopologyByExample.SelectionPrinciples.OmegaChooseGroupable.sum_of_strategicMenger h hm hg)⟩
---
## Statement

Let $X$ be nonempty. Suppose that one of the spaces $X$ and $N$ is [strategically
Menger](../properties/strategically-menger.md) and that the other is [ω-Menger](../properties/omega-menger.md) and has
[groupable ω-subcovers](../properties/omega-choose-groupable.md). Then the [co-countable
extension](../operators/cocountable-extension.md) $C(X,N)$ has groupable ω-subcovers.

## Proof

The [disjoint sum](../operators/sum.md) $S=X\sqcup N$ [is ω-Menger](sum-strategic-omega-selection.md) and [has
groupable ω-subcovers](sum-strategic-groupable.md). Hence $S$ is ω-Lindelöf. As in the proof of the [theorem on cover
games](cocountable-extension-cover-games.md), $C(X,N)$ is ω-Lindelöf. So let $\mathcal V=\{V_0,V_1,\dots\}$ be a
countable open ω-cover of $C(X,N)$. We use the notion of caught sets and Claims 1 and 2 from that proof.

*Blocks for a finite set $G$ of copies.* We show that there are finite sets $\mathcal C_0,\mathcal
C_1,\dots\subseteq\mathcal V$ and a countable set $D$ of copies such that each member of $\mathcal V$ belongs to only
finitely many $\mathcal C_j$, and such that for each finite $s\subseteq S$ and almost all $j$ some member of $\mathcal
C_j$ catches a set containing $s$ with all exceptional copies in $D$.

Let $\mathcal V_n=\mathcal V\setminus\{V_0,\dots,V_n\}$. This is an ω-cover, because $\mathcal V$ is one and
$C(X,N)\notin\mathcal V$. Let $\mathcal W_n$ be the family of all sets caught by members of $\mathcal V_n$. If
$S\in\mathcal W_n$ for all $n$, let $\mathcal C_n$ consist of one member of $\mathcal V_n$ that catches $S$. Otherwise
there is an $n_0$ with $S\notin\mathcal W_n$ for all $n\ge n_0$, since the families $\mathcal W_n$ decrease. By Claim
1 the families $\mathcal W_n$ with $n\ge n_0$ are ω-covers of $S$. As $S$ is ω-Menger, there are finite $\mathcal
S_n\subseteq\mathcal W_n$ for $n\ge n_0$ whose union is an ω-cover. This union has a groupable ω-subcover with
pairwise disjoint finite blocks $\mathcal B_j$. For each $W$ in it choose $n(W)$ with $W\in\mathcal S_{n(W)}$ and a
member $u(W)$ of $\mathcal V_{n(W)}$ that catches $W$. Let $\mathcal C_j=\{u(W):W\in\mathcal B_j\}$. If $u(W)=V_i$,
then $n(W)<i$, so $W$ belongs to one of finitely many finite sets $\mathcal S_n$. As the blocks $\mathcal B_j$ are
disjoint, $V_i$ belongs to only finitely many $\mathcal C_j$. Let $D$ be the set of all exceptional copies that occur.

*Combining the blocks.* Let $B$ be a countable set of copies that contains the set $D$ for every finite $G\subseteq B$. List
the finite subsets of $B$ as $G_0,G_1,\dots$, and let $\mathcal C^i_j$ be the blocks for $G_i$. Let
$$ \mathcal E_j=\bigcup_{i\le j}\mathcal C^i_j\setminus\{V_0,\dots,V_i\}. $$
Each $V_l$ occurs in $\mathcal C^i_j\setminus\{V_0,\dots,V_i\}$ only for $i<l$ and for finitely many $j$ for each such $i$.
So $V_l$ belongs to only finitely many $\mathcal E_j$. Let $T\subseteq C(X,N)$ be finite. Claim 2 for $B$ gives a set $G_i$
and a finite $T'\subseteq S$. For almost all $j$ some member of $\mathcal C^i_j$ catches a set containing $T'$, and so it
contains $T$. For almost all $j$ the set $\mathcal C^i_j$ contains none of $V_0,\dots,V_i$. So for almost all $j$ some member
of $\mathcal E_j$ contains $T$.

Each $\mathcal E_j$ is finite and meets only finitely many other $\mathcal E_l$. So there are $j_0<j_1<\cdots$ such
that the sets $\mathcal E_{j_k}$ are nonempty and pairwise disjoint. They are the blocks of a groupable ω-subcover of
$\mathcal V$. $\blacksquare$
