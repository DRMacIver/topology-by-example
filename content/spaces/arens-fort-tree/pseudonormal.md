---
value: false
status: lean
lean: TopologyByExample.BranchRows.not_pseudonormal
---
Identify the tips with the points of Cantor space $2^{\mathbb N}$ and
take a countable dense set $D$ in that topology. Both $D$ and the
remaining tips are closed in the tree, since the
[tips form a closed discrete set](closed-discrete-continuum.md).

Suppose disjoint open sets $U,V$ of the tree contain $D$ and the
remaining tips respectively. Let $T_n$ consist of the codes $x$ for
which $U$ contains a tail of $R_{x|n}$. This condition depends on only
the first $n$ bits, so $T_n$ is open in Cantor space. Then
$$
D=\bigcap_m\bigcup_{n\ge m} T_n.
$$
Indeed, each $x\in D$ belongs to every sufficiently late $T_n$. For
$x\notin D$, the set $V$ contains a tail of every sufficiently late
row on $x$, precluding a tail in $U$.

Thus $D$ is a dense $G_\delta$ in Cantor space. This is impossible
by the [Baire category argument](../../theorems/cantor-not-lambda.md)
since $D$ is countable and Cantor space has no isolated points. $\blacksquare$
