---
name: 'A product of two nonempty spaces is $B$-space iff both factors are'
kind: transfer
operator: product
rule: iff-all
property: b-space
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: instance
status: lean
lean: TopologyByExample.bSpace_prod_iff
---
## Statement

If $X$ and $Y$ are nonempty, then $X \times Y$ is [$B$-space](../properties/b-space.md) if and only if $X$ and $Y$ are both $B$-space.

## Proof

Principal upper sets in $X \times Y$ satisfy $\uparrow(x, y) = (\uparrow x) \times (\uparrow y)$, which is open if and only if both factors are open. $\blacksquare$
