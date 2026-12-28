---
name: Large closed discrete sets in a cocountable refinement
kind: transfer
operator: cocountable-refinement
rule: all-implies
property: closed-discrete-continuum
status: lean
lean: TopologyByExample.CocountableRefinement.closedDiscreteContinuum
lean_proof: TopologyByExample.CocountableRefinement.closedDiscreteContinuum h1
---
## Statement

If $X$ has a [closed discrete subset of size $\mathfrak c$](../properties/closed-discrete-continuum.md),
then so does its [cocountable refinement](../operators/cocountable-refinement.md).

## Proof

Every open set of $X$ remains open in the finer topology. Thus the
complement of the given set stays open, and the neighbourhoods isolating
its individual points still do so. $\blacksquare$
