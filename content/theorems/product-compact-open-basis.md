---
name: A product of two nonempty spaces is prespectral iff both factors are
kind: transfer
operator: product
rule: iff-all
property: compact-open-basis
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: instance
status: lean
lean: TopologyByExample.prespectralSpace_prod_iff
---
## Statement

If $X$ and $Y$ are nonempty, then $X \times Y$ is [prespectral](../properties/compact-open-basis.md) if and only if $X$ and $Y$ are both prespectral.

## Proof

Products of compact open sets form a base of compact open sets on $X \times Y$, and projections of compact open sets witness reflection onto nonempty factors. $\blacksquare$
