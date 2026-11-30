---
name: The topology on $\mathbb{N}$ of the pairs $\{2k, 2k + 1\}$
status: lean
lean: TopologyByExample.nonempty_homeomorph_hjalmarEkdalTopology
order: 1
---
## Statement

Give $\mathbb{N}$ the topology whose open sets are the sets $V \subseteq \mathbb{N}$ such that, for
every $k$, if $2k \in V$ then $2k + 1 \in V$. Then $\mathbb{N}$ with this topology is homeomorphic
to $\mathbb{N} \times S$.

## Proof

These sets form a topology: the condition holds for $\emptyset$ and $\mathbb{N}$, and it is
preserved by arbitrary unions and by intersections, since it is a condition on each $k$
separately.

The map $h(k, b) = 2k + b$ is a bijection from $\mathbb{N} \times S$ to $\mathbb{N}$, with
$h(k, 0) = 2k$ and $h(k, 1) = 2k + 1$. A set $U \subseteq \mathbb{N} \times S$ is open exactly when
its trace on each pair $\{k\} \times S$ is open in $S$, since the pairs are open in the product
and the product topology on each of them is that of $S$; that is, exactly when
$(k, 0) \in U$ implies $(k, 1) \in U$ for every $k$. Applying $h$, this says that $2k \in h(U)$
implies $2k + 1 \in h(U)$ for every $k$. So $h$ carries the open sets of $\mathbb{N} \times S$
exactly onto the open sets of $\mathbb{N}$, and it is a homeomorphism. $\blacksquare$
