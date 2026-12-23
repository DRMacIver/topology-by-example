---
value: false
status: lean
lean: TopologyByExample.LayeredMoore.not_countablyParacompactSpace
---
Let $q_0,q_1,\dots$ enumerate a countable dense subset of $C$ without repetitions, and let $p_n=v(0,q_n)$. Every set of vertices on one level is closed. By the theorem on [tangled sequences](../../theorems/tangled-sequences-and-countable-paracompactness.md) it is enough to show the following. If $W_n$ is an open set that contains $p_n$ for every $n$, then there is a vertex all of whose neighbourhoods meet infinitely many $W_n$.

Choose $k_n$ with $U_{k_n}(p_n)\subseteq W_n$. For $m\in\mathbb N$ let $O_m$ be the set of all $y\in C$ for which there is $n\ge m$ such that $y\ne q_n$ and $y$ agrees with $q_n$ in the first $\max(m,k_n)$ bits. This set is open. It is dense, because the points $q_n$ with $n\ge m$ are dense in $C$, as $C$ has no isolated points, and changing a single late bit of $q_n$ gives points of $O_m$ as close to $q_n$ as desired. By the Baire category theorem there is $y\in\bigcap_m O_m$.

Consider a neighbourhood $U_l(v(1,y))$ and a number $N$. As $y\in O_{\max(N,l)}$, there is $n\ge N$ such that $y\neq q_n$ and $y$ agrees with $q_n$ in the first $l$ and in the first $k_n$ bits. So the edge point $d(0,q_n,y)$ lies in $U_{k_n}(v(0,q_n))\subseteq W_n$ and in $U_l(v(1,y))$. $\blacksquare$
