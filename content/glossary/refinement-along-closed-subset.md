---
name: Refining a topology along a closed subset
aliases: [refined topology]
topics: [basics, separation]
summary: A finer topology on a space in which a closed subset gets a prescribed finer topology, and the other points keep their neighbourhoods.
---
## Definition

Let $K$ be a space, let $Y$ be a space, and let $j:Y\to K$ be a continuous injective map. Suppose that the image $E=j(Y)$ is closed and that $K\setminus E$ is dense in $K$. The **topology refined along** $j$ is the topology on the set $K$ whose open sets are the sets $U$ with the following two properties.

1. Every $x\in U$ has an open neighbourhood $V$ in $K$ with $V\setminus E\subseteq U$.
2. The set $j^{-1}(U)$ is open in $Y$.

## Neighbourhoods

The refined topology is finer than the topology of $K$. The two topologies have the following relation.

- A point $x\in K\setminus E$ has the same neighbourhoods in both topologies, because $K\setminus E$ is open in $K$.
- The neighbourhoods of a point $j(y)$ in the refined topology are the sets that contain $(V\setminus E)\cup j(W)$ for some neighbourhoods $V$ of $j(y)$ in $K$ and $W$ of $y$ in $Y$. To see this, let $V$ and $W$ be open. The set $(V\setminus E)\cup j(W\cap j^{-1}(V))$ is open in the refined topology and contains $j(y)$.
- The map $j$ is a closed embedding of $Y$ into $K$ with the refined topology. For if $W\subseteq Y$ is open, then $(K\setminus E)\cup j(W)$ is open in the refined topology.
- The set $K\setminus E$ is dense in the refined topology, since a set $(V\setminus E)\cup j(W)$ as above meets $K\setminus E$.
