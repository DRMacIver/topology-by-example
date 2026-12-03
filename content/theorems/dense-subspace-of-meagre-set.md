---
name: Dense subspaces contained in meagre sets
kind: general
status: lean
lean: TopologyByExample.BernsteinMeagreReservoir.meagre_univ_of_dense_subset
---
## Statement

Let $S$ be a dense subspace of a topological space $X$. If $S$ is contained in a meagre subset of $X$, then $S$ is meagre in itself.

## Proof

Because $S$ is contained in a meagre subset of $X$, there is a sequence $(F_n)_{n \in \mathbb{N}}$ of closed nowhere dense subsets of $X$ with $S \subseteq \bigcup_{n \in \mathbb{N}} F_n$ (replacing each nowhere dense set in a countable cover by its closure).

For each $n \in \mathbb{N}$, the set $S \cap F_n$ is closed in $S$. Suppose $S \cap F_n$ had nonempty interior in $S$. Then there would be an open subset $U \subseteq X$ with $\emptyset \ne S \cap U \subseteq F_n$. Since $U$ is nonempty and open in $X$ while $F_n$ is closed and nowhere dense in $X$, the set $U \setminus F_n$ is nonempty and open in $X$. Density of $S$ in $X$ then gives a point in $S \cap (U \setminus F_n)$, contradicting $S \cap U \subseteq F_n$. Thus each $S \cap F_n$ is closed with empty interior — hence nowhere dense — in $S$. Since $S = \bigcup_{n \in \mathbb{N}} (S \cap F_n)$, the space $S$ is meagre in itself. $\blacksquare$
