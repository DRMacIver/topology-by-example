---
name: F-spaces in the zero-set sense of cardinality $\aleph_1$ are strongly zero-dimensional
kind: implication
hypotheses: [zero-set-f-space, cardinality-aleph-one]
conclusion: strongly-zero-dimensional
status: lean
lean: TopologyByExample.ZeroSetFSpace.stronglyZeroDimensional_of_eq_alephOne
---
## Statement

Every [F-space in the zero-set sense](../properties/zero-set-f-space.md)
of [cardinality $\aleph_1$](../properties/cardinality-aleph-one.md)
is [strongly zero-dimensional](../properties/strongly-zero-dimensional.md).

## Proof

Apply [the result for spaces with at most $\aleph_1$ points](zero-set-f-space-at-most-aleph-one-strongly-zero-dimensional.md)
with equality in the cardinal bound. $\blacksquare$
