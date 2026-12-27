---
property: menger
value: false
when: [t1, nonhomogeneous]
status: lean
lean: TopologyByExample.OrbitRepetition.not_menger
lean_proof: 'TopologyByExample.OrbitRepetition.not_menger h_nonhomogeneous'
---
Fix $a\in X$. For each $n$ take the open cover formed by
$$
 U_F=\{x\in R(X):x_i\ne a\text{ for all }i\in F\},
 \qquad F\subseteq\mathbb N,\quad |F|=n+1.
$$
These sets are open by $T_1$. Each repetition visits another orbit
infinitely often and hence belongs to some $U_F$ in this cover.

For any finite selections from these covers, let $S_n$ be the finite
union of the index sets $F$ selected at stage $n$. Choose distinct
$j_k$ successively outside $S_0\cup\cdots\cup S_k$. Place the entries of
[a repetition](nonempty.md) at $j_0,j_1,\ldots$ and put $a$ elsewhere.
The new tuple still belongs to $R(X)$. On $S_n$ at most the $n$
positions $j_k$ with $k<n$ can differ from $a$. Thus every selected set
misses this tuple, contradicting the [Menger property](../../../properties/menger.md). $\blacksquare$
