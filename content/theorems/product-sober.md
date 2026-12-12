---
name: A product of two nonempty spaces is sober iff both factors are
kind: transfer
operator: product
rule: iff-all
property: sober
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: instance
status: lean
lean: TopologyByExample.soberSpace_prod_iff
---
## Statement

If $X$ and $Y$ are nonempty, then $X \times Y$ is [sober](../properties/sober.md) if and only if $X$ and $Y$ are both sober.

## Proof

Every irreducible closed subset of $X \times Y$ projects to irreducible closures in $X$ and $Y$ whose generic points form the unique generic point in $X \times Y$. Conversely, fixing a point in the other factor exhibits each factor as a retract. $\blacksquare$
