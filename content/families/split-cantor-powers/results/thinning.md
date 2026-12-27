---
name: 'Smaller splitting sets'
status: lean
lean: TopologyByExample.SplitPower.SplitSet.thin
order: 2
---
## Statement

If $\aleph_0<\kappa\leq |Y|$, then $Y$ has a saturated subset
of size $\kappa$ satisfying the same hypotheses.

## Proof

Take any subset of size $\kappa$ and close it under replacement
of finite prefixes. Each original member contributes only
countably many points, all in $Y$. The resulting set retains
cardinality $\kappa$. The closed covers in the definition of
the $\lambda^\prime$ property of $Y$ work for every subset.
The condition on the digits also passes to subsets. $\blacksquare$
