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
of $X \sqcup Y$ to each summand and choose point-finite open refinements in $X$ and in $Y$.
Since both summands are open in $X \sqcup Y$, every member of the combined refinement is open in the sum.
This combined family covers $X \sqcup Y$ and refines the original cover; each point belongs to only
one summand and therefore to only finitely many members of the refinement.

*If the sum is countably metacompact.* Each summand is closed in $X \sqcup Y$, so both summands are countably metacompact because [closed subspaces of countably metacompact spaces are countably metacompact](closed-subspace-countably-metacompact.md). $\blacksquare$
