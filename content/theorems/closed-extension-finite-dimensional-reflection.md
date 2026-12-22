---
name: 'Closed extensions reflect finite covering dimension'
kind: transfer
operator: closed-extension
clauses: [[~result.finite-dimensional, arg1.finite-dimensional]]
status: lean
lean: TopologyByExample.ClosedExtension.finiteDimensionalBase
lean_proof: "fun h ↦ @TopologyByExample.ClosedExtension.finiteDimensionalBase _ _ h"
---
## Statement

If the [closed extension](../operators/closed-extension.md) of $X$ has
[finite covering dimension](../properties/finite-dimensional.md), then so does $X$.

## Proof

The copy of $X$ is closed in the extension. Covering dimension cannot increase on a closed subspace.
Extend a finite open cover of the subspace to open sets of the whole
space and add the complement of the subspace. Restrict a shrinking of
bounded order to recover one on the subspace. $\blacksquare$
