---
value: false
status: lean
lean: TopologyByExample.PixleyRoyLine.not_countablyParacompactSpace
---
Let $q_0,q_1,\dots$ be an enumeration of $\mathbb Q$ without repetitions, and let $E_n=\{\{q_k\}:k\geq n\}$. This set is closed. Indeed,
let $G\notin E_n$ and suppose that $\{q_k\}\in[G,\mathbb R]$ with $k\geq n$. Then $G=\{q_k\}$, since $G$ is not empty, and this is a
contradiction. So $[G,\mathbb R]$ is disjoint from $E_n$. The sets $E_n$ decrease and have empty intersection.

Suppose that the space is countably paracompact. By the theorem on
[decreasing closed sets with empty intersection in a countably paracompact space](../../theorems/countably-paracompact-decreasing-closed-sets.md),
there are open sets $G_n\supseteq E_n$ with $\bigcap_n\overline{G_n}=\emptyset$. For $k\geq n$ choose $\delta_{n,k}$ with $0<\delta_{n,k}\leq1/(k+1)$ such that
$[\{q_k\},V]\subseteq G_n$, where $V$ is the interval $B_{n,k}=(q_k-\delta_{n,k},q_k+\delta_{n,k})$. For $n,m\in\mathbb N$ the open set
$$
W_{n,m}=\bigcup_{k\geq\max(n,m)}B_{n,k}
$$
contains all but finitely many rational numbers, so it is dense in $\mathbb R$. By the Baire category theorem there is
$x\in\bigcap_{n,m}W_{n,m}$.

We show that $\{x\}\in\overline{G_n}$ for all $n$, which is a contradiction. Let $V$ be an open set with
$x\in V$, and choose $m$ such that $(x-\frac1{m+1},x+\frac1{m+1})\subseteq V$. There is $k\geq\max(n,m)$ with
$x\in B_{n,k}$. Then $|x-q_k|<1/(k+1)\leq1/(m+1)$, so $\{x,q_k\}\in[\{x\},V]$. Also
$\{x,q_k\}\in[\{q_k\},B_{n,k}]\subseteq G_n$. $\blacksquare$
