---
name: 'Scattered product of $[0, 1]$ and $\omega_1$ with a natural tail'
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.ScatteredOmegaOneNatTail
  module: TopologyByExample.Spaces.ScatteredOmegaOneNatTail
forms:
  subject: 'the scattered product of $[0, 1]$ and $\omega_1$ with a natural tail'
---
## Definition

Let $B = I \times \omega_1$ be the [scattered product of $[0, 1]$ and $\omega_1$](../scattered-omega-one-interval/index.md), where $I = [0, 1]$ carries the Euclidean topology. The **scattered product of $[0, 1]$ and $\omega_1$ with a natural tail** is the disjoint union $X = B \sqcup \mathbb{N}$ (identifying $B$ and $\mathbb{N}$ with their images in $X$), with the topology in which a subset $U \subseteq X$ is open if and only if:

1. $U \cap B$ is open in $B$;
2. whenever $n \in U \cap \mathbb{N}$ and $m \le n$, then $m \in U$; and
3. whenever $n \in U \cap \mathbb{N}$, there is a Euclidean open neighbourhood $V \subseteq I$ of $0$ such that $V \times \omega_1 \subseteq U$.

This family is a topology on $X$: the whole space $X$ satisfies all three conditions (taking $V = I$); the intersection of two open sets satisfies (1) because $B$ is a topological space, satisfies (2) because downward-closed subsets of $\mathbb{N}$ are closed under intersections, and satisfies (3) by intersecting the two Euclidean open neighbourhoods of $0$ in $I$; and any union of open sets satisfies all three conditions because a witness for a member containing $n$ is a witness for the union.

We write $\iota : B \hookrightarrow X$ for the inclusion of $B$, and $\pi : X \to I$ for the map defined by $\pi(t, \alpha) = t$ on $B$ and $\pi(n) = 0$ on $\mathbb{N}$. For every open subset $W \subseteq B$, the image $\iota(W)$ is open in $X$ (it misses $\mathbb{N}$, so conditions (2) and (3) hold vacuously), and $\iota^{-1}(U) = U \cap B$ is open in $B$ for every open $U \subseteq X$; hence $\iota$ is an open embedding. For any Euclidean open subset $W \subseteq I$, the preimage $\pi^{-1}(W)$ intersects $B$ in $W \times \omega_1$, which is open in $B$, and meets $\mathbb{N}$ only when $0 \in W$, in which case $\mathbb{N} \subseteq \pi^{-1}(W)$ and $W$ itself satisfies condition (3); hence $\pi$ is continuous. For each $n \in \mathbb{N}$, the set $G_n = B \cup \{k \in \mathbb{N} : k \le n\}$ is open in $X$ (taking $V = I$ in condition (3)).

## Description

The scattered product of $[0, 1]$ and $\omega_1$ with a natural tail is [normal](normal.md), [connected](connected.md) and [scattered](scattered.md), yet [not completely normal](completely-normal.md), [not strongly connected](strongly-connected.md), [not biconnected](biconnected.md) and [not countably metacompact](countably-metacompact.md). Since [scattered spaces are T₀](../../theorems/scattered-implies-t0.md), it is T₀; since [scattered T₁ spaces are totally disconnected](../../theorems/scattered-t1-implies-totally-disconnected.md) and $X$ is connected with more than one point, it is not T₁. Since [path-connected scattered spaces are strongly connected](../../theorems/path-connected-scattered-implies-strongly-connected.md) and [connected locally connected scattered spaces are strongly connected](../../theorems/connected-locally-connected-scattered-implies-strongly-connected.md), it is neither path connected nor locally connected.
