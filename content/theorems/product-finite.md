---
name: A product of two nonempty spaces is finite iff both factors are
kind: transfer
operator: product
rule: iff-all
property: finite
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: instance
status: lean
lean: TopologyByExample.finite_prod_iff
---
## Statement

If $X$ and $Y$ are nonempty, then $X \times Y$ is [finite](../properties/finite.md) if and only if $X$ and $Y$ are both finite.

## Proof

The Cartesian product of two nonempty sets is finite if and only if both sets are finite. $\blacksquare$
