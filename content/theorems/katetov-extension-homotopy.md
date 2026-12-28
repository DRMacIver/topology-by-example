---
name: Homotopy groups in the Katětov extension
kind: transfer
operator: katetov-extension
clauses:
  - [~arg1.t1, ~result.abelian-fundamental-group, arg1.abelian-fundamental-group]
  - [~arg1.t1, ~result.finite-fundamental-group, arg1.finite-fundamental-group]
  - [~arg1.t1, ~result.finitely-generated-fundamental-group, arg1.finitely-generated-fundamental-group]
  - [~arg1.t1, ~result.torsion-free-fundamental-group, arg1.torsion-free-fundamental-group]
  - [~arg1.t1, ~result.aspherical, arg1.aspherical]
  - [~arg1.t1, ~result.semilocally-simply-connected, arg1.semilocally-simply-connected]
status: lean
lean: TopologyByExample.KatetovExtension.reflect_abelian
lean_proof: >-
  ⟨fun ht h ↦ @TopologyByExample.KatetovExtension.reflect_abelian _ _ ht h,
  fun ht h ↦ @TopologyByExample.KatetovExtension.reflect_finite _ _ ht h,
  fun ht h ↦ @TopologyByExample.KatetovExtension.reflect_fg _ _ ht h,
  fun ht h ↦ @TopologyByExample.KatetovExtension.reflect_torsionFree _ _ ht h,
  fun ht h ↦ @TopologyByExample.KatetovExtension.reflect_aspherical _ _ ht h,
  fun ht h ↦ @TopologyByExample.KatetovExtension.reflect_semiSimple _ _ ht h⟩
---
## Statement

Let $X$ be [$T_1$](../properties/t1.md). If the fundamental groups of
the [Katětov extension](../operators/katetov-extension.md) $\kappa(X)$
are all [abelian](../properties/abelian-fundamental-group.md),
[finite](../properties/finite-fundamental-group.md),
[finitely generated](../properties/finitely-generated-fundamental-group.md)
or [torsion-free](../properties/torsion-free-fundamental-group.md),
then the same holds for $X$, respectively.
[Asphericity](../properties/aspherical.md) and
[semilocal simple connectivity](../properties/semilocally-simply-connected.md)
also pass from $\kappa(X)$ to $X$.

## Proof

Put $D=\kappa(X)\setminus X$. The natural bijection
$X\sqcup D\longrightarrow\kappa(X)$ is continuous, and its inverse
preserves convergent sequences with their limits. Indeed, a sequence
converging to a point of $X$ is eventually in $X$ by
[openness](katetov-extension-embedding.md). One converging to an added
point is eventually in $D$ by
[sequential closedness of $X$](katetov-extension-sequential-t1.md),
so is eventually constant by [discreteness](katetov-extension-remainder.md).

Thus a continuous map from a metric space into the extension remains
continuous when viewed as a map into the sum, by the sequence test.
In particular based cubes and homotopies at points of $X$ stay in
$X$ by connectedness. The homotopy groups there are unchanged.

If $\kappa(X)$ is semilocally simply connected, restrict a witnessing
neighbourhood at $x\in X$ to $X$. Every based loop in this trace
contracts in $\kappa(X)$, and its contraction stays in $X$ by the
same argument. $\blacksquare$
