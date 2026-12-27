---
name: 'Separable subspaces of finite powers'
order: 14
status: lean
lean: TopologyByExample.DiamondRows.Construction.finite_separable
when: [finite]
---
## Statement

A subspace of a finite power of $X_C$ is separable if and only if it
is countable.

## Proof

*From separability.* The subspace lies in the
[countable closure](closures.md) of a countable dense set.

*From countability.* A countable space is its own countable dense
set. $\blacksquare$
