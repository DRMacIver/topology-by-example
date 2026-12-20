---
name: The open extension preserves cardinality $\aleph_1$
kind: transfer
operator: open-extension
rule: all-implies
property: cardinality-aleph-one
status: lean
lean: TopologyByExample.CardinalityAlephOne.openExtension
lean_proof: TopologyByExample.CardinalityAlephOne.openExtension h1
---
## Statement

If $X$ has [cardinality $\aleph_1$](../properties/cardinality-aleph-one.md),
so does its [open extension](../operators/open-extension.md).

## Proof

The extension adds one point, and $\aleph_1 + 1 = \aleph_1$ in cardinal arithmetic.
$\blacksquare$
