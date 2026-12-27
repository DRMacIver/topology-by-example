---
name: 'Lindelöfness of cocountable refinements'
kind: transfer
operator: cocountable-refinement
rule: iff-all
property: lindelof
status: lean
lean: TopologyByExample.CocountableRefinement.lindelof_iff
---
## Statement

The [cocountable refinement](../operators/cocountable-refinement.md)
of $X$ is [Lindelöf](../properties/lindelof.md) if and only if $X$
is Lindelöf.

## Proof

Apply the [Lindelöf subspace criterion](cocountable-refinement-lindelof-subsets.md)
to the whole space. $\blacksquare$
