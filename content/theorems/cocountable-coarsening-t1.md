---
name: 'The cocountable coarsening and closed points'
kind: transfer
operator: cocountable-coarsening
rule: iff-all
property: t1
status: lean
lean: TopologyByExample.CocountableAt.t1_iff
lean_proof: >-
  TopologyByExample.CocountableAt.t1_iff (p := Classical.choice)
---
## Statement

The [cocountable coarsening](../operators/cocountable-coarsening.md)
of $X$ is [$T_1$](../properties/t1.md) if and only if $X$ is $T_1$.

## Proof

Each singleton complement is open in the coarsening precisely when
it was open originally, since the omitted set is countable. $\blacksquare$
