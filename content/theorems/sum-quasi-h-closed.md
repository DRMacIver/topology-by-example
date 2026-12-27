---
name: A disjoint sum is quasi-H-closed iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: quasi-h-closed
status: lean
lean: TopologyByExample.QuasiHClosedSpace.sum_iff
---
## Statement

The disjoint sum $X\sqcup Y$ is [quasi-H-closed](../properties/quasi-h-closed.md) if and only if both $X$ and $Y$ are quasi-H-closed.

## Proof

*From the summands to the sum.* Restrict an open cover of $X\sqcup Y$ to each summand.
In each restriction choose a finite subfamily whose closures cover the summand.
Take the corresponding original cover members from both selections.
Their closures in the sum contain the closures of the restrictions, and the combined selection is finite.

*From the sum to the summands.* If $X$ is empty, the empty subfamily suffices.
Otherwise $X$ is a [continuous image](quasi-h-closed-continuous-images.md) of the sum
by the retraction sending $Y$ to a fixed point of $X$.
Exchanging the roles of $X$ and $Y$ gives the same for $Y$. $\blacksquare$
