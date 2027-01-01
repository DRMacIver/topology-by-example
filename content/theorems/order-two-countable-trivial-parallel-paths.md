---
name: 'Finite fundamental groups from local homotopy of parallel paths and vanishing first homology'
kind: implication
hypotheses: [local-path-homotopy, dim-at-most-one, compact-point-closures, meta-lindelof, trivial-first-homology]
conclusion: finite-fundamental-group
status: lean
lean: TopologyByExample.CWComplexes.SemilocallySimple.finite_of_compactPoints
lean_proof: >-
  TopologyByExample.CWComplexes.SemilocallySimple.finite_of_compactPoints h1 (.inl ⟨inferInstance, h3⟩)
---
## Statement

Let $X$ be [meta-Lindelöf](../properties/meta-lindelof.md), with
[compact point closures](../properties/compact-point-closures.md),
[dimension at most one](../properties/dim-at-most-one.md) and
[local homotopy of parallel paths](../properties/local-path-homotopy.md).
If $X$ has [trivial first homology](../properties/trivial-first-homology.md),
then it has [finite fundamental groups](../properties/finite-fundamental-group.md).

## Proof

Fix $x\in X$ and let $G=\pi_1(X,x)$. The covering and path hypotheses
make [every countable subgroup of $G$ free](order-two-compact-closures-subgroups.md).
By [the Hurewicz theorem in degree one](degree-one-hurewicz.md),
$G_{\mathrm{ab}}$ is the first integral homology of the path component
of $x$. This is a direct summand of $H_1(X;\mathbb Z)$, since the
singular chains split by path components.
Thus $G_{\mathrm{ab}}$ vanishes.

Every countable subgroup whose abelianisation embeds into
$G_{\mathrm{ab}}$ must be trivial, as a nontrivial free group has
nontrivial abelianisation. The [countable subgroup criterion](countable-subgroups-finite-generation.md)
implies $G$ is finitely generated. Thus $G$ is itself countable,
so it too is free with trivial abelianisation, hence trivial. $\blacksquare$
