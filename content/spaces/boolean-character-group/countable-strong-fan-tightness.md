---
value: false
status: lean
lean: TopologyByExample.BooleanCharacterGroup.not_strongFanTightness
---
Partition $\mathbb{N}$ into pairwise disjoint infinite sets $I_n$,
one for each $n\in\mathbb{N}$. Let
$$
A_n=\{p_i-p_j:i,j\in I_n,\ i\ne j\}.
$$
Each $A_n$ has zero in its closure. Indeed, for any finite $F\subseteq K$,
the projections $p_i$ with $i\in I_n$ have only finitely many possible
restrictions to $F$. Two distinct indices therefore give projections
whose difference vanishes on $F$, meeting the corresponding
[basic neighbourhood](index.md) of zero.

Choose $p_{i_n}-p_{j_n}\in A_n$ for each $n$. Let $z\in K$ be $1$ at
the coordinates $i_n$ and $0$ elsewhere. The disjointness of the sets
$I_n$ and the inequalities $i_n\ne j_n$ give $z(j_n)=0$ for every $n$.
Each chosen character takes value $1$ at $z$. Thus the neighbourhood
$\{g\in G:g(z)=0\}$ of zero misses them all. $\blacksquare$

In particular, $G$ is
[not first countable](../../theorems/first-countable-implies-countable-strong-fan-tightness.md).
