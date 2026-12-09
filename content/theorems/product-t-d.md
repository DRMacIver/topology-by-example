---
name: 'A product of two nonempty spaces is $T_D$ iff both factors are'
kind: transfer
operator: product
rule: iff-all
property: t-d
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: instance
status: lean
lean: TopologyByExample.tdSpace_prod_iff
---
## Statement

If $X$ and $Y$ are nonempty, then $X \times Y$ is [$T_D$](../properties/t-d.md) if and only if $X$ and $Y$ are both $T_D$.

## Proof

Singletons $\{(x, y)\} = (U_x \times U_y) \cap (F_x \times F_y)$ are locally closed in $X \times Y$ when both factors are $T_D$, and each factor embeds in $X \times Y$ when both factors are nonempty. $\blacksquare$
