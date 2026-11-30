---
value: true
status: lean
lean: TopologyByExample.LongCircle.locallyConnectedSpace
---
The open long ray $M$ is locally connected, since
[a densely ordered conditionally complete linear order is locally connected](../../theorems/dense-complete-order-locally-connected.md).
By the theorem that
[the one-point compactification of a locally connected space is locally connected if the new point has connected neighbourhoods](../../theorems/one-point-compactification-locally-connected-criterion.md),
it remains to show that each basic neighbourhood $N(a, b)$ of $\infty$ is connected.

The rays $A = \{x \in M : x < a\}$ and $B = \{x \in M : x > b\}$ are connected, as intervals of a
densely ordered conditionally complete linear order, and so are their images in $M^*$. The point
$\infty$ lies in the closure of each of them: a basic neighbourhood $N(a', b')$ contains the points of
$M$ below $\min(a, a')$, of which there are some in $A$, since $M$ has no least element, and the points
above $\max(b, b')$, of which there are some in $B$, since $M$ has no greatest element. A set lying
between a connected set and its closure is connected, so $A \cup \{\infty\}$ and $B \cup \{\infty\}$
are connected. Their union $N(a, b)$ is connected, since they share the point $\infty$.
$\blacksquare$
