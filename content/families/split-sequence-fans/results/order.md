---
name: 'Order at most two'
order: 11
when: [separate]
status: lean
lean: TopologyByExample.SplitSequences.Data.order_two
---
## Statement

Suppose the patches are separate. Choose one tail per special
point and add just the singletons of the remaining points.
No point belongs to more than two members of the resulting family.

## Proof

The row tails are pairwise disjoint. So are the direction tails,
because in a cell shared by two directions the patches are disjoint.
Every added singleton misses all tails and all other singletons. $\blacksquare$
