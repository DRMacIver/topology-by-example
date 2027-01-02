---
name: 'Euler characteristic zero gives finitely generated fundamental groups under local relative compactness and path homotopies in dimension at most one'
kind: implication
hypotheses: [local-path-homotopy, dim-at-most-one, locally-relatively-compact, euler-characteristic-zero]
conclusion: finitely-generated-fundamental-group
status: lean
lean: TopologyByExample.CWComplexes.SemilocallySimple.fg_of_compactPoints_euler
lean_proof: >-
  TopologyByExample.CWComplexes.SemilocallySimple.fg_of_compactPoints_euler h1 (.inr inferInstance)
---
## Statement

Let $X$ be [locally relatively compact](../properties/locally-relatively-compact.md)
and of [dimension at most one](../properties/dim-at-most-one.md), with
[local homotopy of parallel paths](../properties/local-path-homotopy.md).
If $X$ has [Euler characteristic zero](../properties/euler-characteristic-zero.md),
its [fundamental groups are finitely generated](../properties/finitely-generated-fundamental-group.md).

## Proof

Every countable subgroup of each fundamental group
[is free](order-two-compact-closures-subgroups.md).
The hypothesis on Euler characteristic includes finiteness of the
first Betti number. Apply the
[finite generation criterion for this case](countable-subgroups-finite-betti.md). $\blacksquare$
