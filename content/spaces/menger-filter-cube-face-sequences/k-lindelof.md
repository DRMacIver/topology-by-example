---
value: false
status: lean
lean: TopologyByExample.MengerFilterFaceSequences.not_kLindelof
---
The space $N$ is [$T_1$](../cantor-cube-face-sequences/t1.md). It is the union of
[an increasing sequence of compact sets](../cantor-cube-face-sequences/k-omega-1-space.md) $K_0\subseteq K_1\subseteq\cdots$, where
$K_m$ contains the point $z_{n,0}$ only if $n<m$, and a set is closed in $N$ if its intersection with each $K_m$ is closed in $K_m$.
So every subset of the infinite set $\{z_{n,0}:n\in\mathbb N\}$ is closed in $N$, because its intersections with the sets $K_m$ are
finite. Hence this set has no accumulation point, and $N$ is not countably compact.

It remains to show that $X$ has an uncountable compact subset. Then $\mathcal B(X,N)$ is
[not $k$-Lindelöf](../../theorems/bernstein-extension-uncountable-compact.md).

Let $\mathcal F$ be the filter used in the definition of $X$. Some member $A$ of the filter is disjoint from the interval $\{n\}$ for
arbitrarily large $n$, since $\mathcal F$ [has prescribed gaps](../../theorems/gap-filter-finite-selections.md). So
$\mathbb N\setminus A$ is infinite. The set of all $B$ with $A\subseteq B\subseteq\mathbb N$ is closed in $2^{\mathbb N}$ and hence
compact, and it is uncountable. All these sets $B$ belong to $\mathcal F$. The space $X$ contains $\mathcal F$ as a subspace, so
this set is an uncountable compact subset of $X$. $\blacksquare$
