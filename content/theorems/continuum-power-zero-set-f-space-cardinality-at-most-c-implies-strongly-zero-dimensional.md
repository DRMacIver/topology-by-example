---
name: If $2^{\aleph_1}>\mathfrak c$, F-spaces in the zero-set sense of size at most $\mathfrak c$ are strongly zero-dimensional
kind: implication
axioms: [~continuum-power-aleph-one]
hypotheses: [zero-set-f-space, cardinality-at-most-c]
conclusion: strongly-zero-dimensional
status: lean
lean: TopologyByExample.ZeroSetFSpace.stronglyZeroDimensional_of_power_ne
---
## Statement

Assume [$2^{\aleph_1}\ne\mathfrak c$](../axioms/continuum-power-aleph-one.md).
Every [F-space in the zero-set sense](../properties/zero-set-f-space.md)
with [at most $\mathfrak c$ points](../properties/cardinality-at-most-c.md)
is [strongly zero-dimensional](../properties/strongly-zero-dimensional.md).

## Proof

Since $\mathfrak c=2^{\aleph_0}\le2^{\aleph_1}$, the hypothesis gives
$|X|\le\mathfrak c<2^{\aleph_1}$. Apply
[strong zero-dimensionality below $2^{\aleph_1}$](zero-set-f-space-below-power-aleph-one-strongly-zero-dimensional.md).
$\blacksquare$
