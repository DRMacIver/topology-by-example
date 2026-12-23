---
name: Complete norm-shell bouquet
arity: 1
lean: TopologyByExample.ShellBouquet.Baire {arg1}
notation: 'N_c({arg1})'
phrase: the complete norm-shell bouquet over {arg1}
---
## Definition

Let $Y$ be the [norm-shell dispersion extension of the sequence-split complete Erdős space](../spaces/erdos-split-dispersion-baire/index.md). It has a [dispersion point](../spaces/erdos-split-dispersion-baire/has-dispersion-point.md) $a$. Fix a point $p\ne a$ and put $P=\{a,p\}$. The **complete norm-shell bouquet** over a space $X$ has the underlying set
$$
X\sqcup(P\setminus\{p\})\sqcup\bigl(X\times(Y\setminus P)\bigr).
$$
For $x\in X$ let $c_x$ be the map of $Y$ into this set with $c_x(p)=x$, with $c_x(q)=q$ for the other points $q\in P$, and with $c_x(y)=(x,y)$ for $y\notin P$. So the copies of $Y$ meet $X$ in one point each and share the points of $P\setminus\{p\}$.

Give the bouquet the following neighbourhoods, with $U$ open in $Y$ and $V$ open in $X$.

- At $(x,y)$ take $\{x\}\times U$ for $y\in U\subseteq Y\setminus P$.
- At $x\in X$ take $V\cup(V\times(U\setminus P))$ for $x\in V$ and $U\cap P=\{p\}$.
- At $q\in P\setminus\{p\}$ take $\{q\}\cup(X\times(U\setminus P))$ for $U\cap P=\{q\}$.

These sets form the neighbourhood bases of a topology, because every subset of $P$ is closed in $Y$.
