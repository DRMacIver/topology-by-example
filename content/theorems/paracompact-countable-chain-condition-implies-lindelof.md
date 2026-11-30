---
name: Paracompact spaces satisfying the countable chain condition are Lindelöf
kind: implication
hypotheses: [paracompact, countable-chain-condition]
conclusion: lindelof
status: lean
lean: TopologyByExample.lindelofSpace_of_paracompactSpace_of_ccc
cross_ids:
  pi-base: [T000129, T000640, T000653]
---
## Statement

Every [paracompact](../properties/paracompact.md) space satisfying the
[countable chain condition](../properties/countable-chain-condition.md) is
[Lindelöf](../properties/lindelof.md).

## Proof

Let $X$ be paracompact and satisfy the countable chain condition. We show first
that a locally finite family $\mathcal{V}$ of open subsets of $X$ has only
countably many nonempty members, and then deduce that $X$ is Lindelöf.

*Countably many nonempty members.* Call an open set $W$ *small* if it is
nonempty and meets only finitely many members of $\mathcal{V}$. Families of
pairwise disjoint small sets, ordered by inclusion, have the property that the
union of a chain of them is again such a family (two members of the union lie in
a common family of the chain, so they are disjoint). By Zorn's lemma there is a
maximal family $\mathcal{D}$ of pairwise disjoint small sets. By the countable
chain condition $\mathcal{D}$ is countable, and each of its members meets only
finitely many members of $\mathcal{V}$, so only countably many members of
$\mathcal{V}$ meet some member of $\mathcal{D}$.

We show that every nonempty $V \in \mathcal{V}$ meets a member of $\mathcal{D}$.
Choose $x \in V$ and a neighbourhood $N$ of $x$ meeting only finitely many
members of $\mathcal{V}$, and let $W = V \cap \operatorname{int} N$. It is open,
it contains $x$, and it meets only finitely many members of $\mathcal{V}$, since
it lies in $N$; so $W$ is small. If $V$ met no member of $\mathcal{D}$, neither
would $W \subseteq V$; then $W \notin \mathcal{D}$, as $W$ is nonempty and
disjoint from every member of $\mathcal{D}$, and $\mathcal{D} \cup \{W\}$ would
be a larger family of pairwise disjoint small sets, contradicting maximality.
So the nonempty members of $\mathcal{V}$ are among the countably many that meet
a member of $\mathcal{D}$.

*Lindelöf.* Let $\mathcal{U}$ be an open cover of $X$, and let $\mathcal{V}$ be
a locally finite open refinement of it covering $X$. By the first part only
countably many members of $\mathcal{V}$ are nonempty, and they cover $X$. For
each of them choose a member of $\mathcal{U}$ containing it. The countably many
members of $\mathcal{U}$ so chosen cover $X$. $\blacksquare$
