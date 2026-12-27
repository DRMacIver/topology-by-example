---
name: The T₁ axiom passes to the global cocountable coarsening
kind: transfer
operator: global-cocountable-coarsening
rule: all-implies
property: t1
status: lean
lean: TopologyByExample.CocountableOpens.t1
---
## Statement

If $X$ is [$T_1$](../properties/t1.md), so is its
[global cocountable coarsening](../operators/global-cocountable-coarsening.md).

## Proof

The complement of each singleton is open in the original space
and the singleton is countable. $\blacksquare$
