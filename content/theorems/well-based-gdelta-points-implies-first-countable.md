---
name: 'Well-based spaces with $G_\delta$ points are first countable'
kind: implication
hypotheses: [gdelta-points, well-based]
conclusion: first-countable
status: lean
lean: TopologyByExample.SatD.wellBased_gdeltaPoints_firstCountable
---
## Statement

Every [well-based](../properties/well-based.md) space with [$G_\delta$ points](../properties/gdelta-points.md) is [first countable](../properties/first-countable.md).

## Proof

Fix a point $x$. Let $(B_i)_{i\in I}$ be a neighbourhood base at $x$ indexed by a well-ordered set, with $B_j\subseteq B_i$ whenever $i\le j$. Write $\{x\}=\bigcap_{n}O_n$ with each $O_n$ open, and choose $i_n\in I$ with $B_{i_n}\subseteq O_n$.

*Case 1: some $k\in I$ has $i_n\le k$ for all $n$.* Then $B_k\subseteq B_{i_n}\subseteq O_n$ for every $n$, so $B_k\subseteq\{x\}$. Thus $\{x\}$ is a neighbourhood of $x$, and it is a countable neighbourhood base.

*Case 2: the sequence $(i_n)$ is unbounded.* Then for every $j\in I$ there is $n$ with $j<i_n$. Given a neighbourhood $V$ of $x$, choose $j$ with $B_j\subseteq V$ and $n$ with $j<i_n$. Then $B_{i_n}\subseteq B_j\subseteq V$. So $\{B_{i_n}:n\in\mathbb N\}$ is a countable neighbourhood base at $x$.

Hence every point has a countable neighbourhood base. $\blacksquare$
