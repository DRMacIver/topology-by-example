---
value: true
status: lean
lean: TopologyByExample.SigmaPseudoArc.normalSpace
---
The pseudo-arc $P$ is [compact](../pseudo-arc/compact.md) and [metrizable](../pseudo-arc/metrizable.md), so the full power $P^{\mathbb{R}}$ is [compact](../../theorems/tychonoff.md) Hausdorff and therefore [normal](../../theorems/compact-t2-implies-normal.md). We show that any two disjoint closed subsets $A, B \subseteq \Sigma(\mathbb{R}, P)$ have disjoint closures in $P^{\mathbb{R}}$; disjoint open neighbourhoods of $\overline{A}$ and $\overline{B}$ in $P^{\mathbb{R}}$ then restrict to disjoint open neighbourhoods of $A$ and $B$ in $\Sigma(\mathbb{R}, P)$.

Suppose $p \in \overline{A} \cap \overline{B}$ in $P^{\mathbb{R}}$. Fixing a compatible metric on $P$, for every finite set $F \subseteq \mathbb{R}$ and every $n \in \mathbb{N}$ we may choose points $a_{F, n} \in A$ and $b_{F, n} \in B$ within distance $1 / (n + 1)$ of $p$ at every coordinate in $F$.

Set $J_0=\varnothing$. To form $J_{m+1}$, adjoin to $J_m$ the supports
of $a_{F,n}$ and $b_{F,n}$ for all finite $F\subseteq J_m$ and all
$n\in\mathbb N$. Each stage is countable, so $J=\bigcup_m J_m$ is
countable. Every finite $F\subseteq J$ lies in some $J_m$, so the
corresponding supports lie in $J$.

Direct the pairs $(F,n)$ with $F\subseteq J$ finite by inclusion on $F$
and the usual order on $n$. Both nets converge coordinatewise to
the point $p_J$ agreeing with $p$ on $J$ and equal to $e$ elsewhere.
Indeed, any coordinate in $J$ eventually belongs to $F$, and every
coordinate outside $J$ is constant. Since $p_J$ belongs to the
$\Sigma$-product, closedness gives $p_J\in A\cap B$, a contradiction. $\blacksquare$
