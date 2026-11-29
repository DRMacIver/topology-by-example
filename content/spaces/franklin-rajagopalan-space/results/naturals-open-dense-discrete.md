---
name: The natural numbers are open, dense and discrete
status: lean
lean: TopologyByExample.FranklinRajagopalan.isOpen_dense_isDiscrete_range_nat
order: 1
---
## Statement

The set $\mathbb{N} \subseteq X$ is open and dense, and it is discrete as a
subspace.

## Proof

Every natural number is isolated, so $\mathbb{N}$ is open and discrete. It is
dense: a nonempty open set either contains a natural number or contains an index
$\alpha$ and then a basic set $B(\gamma, \alpha, F)$, whose natural numbers form
the set $(C_\alpha \setminus C_\gamma) \setminus F$. This set is infinite, by
property 3 of the definition, since $F$ is finite. $\blacksquare$
