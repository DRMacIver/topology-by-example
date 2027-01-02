---
name: 'Finite generation from local homotopy of parallel paths and vanishing Euler characteristic'
kind: implication
hypotheses: [local-path-homotopy, dim-at-most-one, compact-point-closures, meta-lindelof, euler-characteristic-zero]
conclusion: finitely-generated-fundamental-group
status: lean
lean: TopologyByExample.CWComplexes.SemilocallySimple.fg_of_compactPoints_euler
lean_proof: >-
  TopologyByExample.CWComplexes.SemilocallySimple.fg_of_compactPoints_euler h1 (.inl ⟨inferInstance, h3⟩)
---
## Statement

Let $X$ be [meta-Lindelöf](../properties/meta-lindelof.md), with
[compact point closures](../properties/compact-point-closures.md) and
[dimension at most one](../properties/dim-at-most-one.md).
If $X$ has [local homotopy of parallel paths](../properties/local-path-homotopy.md)
and [Euler characteristic zero](../properties/euler-characteristic-zero.md),
then it has [finitely generated fundamental groups](../properties/finitely-generated-fundamental-group.md).

## Proof

The covering hypotheses and the path condition give
[freeness of all countable subgroups](order-two-compact-closures-subgroups.md)
of each fundamental group. Vanishing Euler characteristic includes
finiteness of the first Betti number, so the
[finite generation criterion](countable-subgroups-finite-betti.md) applies. $\blacksquare$
