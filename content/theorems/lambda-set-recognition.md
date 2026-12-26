---
name: 'Recognising countable subfamilies and $\lambda$-sets'
kind: general
status: lean
lean: TopologyByExample.PsiPartitions.recognition_iff
---
## Statement

For a set $I$, there is a family $(A_i)_{i\in I}$ of subsets
of $\mathbb N$ such that for every countable $S\subseteq I$ some
$Z\subseteq\mathbb N$ satisfies
$$
i\in S\quad\Longleftrightarrow\quad A_i\cap Z\text{ is infinite}
$$
for all $i\in I$, if and only if the Cantor space contains a
[$\lambda$-set](psi-branches-pseudonormal.md) of cardinality $|I|$.

## Proof

*Sufficiency.* Index the points of such a $\lambda$-set by $I$.
Their [branch family](../families/psi-spaces/index.md) has a
[pseudonormal Ψ-space](psi-branches-pseudonormal.md). Therefore
every countable family of branches admits a
[partitioner](../families/psi-spaces/results/pseudonormality.md).
Since each branch trace is infinite, a partitioner meets the
selected traces infinitely and all others finitely.

*Necessity.* The $A_i$ are distinct, since the condition can single
out any one of them. Take $T=\{\chi_{A_i}:i\in I\}$. For countable
$S\subseteq I$ choose $Z$ as in the statement. Then
$$
\{\chi_{A_i}:i\in S\}=
\bigcap_m\bigcup_{\substack{k\in Z\\ k\ge m}}\{x\in T:x(k)=1\}.
$$
Thus every countable subset of $T$ is a relative $G_\delta$. $\blacksquare$
