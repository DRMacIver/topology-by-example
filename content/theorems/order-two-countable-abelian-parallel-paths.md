---
name: 'Finite generation of abelian fundamental groups from local homotopy of parallel paths in dimension at most one'
kind: implication
hypotheses: [local-path-homotopy, dim-at-most-one, compact-point-closures, meta-lindelof, abelian-fundamental-group]
conclusion: finitely-generated-fundamental-group
status: lean
lean: TopologyByExample.CWComplexes.SemilocallySimple.fg_of_compactPoints_abelian
lean_proof: >-
  TopologyByExample.CWComplexes.SemilocallySimple.fg_of_compactPoints_abelian h1 (.inl ⟨inferInstance, h3⟩)
---
## Statement

Let $X$ be [meta-Lindelöf](../properties/meta-lindelof.md), with
[compact point closures](../properties/compact-point-closures.md),
[dimension at most one](../properties/dim-at-most-one.md) and
[local homotopy of parallel paths](../properties/local-path-homotopy.md).
If $X$ has [abelian fundamental groups](../properties/abelian-fundamental-group.md),
then they are [finitely generated](../properties/finitely-generated-fundamental-group.md).

## Proof

Fix $x\in X$ and let $G=\pi_1(X,x)$. The covering and path hypotheses
make [every countable subgroup of $G$ free](order-two-compact-closures-subgroups.md).
An abelian free group has at most one free generator, as distinct
free generators do not commute. Every countable subgroup of $G$
is therefore finitely generated. By the
[countable subgroup criterion](countable-subgroups-finite-generation.md)
so is $G$. $\blacksquare$
