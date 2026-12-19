---
name: Countable closed partitions when all closed subspaces are Baire
kind: general
concerns:
  properties: [locally-connected, baire, connected, sigma-connected]
status: lean
lean: TopologyByExample.BaireClosedPartitions.sigma
---
## Statement

Let $X$ be [connected](../properties/connected.md) and
[locally connected](../properties/locally-connected.md).
If every closed subspace of $X$ is a [Baire space](../properties/baire.md),
then $X$ is [σ-connected](../properties/sigma-connected.md).

## Proof

Let $(F_n)_{n\in\mathbb N}$ be a partition of $X$ into closed sets,
allowing empty parts. We first show that every part is open, using
only local connectedness and the hypothesis on closed subspaces.

Consider the closed set
$$
R=X\setminus\bigcup_{n\in\mathbb N}\operatorname{int} F_n.
$$
Suppose $R$ is nonempty. The closed sets $R\cap F_n$ cover the Baire
space $R$, so some $R\cap F_i$ has nonempty interior in $R$.
Otherwise their complements would be dense open sets in $R$ with
empty intersection.

Take $x$ in that relative interior. By local connectedness there is a
connected open neighbourhood $U$ of $x$ with $U\cap R\subseteq F_i$.
For $j\ne i$ every point of $U\cap F_j$ lies outside $R$, hence in
the interior of its own part. Thus $U\cap F_j$ is both open and closed
in $U$. It misses $x$, so connectedness of $U$ makes it empty.

It follows that $U\subseteq F_i$, contrary to $x\in R$. Hence $R$ is
empty and all parts are clopen. Since $X$ is connected, at most one
part is nonempty. $\blacksquare$
