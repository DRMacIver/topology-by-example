---
name: 'Vanishing first homology gives finite fundamental groups under local relative compactness and path homotopies in dimension at most one'
kind: implication
hypotheses: [local-path-homotopy, dim-at-most-one, locally-relatively-compact, trivial-first-homology]
conclusion: finite-fundamental-group
status: lean
lean: TopologyByExample.CWComplexes.SemilocallySimple.finite_of_compactPoints
lean_proof: >-
  TopologyByExample.CWComplexes.SemilocallySimple.finite_of_compactPoints h1 (.inr inferInstance)
---
## Statement

Let $X$ be [locally relatively compact](../properties/locally-relatively-compact.md)
and of [dimension at most one](../properties/dim-at-most-one.md), with
[local homotopy of parallel paths](../properties/local-path-homotopy.md).
If $X$ has [trivial first homology](../properties/trivial-first-homology.md),
then it has [finite fundamental groups](../properties/finite-fundamental-group.md).

## Proof

Every countable subgroup of each fundamental group
[is free](order-two-compact-closures-subgroups.md).
By the [degree-one Hurewicz theorem](degree-one-hurewicz.md)
each fundamental group has trivial abelianisation, as the first
homology of each path component is a direct summand of $H_1(X;\mathbb Z)$.
In a perfect group each element belongs to a countable perfect
subgroup. Starting with the element, repeatedly adjoin the factors in
commutator expressions for all elements of the subgroup constructed so far,
and take the union. A perfect free group is trivial, so every element
of every fundamental group is the identity. $\blacksquare$
