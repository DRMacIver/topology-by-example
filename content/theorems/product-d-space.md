---
name: 'A product of two nonempty spaces is $d$-space iff both factors are'
kind: transfer
operator: product
rule: iff-all
property: d-space
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: instance
status: lean
lean: TopologyByExample.dSpace_prod_iff
---
## Statement

If $X$ and $Y$ are nonempty, then $X \times Y$ is [$d$-space](../properties/d-space.md) if and only if $X$ and $Y$ are both $d$-space.

## Proof

The specialisation order on $X \times Y$ is the coordinatewise order, so directed subsets project to directed subsets in each factor and least upper bounds and closures are taken coordinatewise. $\blacksquare$
