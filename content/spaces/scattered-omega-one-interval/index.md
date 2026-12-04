---
name: 'Scattered product of $[0, 1]$ and $\omega_1$'
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.ScatteredOmegaOneInterval
  module: TopologyByExample.Spaces.ScatteredOmegaOneInterval
forms:
  subject: 'the scattered product of $[0, 1]$ and $\omega_1$'
---
## Definition

Let $I = [0, 1]$ with the Euclidean topology and let $\omega_1$ be the set of countable ordinals. The **scattered product of $[0, 1]$ and $\omega_1$** is the set $X = I \times \omega_1$ with the topology in which a subset $U \subseteq X$ is open if and only if:

1. whenever $(t, \alpha) \in U$ and $\beta < \alpha$, then $(t, \beta) \in U$; and
2. whenever $(t, \alpha) \in U$ and $0 < \alpha$, there is an open neighbourhood $V \subseteq I$ of $t$ in the Euclidean topology such that $V \times \{\beta \in \omega_1 : \beta < \alpha\} \subseteq U$.

This family is a topology on $X$: the whole space $X$ satisfies both conditions (taking $V = I$); the intersection of two open sets satisfies (1) immediately and satisfies (2) by intersecting the two Euclidean open neighbourhoods in $I$; and any union of open sets satisfies both conditions because a witness for a member containing $(t, \alpha)$ is a witness for the union.

We write $\pi : X \to I$ for the first-coordinate projection $\pi(t, \alpha) = t$. For any open subset $W \subseteq I$ in the Euclidean topology, the preimage $\pi^{-1}(W) = W \times \omega_1$ satisfies both openness conditions (taking $V = W$), so $\pi$ is continuous.

## Description

The scattered product of $[0, 1]$ and $\omega_1$ is [normal](normal.md), [connected](connected.md), [scattered](scattered.md) and [countably compact](countably-compact.md), yet [not strongly connected](strongly-connected.md), [not completely normal](completely-normal.md) and [not biconnected](biconnected.md). Since [scattered spaces are T₀](../../theorems/scattered-implies-t0.md), it is T₀; since [scattered T₁ spaces are totally disconnected](../../theorems/scattered-t1-implies-totally-disconnected.md) and $X$ is connected with more than one point, it is not T₁. Since [path-connected scattered spaces are strongly connected](../../theorems/path-connected-scattered-implies-strongly-connected.md) and [connected locally connected scattered spaces are strongly connected](../../theorems/connected-locally-connected-scattered-implies-strongly-connected.md), it is neither path connected nor locally connected. Since [countably compact spaces are countably paracompact](../../theorems/countably-compact-implies-countably-paracompact.md) and [countably paracompact spaces are countably metacompact](../../theorems/countably-paracompact-implies-countably-metacompact.md), it is countably metacompact.
