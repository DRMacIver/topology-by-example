---
name: A disjoint sum is countably metacompact iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: countably-metacompact
status: lean
lean: TopologyByExample.countablyMetacompactSpace_sum_iff
---
## Statement

The disjoint sum $X \sqcup Y$ is
[countably metacompact](../properties/countably-metacompact.md) if and only if
both $X$ and $Y$ are countably metacompact.

## Proof

*If both summands are countably metacompact.* Restrict a countable open cover
of $X \sqcup Y$ to each summand and choose point-finite open refinements there.
The summands are open, so every member of the combined refinement is open in the sum.
This refinement covers the sum and refines the original cover. Each point belongs to only
one summand and therefore to finitely many members of this refinement.

*If the sum is countably metacompact.* Each summand is closed in the sum. Countable metacompactness is
inherited by closed subspaces: extend a countable open cover of a closed
subspace to ambient open sets, add its open complement, take a point-finite
open refinement, restrict it to the subspace, and discard empty traces. $\blacksquare$
