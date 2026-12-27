---
name: A disjoint sum is almost Lindelöf iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: almost-lindelof
status: lean
lean: TopologyByExample.AlmostLindelofSpace.sum_iff
---
## Statement

The disjoint sum $X\sqcup Y$ is [almost Lindelöf](../properties/almost-lindelof.md) if and only if both $X$ and $Y$ are almost Lindelöf.

## Proof

*From the summands to the sum.* Restrict an open cover of $X\sqcup Y$ to each summand.
In each restriction choose a countable subfamily whose closures cover the summand.
Take the corresponding original cover members from both selections.
Their closures in the sum contain the closures of the restrictions, and the combined selection is countable.

*From the sum to the summands.* If $X$ is empty, the empty subfamily suffices.
Otherwise $X$ is a [continuous image](almost-lindelof-continuous-images.md) of the sum
by the retraction sending $Y$ to a fixed point of $X$.
Exchanging the roles of $X$ and $Y$ gives the same for $Y$. $\blacksquare$
