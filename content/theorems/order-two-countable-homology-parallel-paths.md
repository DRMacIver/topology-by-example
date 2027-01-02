---
name: 'Finite generation from local homotopy of parallel paths and finitely generated homology'
kind: implication
hypotheses: [local-path-homotopy, dim-at-most-one, compact-point-closures, meta-lindelof, finitely-generated-homology]
conclusion: finitely-generated-fundamental-group
status: lean
lean: TopologyByExample.CWComplexes.SemilocallySimple.fg_of_compactPoints_homology
lean_proof: >-
  TopologyByExample.CWComplexes.SemilocallySimple.fg_of_compactPoints_homology h1 (.inl ⟨inferInstance, h3⟩)
---
## Statement

Let $X$ be [meta-Lindelöf](../properties/meta-lindelof.md), with
[compact point closures](../properties/compact-point-closures.md),
[dimension at most one](../properties/dim-at-most-one.md) and
[local homotopy of parallel paths](../properties/local-path-homotopy.md).
If $X$ has [finitely generated homology](../properties/finitely-generated-homology.md),
then it has [finitely generated fundamental groups](../properties/finitely-generated-fundamental-group.md).

## Proof

Fix $x\in X$ and let $G=\pi_1(X,x)$. The covering and path hypotheses
make [every countable subgroup of $G$ free](order-two-compact-closures-subgroups.md).
By [the Hurewicz theorem in degree one](degree-one-hurewicz.md),
$G_{\mathrm{ab}}$ is the first integral homology of the path component
of $x$. This is a direct summand of $H_1(X;\mathbb Z)$, since the
singular chains split by path components.
Hence $G_{\mathrm{ab}}$ is finitely generated.

If a countable subgroup $H$ has abelianisation embedding in
$G_{\mathrm{ab}}$, then $H_{\mathrm{ab}}$ is a subgroup of a finitely
generated abelian group and so is finitely generated. As $H$ is free,
its basis maps to a basis of $H_{\mathrm{ab}}$, and must therefore be
finite. The [countable subgroup criterion](countable-subgroups-finite-generation.md)
gives finite generation of $G$. $\blacksquare$
