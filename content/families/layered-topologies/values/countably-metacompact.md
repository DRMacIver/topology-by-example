---
property: countably-metacompact
when: [exhausted]
value: false
status: lean
lean: TopologyByExample.Layered.value_not_countablyMetacompact
---
Let $(Q_n)$ be the increasing sequence of upper sets with union $P$, and let $t$ be the element such that each $Q_n$ omits some element below $t$. The sets
$O_n=\{x:\ell(x)\in Q_n\}$ form an increasing open cover of $X_\ell$. Suppose that it has a point-finite open refinement $\mathcal V$. Let $C_n$ be the complement of the union of the
members of $\mathcal V$ not contained in $O_n$. Then $C_n$ is closed. A point of $C_n$ lies in some member of $\mathcal V$, and this member is contained in $O_n$, so $C_n\subseteq O_n$. Each point $x$ lies in only finitely many members of $\mathcal V$, and each of these is contained in some $O_m$. As the sets $O_m$ increase, one $O_n$ contains all of them, and then $x\in C_n$. So the sets $C_n$
cover $X_\ell$.

The layer $X_t$ has the same subspace topology in $X_\ell$ as in $X$, since $U\cap X_{\ge t}\cap X_t=U\cap X_t$. It is countably compact, because $\ell$ is spread, and Tychonoff. So it is [pseudocompact](../../../theorems/countably-compact-implies-pseudocompact.md) and hence [a Baire space](../../../theorems/completely-regular-pseudocompact-implies-baire.md).
The closed sets $C_n\cap X_t$ cover the nonempty Baire space $X_t$, so one of them has nonempty interior in $X_t$. Therefore some $C_n$ contains $U\cap X_t$ for a nonempty open set $U$ of $X$. Choose $p\le t$ with $p\notin Q_n$. The set $U\cap X_p$ is nonempty, and its points lie in the closure of $U\cap X_t$, hence in $C_n\subseteq O_n$. This contradicts $p\notin Q_n$. $\blacksquare$
