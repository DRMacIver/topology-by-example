---
name: 'A product of two nonempty spaces is $C$-space iff both factors are'
kind: transfer
operator: product
rule: iff-all
property: c-space
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: instance
status: lean
lean: TopologyByExample.cSpace_prod_iff
---
## Statement

If $X$ and $Y$ are nonempty, then $X \times Y$ is [$C$-space](../properties/c-space.md) if and only if $X$ and $Y$ are both $C$-space.

## Proof

In $X \times Y$, $\operatorname{int}(\uparrow(x, y)) = \operatorname{int}(\uparrow x) \times \operatorname{int}(\uparrow y)$, giving the $C$-space property if and only if both nonempty factors have it. $\blacksquare$
