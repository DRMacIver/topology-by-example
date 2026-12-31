---
name: 'Limits of ordered tail products in a compact set form a compact subgroup'
kind: general
concerns:
  properties: [admits-topological-group-structure, t2, compact]
status: lean
lean: TopologyByExample.Alpha.Absorber.kernel
---
## Statement

Let $(R_n)_{n\in\mathbb N}$ be subsets of a
[Hausdorff](../properties/t2.md)
[topological group](../properties/admits-topological-group-structure.md)
$G$. Write $T_m$ for the set of all products
$$
x_1 x_2\cdots x_r,\qquad x_i\in R_{n_i},\qquad m\le n_1<\cdots<n_r,
$$
including the empty product $e$. If all these products lie in a fixed
[compact](../properties/compact.md) set $C$, then
$$
K=\bigcap_{m\in\mathbb N}\overline{T_m}
$$
is a compact subgroup of $G$.

## Proof

The set $K$ contains $e$ and is closed in $C$, hence compact. Suppose
$x,y\in K$ and $W$ is a neighbourhood of $xy$. Take neighbourhoods
$U,V$ of $x,y$ with $UV\subseteq W$. For any $m$ take $u\in T_m\cap U$.
In a representation of $u$ as above, all indices are smaller than some
$p\ge m$. Now take $v\in T_p\cap V$. Concatenating the two products
gives $uv\in T_m\cap W$, so $xy\in K$.

For $x\in K$, the set $xK$ is compact and hence closed. Given a
neighbourhood $W$ of $e$, cover $K$ by finitely many open sets $U$
with $U^{-1}U\subseteq W$. Such sets exist at each point by continuity
of $(a,b)\mapsto a^{-1}b$. Two terms $x^i,x^j$ with $0\le i<j$ of
the sequence of powers lie in the same $U$, so $x^{j-i}\in W\cap xK$.
Hence $e\in xK$ and $x^{-1}\in K$. $\blacksquare$
