---
name: The partition topology of the pairs $\{2k, 2k + 1\}$
status: lean
lean: TopologyByExample.nonempty_homeomorph_oddEvenTopology
order: 1
---
## Statement

The space $\mathbb{N} \times \{0, 1\}$ is homeomorphic to $\mathbb{N}$ with the topology
whose open sets are the sets $V \subseteq \mathbb{N}$ such that, for every $k$, either
both of $2k$ and $2k + 1$ lie in $V$ or neither does.

## Proof

These sets form a topology: they are exactly the sets $q^{-1}(W)$ for
$W \subseteq \mathbb{N}$, where $q(n) = \lfloor n / 2 \rfloor$, and preimages commute
with unions and intersections. The map $h(k, b) = 2k + b$ is a bijection from
$\mathbb{N} \times \{0, 1\}$ to $\mathbb{N}$, with $q(h(k, b)) = k$. The open sets of
$\mathbb{N} \times \{0, 1\}$ are the sets $U \times \{0, 1\}$ with $U \subseteq \mathbb{N}$,
since $\{0, 1\}$ has only the open sets $\emptyset$ and $\{0, 1\}$. The image of
$U \times \{0, 1\}$ under $h$ is $q^{-1}(U)$, and every set $q^{-1}(W)$ is such an image.
So $h$ carries the open sets of one space exactly onto those of the other, and it is a
homeomorphism. $\blacksquare$
