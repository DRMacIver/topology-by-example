---
name: 'A dense row of bridges makes every map to a Hausdorff space constant'
kind: general
concerns:
  properties: [strongly-connected, t2]
status: lean
lean: TopologyByExample.LineBridges.Rows.constant
---
## Statement

Let $Y$ be [Hausdorff](../properties/t2.md). For each $i\in I$ and $n\in\mathbb N$ take
an open embedding $a_{in}\colon\mathbb R\to Y$. Require the marks
$p_{in}=a_{in}(0)$ to be distinct over all pairs $(i,n)$.

Keep $Y$ open and adjoin a point $b_{in}$ for each mark, with basic
neighbourhoods
$$
\{b_{in}\}\cup a_{in}((-\epsilon,0))
             \cup a_{i,n+1}((0,\epsilon))
\qquad(\epsilon>0).
$$
We call $b_{in}$ a *bridge* between $p_{in}$ and $p_{i,n+1}$.

If one row $\{p_{in}:n\in\mathbb N\}$ is dense in $Y$, every
continuous map from the enlarged space to a Hausdorff space is
constant.

## Proof

Each neighbourhood of $b_{in}$ meets every neighbourhood of
$p_{in}$ and every neighbourhood of $p_{i,n+1}$. A continuous
map to a Hausdorff space takes equal values on these three
points. Starting with the first mark and proceeding along a
dense row gives one value on a dense subset of $Y$. The fibre
of that value is closed, so it contains $Y$. Every bridge
shares the value at its first endpoint. $\blacksquare$

In particular the enlarged space is
[strongly connected](../properties/strongly-connected.md).
