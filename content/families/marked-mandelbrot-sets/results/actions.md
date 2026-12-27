---
name: 'Every countable group acts while fixing the ordinary part'
status: lean
lean: TopologyByExample.exists_injective_action_of_marked_frontier_subset
order: 15
when: [noncritical]
---
## Statement

For $z\ne0$ and any finite subset $S$ of $X=M_z$, every
countable group acts faithfully on $X$ by homeomorphisms fixing
$S\cup(X\cap M)$ pointwise.

## Proof

There is a [clopen Cantor neighbourhood](patches.md)
outside $M$. Apply the [action theorem](../../../theorems/cantor-patch-actions.md)
to that patch. The resulting homeomorphisms fix $S$ and everything
outside the patch, hence all points shared with $M$. $\blacksquare$
