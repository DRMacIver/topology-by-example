---
name: 'Finitely generated homology gives finitely generated fundamental groups under local relative compactness and path homotopies in dimension at most one'
kind: implication
hypotheses: [local-path-homotopy, dim-at-most-one, locally-relatively-compact, finitely-generated-homology]
conclusion: finitely-generated-fundamental-group
status: lean
lean: TopologyByExample.CWComplexes.SemilocallySimple.fg_of_compactPoints_homology
lean_proof: >-
  TopologyByExample.CWComplexes.SemilocallySimple.fg_of_compactPoints_homology h1 (.inr inferInstance)
---
## Statement

Let $X$ be [locally relatively compact](../properties/locally-relatively-compact.md)
and of [dimension at most one](../properties/dim-at-most-one.md), with
[local homotopy of parallel paths](../properties/local-path-homotopy.md).
If $X$ has [finitely generated homology](../properties/finitely-generated-homology.md),
its [fundamental groups are finitely generated](../properties/finitely-generated-fundamental-group.md).

## Proof

Every countable subgroup of each fundamental group
[is free](order-two-compact-closures-subgroups.md).
The [degree-one Hurewicz theorem](degree-one-hurewicz.md)
identifies the abelianisation with the first homology of the corresponding
path component, a direct summand of $H_1(X;\mathbb Z)$. It is therefore
finitely generated. Any countable subgroup whose abelianisation embeds
in it must have finite rank, since its free basis gives a basis of its
abelianisation. The [countable subgroup criterion](countable-subgroups-finite-generation.md)
gives the result. $\blacksquare$
