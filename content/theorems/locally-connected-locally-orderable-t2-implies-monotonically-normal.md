---
name: Locally connected locally orderable Hausdorff spaces are monotonically normal
kind: implication
hypotheses: [t2, locally-connected, locally-orderable]
conclusion: monotonically-normal
status: lean
lean: TopologyByExample.LocalOrderMonotone.monotone
---
## Statement

Every [Hausdorff](../properties/t2.md),
[locally connected](../properties/locally-connected.md),
[locally orderable](../properties/locally-orderable.md) space $X$ is
[monotonically normal](../properties/monotonically-normal.md).

## Proof

Fix a well-order of $X$. For $x\in U$ with $U$ open, choose a connected
open neighbourhood $W$ of $x$ inside $U$ and inside an orderable
neighbourhood of $x$. In the latter order $W$ is convex, so its induced
order gives its topology.

On each nonempty side of $x$ in $W$, mark the first point of that side
in the fixed well-order. Let $\mu(x,U)$ consist of $x$ and the points
strictly between $x$ and the mark on either side. This is open, including
when $x$ is an endpoint.

Suppose $z\in\mu(x,U)\cap\mu(y,V)$ but $x\notin V$ and $y\notin U$.
Let $p$ and $q$ be the marks on the sides containing $z$ in the two
charts. The closed interval from $x$ to $p$ is compact, since a connected
linearly ordered space is order complete. Hence this interval is closed
in $X$, and its interior in the chart, with both endpoints removed,
is open in $X$.

The interval from $y$ to $z$ in the second chart is connected, starts
outside the first closed interval, and ends strictly inside it. It must
meet an endpoint, which can only be $p$ since it lies in $V$. Thus $p$
lies strictly between $y$ and $q$ in the second chart. By the choice of
$q$, it precedes $p$ in the well-order. Interchanging the two charts
gives the reverse strict inequality. $\blacksquare$
