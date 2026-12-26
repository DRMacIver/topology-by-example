---
name: Under CH, F-spaces in the zero-set sense of size at most $\mathfrak c$ are strongly zero-dimensional
kind: implication
axioms: [ch]
hypotheses: [zero-set-f-space, cardinality-at-most-c]
conclusion: strongly-zero-dimensional
status: lean
lean: TopologyByExample.ZeroSetFSpace.stronglyZeroDimensional_of_ch
---
## Statement

Assume the [continuum hypothesis](../axioms/ch.md). Every
[F-space in the zero-set sense](../properties/zero-set-f-space.md) with
[at most $\mathfrak c$ points](../properties/cardinality-at-most-c.md)
is [strongly zero-dimensional](../properties/strongly-zero-dimensional.md).

## Proof

The continuum hypothesis gives $|X|\le\mathfrak c=\aleph_1$. Apply
[the result for at most $\aleph_1$ points](zero-set-f-space-at-most-aleph-one-strongly-zero-dimensional.md).
$\blacksquare$
