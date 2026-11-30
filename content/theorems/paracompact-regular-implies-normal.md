---
name: Paracompact regular spaces are normal
kind: implication
hypotheses: [paracompact, regular]
conclusion: normal
status: lean
lean: TopologyByExample.normalSpace_of_paracompactSpace_of_regularSpace
cross_ids:
  pi-base: [T000170, T000213, T000214, T000282, T000648]
---
## Statement

Every [paracompact](../properties/paracompact.md)
[regular](../properties/regular.md) space is [normal](../properties/normal.md).

## Proof

Let $X$ be paracompact. We first prove a separation lemma about $X$ and then
apply it.

*Closures of locally finite unions.* If $\mathcal{W}$ is a locally finite family
of subsets of $X$, then
$\overline{\bigcup \mathcal{W}} = \bigcup_{W \in \mathcal{W}} \overline{W}$.
The right side is contained in the left. Conversely, let
$x \notin \bigcup_{W \in \mathcal{W}} \overline{W}$, and choose an open
neighbourhood $N$ of $x$ meeting only finitely many members
$W_1, \dots, W_k$ of $\mathcal{W}$. Then
$N \setminus (\overline{W_1} \cup \dots \cup \overline{W_k})$ is an open
neighbourhood of $x$ meeting no member of $\mathcal{W}$, so
$x \notin \overline{\bigcup \mathcal{W}}$.

*Lemma: let $A$ and $B$ be closed subsets of $X$ such that every $b \in B$ has
an open neighbourhood $O_b$ with $\overline{O_b} \cap A = \emptyset$. Then there
are disjoint open sets $U \supseteq A$ and $V \supseteq B$.* The sets $O_b$,
$b \in B$, together with $X \setminus B$ form an open cover of $X$. Let
$\mathcal{W}$ be a locally finite open refinement of it covering $X$, and let
$\mathcal{W}_B$ be the set of members of $\mathcal{W}$ that meet $B$. A member
$W \in \mathcal{W}_B$ is not contained in $X \setminus B$, so it lies in some
$O_b$, and then $\overline{W} \subseteq \overline{O_b}$ is disjoint from $A$. Put
$V = \bigcup \mathcal{W}_B$. It is open, and it contains $B$, since every point of
$B$ lies in a member of $\mathcal{W}$, which then meets $B$. The family
$\mathcal{W}_B$ is locally finite, as a subfamily of $\mathcal{W}$, so by the
previous step $\overline{V} = \bigcup_{W \in \mathcal{W}_B} \overline{W}$, which is
disjoint from $A$. Then $U = X \setminus \overline{V}$ and $V$ are disjoint open
sets with $A \subseteq U$ and $B \subseteq V$.

*Normality.* Now let $X$ also be regular, and let $A$ and $B$ be disjoint closed
sets. For $b \in B$ the open set $X \setminus A$ contains $b$, so by the
[equivalent form of regularity](../properties/regular.md) there is an open
$O_b \ni b$ with $\overline{O_b} \subseteq X \setminus A$. The lemma gives disjoint
open sets $U \supseteq A$ and $V \supseteq B$. $\blacksquare$
