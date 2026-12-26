---
name: Limits at locally constant marked coordinates
status: lean
lean: TopologyByExample.MarkedScottSum.limit_support
order: 11
---
## Statement

At a fixed depth $n$ write $f_i=f_{n,i}$ for the [leaf maps](leaves.md).
Let $K\subseteq C\times C^{\mathbb N}$ be a set of
[parameters](valid.md). Suppose that at $p=(x,d)\in K$ each coordinate
$f_i(x)$ or $d_i$ taking a marked value is locally constant on $K$.
If valid parameters $p_m=(x_m,d^m)\in K$ converge to $p$, then
$S=L_n(x)$ belongs to $P_A$ and every open neighbourhood of $S$
in $P_A$ contains some $S_m=L_n(x_m)$.

## Proof

*Isolation at the limit.* No $d_i$ is marked, since local constancy
would force the same marked value at $d^m_i$ for large $m$.
Fix $a\in A$. If $a=f_i(x)$ then $f_i(x_m)=a$ eventually. Choose $l$
with $d_i\notin[a]_l$. For large $m$ we have $d^m_i\notin[a]_l$,
so $S_m\cap[a]_l\subseteq\{a\}$ by validity. The same inclusion holds
for $S$, since any leaf of $S$ inside this open cylinder is the limit
of the corresponding leaves of the $S_m$.
If $a\notin S$, the [closed graph](closed-graph.md) gives a product
neighbourhood of $(x,a)$ missing the graph. Thus some cylinder about
$a$ misses $S$ and all sufficiently late $S_m$.

In each case, increasing the length to handle finitely many earlier
supports gives a single isolating cylinder for $a$ in
$S\cup\bigcup_m S_m$. In particular $S$ is allowed.

*Tail unions.* Pass to a subsequence with $x_m\in[x]_m$, using
convergence in Cantor space. For every $k$ put
$$
T_k=S\cup\bigcup_{m\ge k}S_m.
$$
This is a support at depth $n+1$. Use centre $x$, terms $x$ before
position $k$ and terms $x_m$ from position $k$ onwards. It is allowed
by the uniform isolation just proved. The sets $T_k$ decrease to $S$,
since the closed graph excludes any branch outside $S$ from all
sufficiently late supports. Thus their supremum in reverse inclusion
is $S$. A Scott open set containing $S$ contains some $T_k$, and then
also $S_k\subseteq T_k$. $\blacksquare$
