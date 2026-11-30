---
value: false
status: lean
lean: TopologyByExample.DeletedSequenceOfIntervals.not_locallyConnectedSpace
---
We show that the neighbourhood $\mathbb{R} \setminus A$ of $0$ contains no connected open set
containing $0$. Then $0$ has no neighbourhood base of connected open sets, so the space is not
locally connected.

Let $V \subseteq \mathbb{R} \setminus A$ be open with $0 \in V$. Since $0$ lies in the closure of $(0, \infty)$, as shown in the proof that
the space is [connected](connected.md), $V$ contains a point $p > 0$. Choose $n \ge 1$ with
$\frac{1}{2n} < p$. Then $\frac{1}{2n} \notin V$, since $\frac{1}{2n} \in A$. The sets
$V \cap (-\infty, \frac{1}{2n})$ and $V \cap (\frac{1}{2n}, \infty)$ are open, since Euclidean
open sets are open; they are disjoint, they cover $V$, and they contain $0$ and $p$ respectively.
So $V$ is not connected. $\blacksquare$
