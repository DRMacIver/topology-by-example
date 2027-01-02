---
name: "P-space, Locally relatively compact implies Paracompact"
kind: implication
hypotheses: [p-space, locally-relatively-compact]
conclusion: paracompact
status: lean
lean: TopologyByExample.PSpaceParacompact.paracompactSpace
---
## Statement

Every [locally relatively compact](../properties/locally-relatively-compact.md) [P-space](../properties/p-space.md) is [paracompact](../properties/paracompact.md).

## Proof

Let $X$ be a locally relatively compact P-space. Call a closed set $Z \subseteq X$ *minimal* if
it is nonempty and has no nonempty closed proper subset. If an open set $G$ meets a minimal
closed set $Z$, then $Z \setminus G$ is a closed proper subset of $Z$, so $Z \subseteq G$. Two
distinct minimal closed sets are disjoint.

*(a) Every nonempty closed set $F$ contains a minimal closed set.* Let $x \in F$. Some open
set containing $x$ has compact closure, so $\overline{\{x\}}$ is compact. A chain of nonempty
closed subsets of $\overline{\{x\}}$ has nonempty intersection by compactness, so Zorn's lemma
gives a minimal one.

*(b) A compact set $K$ contains only finitely many minimal closed sets.* Suppose that
$Z_0, Z_1, \dots$ are distinct minimal closed sets contained in $K$. In a P-space every
countable union of closed sets is closed. So $S = \bigcup_i Z_i$ is closed, and it is compact
as a closed subset of $K$. The open sets $X \setminus \bigcup_{i \ne k} Z_i$,
$k \in \mathbb{N}$, cover $S$, and the $k$-th of them contains $Z_k$ and misses every other
$Z_i$. So no finite number of them covers $S$, a contradiction.

*The refinement.* Let $\mathcal{U}$ be an open cover of $X$. For each minimal closed set $Z$
choose a point $z_Z \in Z$; then $Z = \overline{\{z_Z\}}$. Choose an open set $V_Z$ containing
$z_Z$ with $\overline{V_Z}$ compact, and a member $U_Z$ of $\mathcal{U}$ containing $z_Z$. Let
$N(Z)$ be the set of minimal closed sets contained in $\overline{V_Z}$, which is finite by (b).
Say that two minimal closed sets are *apart* if they are contained in disjoint open sets. For each
$Z' \in N(Z)$ that is apart from $Z$, choose disjoint open sets $A_{Z,Z'} \supseteq Z$ and
$B_{Z,Z'} \supseteq Z'$. Let $W_Z$ be the intersection of $V_Z$, $U_Z$ and the finitely many
sets $A_{Z,Z'}$. It is open and contains $z_Z$.

*(c) If $w \in W_Z$ and $D$ is a minimal closed set contained in $\overline{\{w\}}$, then
$D \in N(Z)$, and $D$ is not apart from $Z$.* Since $w \in V_Z$, we have
$D \subseteq \overline{\{w\}} \subseteq \overline{V_Z}$, so $D \in N(Z)$. If $D$ were apart
from $Z$, then the open set $B_{Z,D}$ would meet $\overline{\{w\}}$ and so contain $w$, while
$w \in W_Z \subseteq A_{Z,D}$, which is disjoint from $B_{Z,D}$.

*The sets $W_Z$ cover $X$.* Let $x \in X$. By (a) there is a minimal closed set
$Z \subseteq \overline{\{x\}}$. The open set $W_Z$ contains the point $z_Z$ of
$\overline{\{x\}}$, so it contains $x$.

*The family of the sets $W_Z$ is locally finite.* Let $x \in X$, and choose $Z_0$ with
$x \in W_{Z_0}$. Suppose that $W_Z$ meets $W_{Z_0}$ in a point $w$, and by (a) let $D$ be a
minimal closed set contained in $\overline{\{w\}}$. By (c), $D \in N(Z_0)$, and $D$ is not
apart from $Z$. So every open set containing $z_Z$ meets $V_D$: otherwise it and $V_D$,
which contain $Z$ and $D$ respectively, would be disjoint. So $z_Z \in \overline{V_D}$, hence
$Z = \overline{\{z_Z\}} \subseteq \overline{V_D}$, that is, $Z \in N(D)$. Therefore every $Z$
such that $W_Z$ meets $W_{Z_0}$ belongs to the finite set $\bigcup_{D \in N(Z_0)} N(D)$.

Since $W_Z \subseteq U_Z \in \mathcal{U}$, the sets $W_Z$ form a locally finite open cover of $X$
refining $\mathcal{U}$. $\blacksquare$
