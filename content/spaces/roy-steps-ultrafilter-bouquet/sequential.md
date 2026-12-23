---
value: false
status: lean
lean: TopologyByExample.RoyUltraBouquet.not_sequentialSpace
---
Fix a point $x\ne b$ of $X$, and let $A=\{c_n(x):n\in\mathbb N\}$. Every neighbourhood of $p$ contains a whole copy of $X$. So $p\in\overline A\setminus A$, and $A$ is not closed. We show that $A$ is sequentially closed.

For $S\subseteq\mathbb N$ let $A_S=\{c_n(x):n\in S\}$. If $S\notin\mathcal U$, then $A_S$ is closed. Indeed, its complement contains the copies with index in $\mathbb N\setminus S\in\mathcal U$, and it misses at most one point of each other copy.

Let $z_k=c_{n_k}(x)$ be a sequence in $A$ that converges to a point $z\in Y$. If the set $\{n_k:k\in\mathbb N\}$ is finite, put $S=\{n_k:k\in\mathbb N\}$. Then $S\notin\mathcal U$. If it is infinite, split it into two disjoint infinite sets. They do not both belong to $\mathcal U$, and we let $S$ be one that does not. In both cases $z_k\in A_S$ for infinitely many $k$. Since $A_S$ is closed, $z\in A_S\subseteq A$. $\blacksquare$
