---
name: Four-point circles as retracts
order: 1
status: lean
lean: TopologyByExample.ScottCircles.circle_retract
---
## Statement

For every $n$ the points $x_n,y_n,p,b_n$ form a retract homeomorphic
to the [pseudocircle](../../pseudocircle/index.md).

## Proof

Map the two lower points of the pseudocircle to $x_n,y_n$ and the two
upper points to $p,b_n$. This is continuous since the inverse image of
any open set is an upper set.

Define the reverse map by sending $x_m$ for $m\le n$ to the first
lower point and $y_m$ for $m\le n$ to the second. Send $b_n$ to
the upper point corresponding to $b_n$ and every remaining point to
the upper point corresponding to $p$. This map preserves the order,
so inverse images of open sets are upper sets. Moreover, if such an
inverse image contains $p$, it contains both chains above level $n$.
Thus the reverse map is continuous. It is a left inverse, proving
both the embedding and the retraction. $\blacksquare$
