---
name: A cover by two closed totally disconnected sets
status: lean
lean: TopologyByExample.Tangora.closed_totallyDisconnected_cover
order: 20
---
## Statement

The complements $\mathbb{R} \setminus A$ and $\mathbb{R} \setminus B$ are closed, totally disconnected, and together cover the space.

## Proof

Because $A$ and $B$ are disjoint and open in Tangora's topology, their complements $\mathbb{R} \setminus A$ and $\mathbb{R} \setminus B$ are closed in Tangora's topology and cover $\mathbb{R}$.

To see that $\mathbb{R} \setminus A$ is totally disconnected, let $S \subseteq \mathbb{R} \setminus A$ contain two distinct points $x < y$. Since $A$ is dense in the Euclidean topology, there is $a \in A$ with $x < a < y$. The Euclidean open rays $\{t \in \mathbb{R} : t < a\}$ and $\{t \in \mathbb{R} : t > a\}$ are open in Tangora's topology, disjoint, cover $\mathbb{R} \setminus A$, and separate $x$ from $y$, so $S$ is not connected. Thus every connected subset of $\mathbb{R} \setminus A$ has at most one point. Replacing $A$ with $B$, which is likewise dense in the Euclidean topology, gives the same for $\mathbb{R} \setminus B$. $\blacksquare$
