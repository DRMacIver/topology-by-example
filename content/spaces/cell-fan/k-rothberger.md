---
value: false
status: lean
lean: TopologyByExample.CellLadders.not_kRothberger
---
Partition $\mathbb N$ into infinite sets $N_n$ for $n\in\mathbb N$, and let $\mathcal U_n$ consist of the complements
of the [cells](index.md) $C_{k,i}$ with $k\in N_n$ and $i\le k$. We show that $\mathcal U_n$ is a $k$-cover. Every
$A_\alpha$ has at most one point in a cell, so the complement of a cell is open. It is not the whole space. Let $K$ be
compact. By the [description of the compact sets](results/compact-sets.md) there are finite $F\subseteq\omega_1$ and
$E\subseteq\mathbb N^3$ with $K\subseteq\{p\}\cup A(F)\cup E$. Choose $k\in N_n$ with $k\ge|F|$ such that $E\cap
B_k=\varnothing$. The set $A(F)$ meets at most $|F|$ of the $k+1$ cells $C_{k,0},\dots,C_{k,k}$, so $K$ is disjoint
from one of them.

Suppose that one member of each $\mathcal U_n$ is selected, say the complement of $C_{k_n,i_n}$. The numbers $k_n$ are
distinct, so there is a selector $g$ with $g(k_n)=i_n$ for all $n$. By condition 1 of the definition $g=g_\alpha$ for
some $\alpha$. The set $\{p\}\cup A_\alpha$ is compact, since every neighbourhood of $p$ contains all but finitely
many of its points. It contains the point $(k_n,i_n,h_\alpha(k_n))$ of $C_{k_n,i_n}$ for every $n$. So it is contained
in none of the selected sets. $\blacksquare$
