---
name: Hereditarily connected scattered spaces are rigid
kind: implication
hypotheses: [hereditarily-connected, scattered]
conclusion: rigid
status: lean
lean: TopologyByExample.HereditarilyConnectedSpace.rigid_of_scattered
---
## Statement

Every [hereditarily connected](../properties/hereditarily-connected.md)
[scattered](../properties/scattered.md) space is [rigid](../properties/rigid.md).

## Proof

In the [well-order description](hereditarily-connected-scattered-well-order.md),
$x\leq y$ means that every open set containing $y$ contains $x$. A
homeomorphism therefore preserves the well-order.

If a homeomorphism moves any point, take the least point $x$ that it moves.
It cannot send $x$ to a smaller point, since that point is fixed. Its inverse
also fixes every point below $x$, so the inverse cannot send $x$ to a smaller
point either. This leaves only $x$ as the image of $x$, a contradiction.
$\blacksquare$
