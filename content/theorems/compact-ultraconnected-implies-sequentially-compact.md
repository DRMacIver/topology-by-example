---
name: Compact ultraconnected spaces are sequentially compact
kind: implication
hypotheses: [compact, ultraconnected]
conclusion: sequentially-compact
status: lean
lean: TopologyByExample.seqCompactSpace_of_compactSpace_of_ultraconnectedSpace
cross_ids:
  pi-base: [T000013, T000038, T000040, T000087, T000187, T000250, T000295, T000343, T000439, T000556, T000600, T000767]
---
## Statement

Every [compact](../properties/compact.md) [ultraconnected](../properties/ultraconnected.md) space is
[sequentially compact](../properties/sequentially-compact.md).

## Proof

Let $X$ be compact and ultraconnected, and let $(x_n)$ be a sequence in $X$; in
particular $X$ is nonempty. We show that some point $m \in X$ lies in
$\overline{\{x\}}$ for every $x \in X$, and deduce that $(x_n)$ converges to $m$.

*Claim 1: there is a minimal nonempty closed set.* Order the nonempty closed
subsets of $X$ by inclusion. Every chain $\mathcal{K}$ of them has a lower bound
among them: $X$ if $\mathcal{K}$ is empty, and otherwise $\bigcap \mathcal{K}$. This
intersection is closed. It is nonempty: the intersection of finitely many members
of the chain is the smallest of them, which is nonempty, so $\mathcal{K}$ is a
family of closed sets with the finite intersection property, and its intersection
is nonempty since $X$ is compact. By Zorn's lemma there is a minimal nonempty
closed set $V$.

*Claim 2: every point $m \in V$ lies in the closure of every point.* Let $x \in X$
and choose $z \in \overline{\{x\}} \cap \overline{\{m\}}$. Since $V$ is closed and
contains $m$, $z \in \overline{\{m\}} \subseteq V$. So $\overline{\{x\}} \cap V$ is
a nonempty closed subset of $V$, and by minimality it is $V$. Hence
$m \in \overline{\{x\}}$.

Choose $m \in V$. A point $m$ lies in $\overline{\{x_n\}}$ exactly when every open
set containing $m$ contains $x_n$. So every neighbourhood of $m$ contains every term
of the sequence, and $(x_n)$ converges to $m$; it is its own convergent
subsequence. $\blacksquare$
