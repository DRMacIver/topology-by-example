---
name: A product of two nonempty spaces is Alexandrov iff both factors are
kind: transfer
operator: product
rule: iff-all
property: alexandrov
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: instance
status: lean
lean: TopologyByExample.alexandrovDiscrete_prod_iff
---
## Statement

If $X$ and $Y$ are nonempty, then $X \times Y$ is [Alexandrov](../properties/alexandrov.md) if and only if $X$ and $Y$ are both Alexandrov.

## Proof

Arbitrary intersections of open rectangles in $X \times Y$ are open when both factors are Alexandrov, and nonempty factors inherit the property as subspaces. $\blacksquare$
