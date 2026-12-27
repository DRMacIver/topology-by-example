---
name: 'Local Lindelöfness of cocountable refinements'
kind: transfer
operator: cocountable-refinement
rule: iff-all
property: locally-lindelof
status: lean
lean: TopologyByExample.CocountableRefinement.locallyLindelof_iff
---
## Statement

The [cocountable refinement](../operators/cocountable-refinement.md)
of $X$ is [locally Lindelöf](../properties/locally-lindelof.md)
if and only if $X$ is locally Lindelöf.

## Proof

An original Lindelöf neighbourhood of $x$ is still a neighbourhood
and [still Lindelöf](cocountable-refinement-lindelof-subsets.md)
in the refinement.

Conversely, a refined Lindelöf neighbourhood $S$ of $x$ is Lindelöf
in $X$ by the same result. Choose a basic neighbourhood
$x\in U\setminus C\subseteq S$. Then $S\cup C$ contains $U$,
so is a neighbourhood of $x$ in $X$. It is Lindelöf since we added
only countably many points. $\blacksquare$
