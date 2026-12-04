---
name: 'Scattered product of $[0, 1]$ and $\omega_1$ with two top points'
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.ScatteredOmegaOneDoubleTop
  module: TopologyByExample.Spaces.ScatteredOmegaOneInterval
forms:
  subject: 'the scattered product of $[0, 1]$ and $\omega_1$ with two top points'
---
## Definition

Let $B = I \times \omega_1$ be the [scattered product of $[0, 1]$ and $\omega_1$](../scattered-omega-one-interval/index.md), where $I = [0, 1]$ carries the Euclidean topology. The **scattered product of $[0, 1]$ and $\omega_1$ with two top points** is the disjoint union $X = B \sqcup \{\infty_0, \infty_1\}$ (identifying $B$ with its image in $X$), with the topology in which a subset $U \subseteq X$ is open if and only if:

1. $U \cap B$ is open in $B$; and
2. for each $i \in \{0, 1\}$, if $\infty_i \in U$ then there is a Euclidean open neighbourhood $V \subseteq I$ of $0$ such that $V \times \omega_1 \subseteq U$.

This family is a topology on $X$: the whole space $X$ satisfies both conditions (taking $V = I$); the intersection of two open sets satisfies (1) because $B$ is a topological space and satisfies (2) by intersecting the Euclidean open neighbourhoods of $0$ in $I$; and any union of open sets satisfies both conditions because a witness for a member containing $\infty_i$ is a witness for the union.

We write $\pi : X \to I$ for the map given by $\pi(t, \alpha) = t$ on $B$ and $\pi(\infty_0) = \pi(\infty_1) = 0$. For any Euclidean open subset $W \subseteq I$, the preimage $\pi^{-1}(W)$ intersects $B$ in $W \times \omega_1$, which is open in $B$, and contains $\infty_i$ only when $0 \in W$, in which case $W$ itself satisfies condition (2). Hence $\pi$ is continuous. The inclusion $\iota : B \hookrightarrow X$ is also continuous by condition (1).

## Description

The scattered product of $[0, 1]$ and $\omega_1$ with two top points is [connected](connected.md), [scattered](scattered.md) and [countably compact](countably-compact.md), yet [not normal](normal.md), [not strongly connected](strongly-connected.md) and [not biconnected](biconnected.md). Since [scattered spaces are T₀](../../theorems/scattered-implies-t0.md), it is T₀; since [scattered T₁ spaces are totally disconnected](../../theorems/scattered-t1-implies-totally-disconnected.md) and $X$ is connected with more than one point, it is not T₁. Since [path-connected scattered spaces are strongly connected](../../theorems/path-connected-scattered-implies-strongly-connected.md) and [connected locally connected scattered spaces are strongly connected](../../theorems/connected-locally-connected-scattered-implies-strongly-connected.md), it is neither path connected nor locally connected. Since [countably compact spaces are countably paracompact](../../theorems/countably-compact-implies-countably-paracompact.md) and [countably paracompact spaces are countably metacompact](../../theorems/countably-paracompact-implies-countably-metacompact.md), it is countably metacompact.
