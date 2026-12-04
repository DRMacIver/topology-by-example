---
name: Scattered double of the unit interval
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.ScatteredDoubleInterval
  module: TopologyByExample.Spaces.ScatteredDoubleInterval
forms:
  subject: the scattered double of the unit interval
---
## Definition

Let $I = [0, 1]$ carry the Euclidean topology. The **scattered double of the unit interval** is the set $X = I \times \{0, 1\}$ with the topology in which a subset $U \subseteq X$ is open if and only if whenever $(t, 1) \in U$, there is a Euclidean open neighbourhood $V \subseteq I$ of $t$ such that $V \times \{0\} \subseteq U$.

This family is a topology on $X$: the whole space $X$ is open (taking $V = I$); the intersection of two open sets is open by intersecting the Euclidean open neighbourhoods in $I$; and any union of open sets is open because a Euclidean open neighbourhood witnessing openness for a member containing $(t, 1)$ also witnesses it for the union.

We call $I \times \{0\}$ the *lower layer* and $I \times \{1\}$ the *upper layer*. Every singleton $\{(t, 0)\}$ in the lower layer is open, as it contains no point of the upper layer. Every subset $A \times \{1\}$ of the upper layer is closed: its complement $X \setminus (A \times \{1\})$ contains the entire lower layer $I \times \{0\}$, so taking $V = I$ shows that it is open. The first-coordinate projection $\pi : X \to I$, $\pi(t, i) = t$, is continuous: for any Euclidean open $W \subseteq I$, every $(t, 1) \in \pi^{-1}(W)$ satisfies $t \in W$ and $W \times \{0\} \subseteq \pi^{-1}(W)$.

## Description

The scattered double of the unit interval is [connected](connected.md) and [scattered](scattered.md), yet [not normal](normal.md), [not strongly connected](strongly-connected.md), [not biconnected](biconnected.md) and [not countably metacompact](countably-metacompact.md). Since [scattered spaces are T₀](../../theorems/scattered-implies-t0.md), it is T₀; since [scattered T₁ spaces are totally disconnected](../../theorems/scattered-t1-implies-totally-disconnected.md) and $X$ is connected with more than one point, it is not T₁. Since [path-connected scattered spaces are strongly connected](../../theorems/path-connected-scattered-implies-strongly-connected.md) and [connected locally connected scattered spaces are strongly connected](../../theorems/connected-locally-connected-scattered-implies-strongly-connected.md), it is neither path connected nor locally connected.
