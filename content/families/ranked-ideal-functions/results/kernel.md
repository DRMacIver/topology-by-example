---
name: 'Closed second countable kernels'
order: 4
status: lean
lean: TopologyByExample.IdealPoint.System.function_kernel
---
## Statement

Every neighbourhood assignment $f\mapsto U_f$ on the function
group has a closed second countable subspace $K$ for which
$\bigcup_{f\in K}U_f$ is the whole space.

## Proof

Take a countable subcover by interiors of assigned neighbourhoods.
The closure of the corresponding functions still supplies a cover
and is [second countable](separable.md). $\blacksquare$
