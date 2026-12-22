---
name: Hereditarily connected scattered spaces are Artinian
kind: implication
hypotheses: [hereditarily-connected, scattered]
conclusion: artinian
status: lean
lean: TopologyByExample.HereditarilyConnectedSpace.artinian_of_scattered
---
## Statement

Every [hereditarily connected](../properties/hereditarily-connected.md)
[scattered](../properties/scattered.md) space is [Artinian](../properties/artinian.md).

## Proof

By the [well-order description](hereditarily-connected-scattered-well-order.md),
the open sets are exactly the lower sets of a well-order. Take a nonempty
family of open sets. If every member is the whole space, it already has a
least member. Otherwise let $b$ be the least point missed by any member.
A member missing $b$ consists of precisely the points below $b$, and all
members contain these points. This gives a least member. $\blacksquare$
