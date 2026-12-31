---
name: 'Completely normal weakly $\sigma$-discrete spaces are $\Delta$-spaces'
kind: implication
hypotheses: [completely-normal, weakly-sigma-discrete]
conclusion: delta-set-space
status: lean
lean: TopologyByExample.WeaklySigmaDiscreteSpace.delta
lean_proof: "@TopologyByExample.WeaklySigmaDiscreteSpace.delta X t h1 h2"
---
## Statement

Every [completely normal](../properties/completely-normal.md)
[weakly $\sigma$-discrete](../properties/weakly-sigma-discrete.md)
space is a [$\Delta$-space](../properties/delta-set-space.md).

## Proof

Write $X=\bigcup_i D_i$ with each $D_i$ discrete and each
$F_i=\bigcup_{k<i}D_k$ closed. Let $(H_n)$ be a decreasing sequence
of subsets of $X$ with empty intersection. For each $x$ choose
$f(x)$ with $x\notin H_{f(x)}$.

In a fixed layer $D_i$, partition the points by their labels $f(x)$.
For each $j$, the set of points labelled $j$ and the rest of the
layer are separated, since $D_i$ is discrete. By complete normality
take disjoint open sets $U_j,V_j$ containing these two parts,
respectively. Put
$$
W_{ij}=\left(U_j\cap\bigcap_{k<j}V_k\right)\setminus F_i.
$$
For this $i$, the $W_{ij}$ are pairwise disjoint open sets, and
$W_{ij}$ contains every point of $D_i\setminus F_i$ labelled $j$.

Each $x$ lies in only finitely many of the $W_{ij}$, since for
$x\in D_r$ all indices $i>r$ are excluded. Therefore
$G_n=\bigcup_{i,\,j>n}W_{ij}$ are open sets with empty intersection.
If $x\in H_n$, then $f(x)>n$ and for the first layer $D_i$
containing $x$ we have $x\in W_{i,f(x)}\subseteq G_n$.
Thus $G_n$ are the required open expansions. $\blacksquare$
