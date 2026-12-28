---
name: Discrete subspaces after adjoining two isolated points
kind: transfer
operator: two-open-points
rule: iff-all
property: no-infinite-discrete-subspace
status: lean
lean: TopologyByExample.TwoOpenPoints.noInfiniteDiscrete_iff
---
## Statement

The [extension by two isolated points](../operators/two-open-points.md)
of $X$ has [no infinite discrete subspace](../properties/no-infinite-discrete-subspace.md)
if and only if $X$ has none.

## Proof

Discrete subspaces of $X$ are still discrete in the extension.
Conversely any infinite discrete subspace of the extension remains
infinite and discrete after removal of the two added points.
$\blacksquare$
