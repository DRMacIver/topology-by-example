---
name: 'Abelian fundamental groups are finitely generated under local relative compactness and path homotopies in dimension at most one'
kind: implication
hypotheses: [local-path-homotopy, dim-at-most-one, locally-relatively-compact, abelian-fundamental-group]
conclusion: finitely-generated-fundamental-group
status: lean
lean: TopologyByExample.CWComplexes.SemilocallySimple.fg_of_compactPoints_abelian
lean_proof: >-
  TopologyByExample.CWComplexes.SemilocallySimple.fg_of_compactPoints_abelian h1 (.inr inferInstance)
---
## Statement

Let $X$ be [locally relatively compact](../properties/locally-relatively-compact.md)
and of [dimension at most one](../properties/dim-at-most-one.md), with
[local homotopy of parallel paths](../properties/local-path-homotopy.md).
If its [fundamental groups are abelian](../properties/abelian-fundamental-group.md),
then they are [finitely generated](../properties/finitely-generated-fundamental-group.md).

## Proof

Every countable subgroup of each fundamental group
[is free](order-two-compact-closures-subgroups.md).
An abelian group that is free as a group has rank at most one,
since two distinct free generators cannot commute. Thus every
countable subgroup is finitely generated, and the
[countable subgroup criterion](countable-subgroups-finite-generation.md)
gives finite generation of the full group. $\blacksquare$
