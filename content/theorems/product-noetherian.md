---
name: A product of two nonempty spaces is Noetherian iff both factors are
kind: transfer
operator: product
rule: iff-all
property: noetherian
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: instance
status: lean
lean: TopologyByExample.noetherianSpace_prod_iff
---
## Statement

If $X$ and $Y$ are nonempty, then $X \times Y$ is [Noetherian](../properties/noetherian.md) if and only if $X$ and $Y$ are both Noetherian.

## Proof

A finite product of Noetherian spaces is Noetherian by Noetherian induction on closed subsets of the first factor (decomposing into irreducible components); conversely, nonempty factors embed into $X \times Y$. $\blacksquare$
