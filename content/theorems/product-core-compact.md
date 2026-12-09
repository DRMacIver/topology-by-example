---
name: A product of two nonempty spaces is core-compact iff both factors are
kind: transfer
operator: product
rule: iff-all
property: core-compact
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: instance
status: lean
lean: TopologyByExample.coreCompactSpace_prod_iff
---
## Statement

If $X$ and $Y$ are nonempty, then $X \times Y$ is [core-compact](../properties/core-compact.md) if and only if $X$ and $Y$ are both core-compact.

## Proof

If $V_1 \ll U_1$ in $X$ and $V_2 \ll U_2$ in $Y$, then $V_1 \times V_2 \ll U_1 \times U_2$ in $X \times Y$ by the tube-lemma argument; conversely, nonempty factors are open retracts of $X \times Y$. $\blacksquare$
