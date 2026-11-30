---
value: true
status: lean
lean: TopologyByExample.StrongParallelLine.hereditarilyLindelofSpace
---
## Proof

Every cover of a subspace $T \subseteq X$ by open sets of $T$ consists of traces of open sets of
$X$, so it suffices to show that every family $\mathcal{U}$ of open sets of $X$ has a countable
subfamily with the same union.

For $U \in \mathcal{U}$ let $O_U$ be the union of the open sets $V$ of $D$ with $V \subseteq U$, and
$P_U$ the union of the open sets $V$ of $D$ with $V \cap B \subseteq U$; both are open in $D$, and
$O_U \subseteq U$, $P_U \cap B \subseteq U$. By the
[description of the neighbourhoods](results/neighbourhoods.md), every point of $U \cap A$ lies in
$O_U$ and every point of $U \cap B$ lies in $P_U$.

The [double arrow space](../double-arrow/index.md) is
[hereditarily Lindelöf](../double-arrow/hereditarily-lindelof.md), so there are countable
$\mathcal{V}_1, \mathcal{V}_2 \subseteq \mathcal{U}$ with
$\bigcup_{U \in \mathcal{V}_1} O_U = \bigcup_{U \in \mathcal{U}} O_U$ and
$\bigcup_{U \in \mathcal{V}_2} P_U = \bigcup_{U \in \mathcal{U}} P_U$. Let $p \in \bigcup \mathcal{U}$.
If $p \in A$, then $p \in O_U$ for some $U \in \mathcal{U}$, so $p \in O_V \subseteq V$ for some
$V \in \mathcal{V}_1$. If $p \in B$, then likewise $p \in P_V \cap B \subseteq V$ for some
$V \in \mathcal{V}_2$. So the countable family $\mathcal{V}_1 \cup \mathcal{V}_2$ has the same
union as $\mathcal{U}$. $\blacksquare$
