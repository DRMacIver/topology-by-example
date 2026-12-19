---
value: true
status: lean
lean: TopologyByExample.TowerFan.kRothberger
---
Let $(\mathcal V_n)_{n\in\mathbb N}$ be a sequence of $k$-covers.
Put
$$
\mathcal U_n=\{I\setminus V:V\in\mathcal V_n,\ p\in V\}.
$$
Each member is [countable](weakly-locally-compact.md) and meets
every support in only finitely many points. For each $j\in I$
and finite $E\subseteq I$, the set $\{p\}\cup A_j\cup E$ is
compact, since any open set containing $p$ misses only finitely
many of its points. One member of $\mathcal V_n$ contains this
compact set. Thus some member of $\mathcal U_n$ misses $A_j\cup E$.

The [last condition on the omissions](index.md) gives an $i$
with $S_{i,n}\in\mathcal U_n$ for every $n$. Choose $V_n\in\mathcal V_n$
containing $p$ with $I\setminus V_n=S_{i,n}$. For any compact
$K$, there are a [support](results/compact-bound.md) $A_j$ and a
finite $E\subseteq I$ with $K\cap I\subseteq A_j\cup E$.
Some $S_{i,n}$ misses $A_j\cup E$ entirely, so $K\subseteq V_n$.
$\blacksquare$

In particular, the fan is [$k$-Menger](../../theorems/k-rothberger-implies-k-menger.md).
