---
name: Split uniform rim bouquet
arity: 1
lean: TopologyByExample.SeqTreeBouquet.Rich {arg1}
notation: 'U_r({arg1})'
phrase: the split uniform rim bouquet over {arg1}
---
## Definition

Let $Y$ be the [Baire sequentially discrete uniform bridge tree](../spaces/seq-uniform-bridge-tree-baire/index.md), and let $P$ be the set of the global apexes $a_i$, for $i\in I=\omega_1\times\mathbb N$, of the tree from which it is formed. Every subset of $P$ is closed. Fix $p\in P$. The **split uniform rim bouquet** over a space $X$ has the underlying set
$$
X\sqcup(P\setminus\{p\})\sqcup\bigl(X\times(Y\setminus P)\bigr).
$$
For $x\in X$ let $c_x$ be the map of $Y$ into this set with $c_x(p)=x$, with $c_x(q)=q$ for the other points $q\in P$, and with $c_x(y)=(x,y)$ for $y\notin P$. So the copies of $Y$ meet $X$ in one point each and share the points of $P\setminus\{p\}$.

Give the bouquet the following neighbourhoods, with $U$ open in $Y$ and $V$ open in $X$.

- At $(x,y)$ take $\{x\}\times U$ for $y\in U\subseteq Y\setminus P$.
- At $x\in X$ take $V\cup(V\times(U\setminus P))$ for $x\in V$ and $U\cap P=\{p\}$.
- At $q\in P\setminus\{p\}$ take $\{q\}\cup(X\times(U\setminus P))$ for $U\cap P=\{q\}$.

These sets form the neighbourhood bases of a topology, because every subset of $P$ is closed in $Y$.
