/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Algebra.Module.Equiv.Basic
public import Mathlib.Topology.Algebra.Module.Equiv.Prod
public import Mathlib.Topology.Algebra.Module.Equiv.Submodule

/-!
# Complemented embeddings of topological vector spaces

A *complemented embedding* of `X` in `Y` is a pair of continuous linear maps `i : X → Y` and
`p : Y → X` with `p ∘ i = id`. Writing `X ◁ Y` for the existence of one, the relation is reflexive
and transitive, is implied by isomorphism, and holds between `X` and any product `X × X'`.
Conversely, `X ◁ Y` makes `Y` isomorphic to `X × ker p` (the *splitting lemma*).

Such a pair is the abstract form of the statement "`X` is isomorphic to a complemented subspace of
`Y`"; working with the pair avoids all bookkeeping about closed subspaces. It is the notion on which
the Pełczyński decomposition method (`TopologyByExample.Theorems.BanachCK.Decomposition`) is built.

## Main declarations

* `ComplementedEmbedding R X Y`: the data `i`, `p`, `p ∘ i = id`.
* `HasComplementedEmbedding R X Y`: the Prop `X ◁ Y`; `refl`, `trans`, `of_equiv`, `inl`.
* `ComplementedEmbedding.splitEquiv`: `Y ≃L[R] X × ker p`.

## References

This is the standard terminology of Banach space theory; see e.g. F. Albiac and N. J. Kalton,
*Topics in Banach Space Theory*, Chapter 2.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample

namespace BanachCK

section Semiring

variable (R : Type*) (X Y Z : Type*) [Semiring R]
  [AddCommMonoid X] [Module R X] [TopologicalSpace X]
  [AddCommMonoid Y] [Module R Y] [TopologicalSpace Y]
  [AddCommMonoid Z] [Module R Z] [TopologicalSpace Z]

/-- A complemented embedding of `X` in `Y`: continuous linear maps `embed : X → Y` and
`proj : Y → X` with `proj ∘ embed = id`. -/
structure ComplementedEmbedding where
  /-- The embedding `X → Y`. -/
  embed : X →L[R] Y
  /-- The projection `Y → X` retracting the embedding. -/
  proj : Y →L[R] X
  /-- `proj` is a left inverse of `embed`. -/
  proj_comp_embed : proj.comp embed = ContinuousLinearMap.id R X

/-- `X ◁ Y`: `X` embeds in `Y` as a complemented subspace, i.e. there is a
`ComplementedEmbedding R X Y`. -/
def HasComplementedEmbedding : Prop := Nonempty (ComplementedEmbedding R X Y)

variable {R X Y Z}

namespace ComplementedEmbedding

theorem proj_embed (c : ComplementedEmbedding R X Y) (x : X) : c.proj (c.embed x) = x :=
  congr($(c.proj_comp_embed) x)

/-- The identity complemented embedding. -/
@[simps] def refl : ComplementedEmbedding R X X where
  embed := ContinuousLinearMap.id R X
  proj := ContinuousLinearMap.id R X
  proj_comp_embed := rfl

/-- Composition of complemented embeddings. -/
@[simps] def trans (c : ComplementedEmbedding R X Y) (d : ComplementedEmbedding R Y Z) :
    ComplementedEmbedding R X Z where
  embed := d.embed.comp c.embed
  proj := c.proj.comp d.proj
  proj_comp_embed := by
    ext x
    simp [proj_embed]

/-- A continuous linear equivalence is a complemented embedding. -/
@[simps] def ofEquiv (e : X ≃L[R] Y) : ComplementedEmbedding R X Y where
  embed := (e : X →L[R] Y)
  proj := (e.symm : Y →L[R] X)
  proj_comp_embed := by
    ext x
    simp

/-- `X` is complemented in `X × X'`. -/
@[simps] def inl (X' : Type*) [AddCommMonoid X'] [Module R X'] [TopologicalSpace X'] :
    ComplementedEmbedding R X (X × X') where
  embed := ContinuousLinearMap.inl R X X'
  proj := ContinuousLinearMap.fst R X X'
  proj_comp_embed := by
    ext x
    simp

end ComplementedEmbedding

namespace HasComplementedEmbedding

theorem refl : HasComplementedEmbedding R X X := ⟨ComplementedEmbedding.refl⟩

theorem trans (h : HasComplementedEmbedding R X Y) (h' : HasComplementedEmbedding R Y Z) :
    HasComplementedEmbedding R X Z :=
  h.elim fun c => h'.elim fun d => ⟨c.trans d⟩

theorem of_equiv (e : X ≃L[R] Y) : HasComplementedEmbedding R X Y := ⟨.ofEquiv e⟩

theorem inl (X' : Type*) [AddCommMonoid X'] [Module R X'] [TopologicalSpace X'] :
    HasComplementedEmbedding R X (X × X') := ⟨.inl X'⟩

end HasComplementedEmbedding

end Semiring

section Ring

variable {R : Type*} {X Y : Type*} [Ring R]
  [AddCommGroup X] [Module R X] [TopologicalSpace X] [IsTopologicalAddGroup X]
  [AddCommGroup Y] [Module R Y] [TopologicalSpace Y] [IsTopologicalAddGroup Y]

namespace ComplementedEmbedding

/-- The splitting lemma: if `X ◁ Y` through `i` and `p`, then `Y ≃L X × ker p` via
`y ↦ (p y, y - i (p y))`, with inverse `(x, k) ↦ i x + k`. -/
def splitEquiv (c : ComplementedEmbedding R X Y) : Y ≃L[R] X × LinearMap.ker (c.proj : Y →ₗ[R] X) :=
  .ofContinuousLinearMap
    (c.proj.prod
      (ContinuousLinearMap.codRestrict (ContinuousLinearMap.id R Y - c.embed.comp c.proj)
        (LinearMap.ker (c.proj : Y →ₗ[R] X)) fun y => by simp [LinearMap.mem_ker, proj_embed]))
    (c.embed.coprod (Submodule.subtypeL _))
    (by
      refine ContinuousLinearMap.ext fun ⟨x, k⟩ => ?_
      have hk : c.proj k = 0 := k.property
      refine Prod.ext ?_ (Subtype.ext ?_)
      · simp [proj_embed, hk]
      · simp [proj_embed, hk])
    (by
      ext y
      simp)

omit [IsTopologicalAddGroup X] in
@[simp] theorem splitEquiv_apply_fst (c : ComplementedEmbedding R X Y) (y : Y) :
    (c.splitEquiv y).1 = c.proj y := rfl

omit [IsTopologicalAddGroup X] in
@[simp] theorem splitEquiv_apply_snd (c : ComplementedEmbedding R X Y) (y : Y) :
    ((c.splitEquiv y).2 : Y) = y - c.embed (c.proj y) := rfl

omit [IsTopologicalAddGroup X] in
@[simp] theorem splitEquiv_symm_apply (c : ComplementedEmbedding R X Y)
    (p : X × LinearMap.ker (c.proj : Y →ₗ[R] X)) : c.splitEquiv.symm p = c.embed p.1 + p.2 := rfl

end ComplementedEmbedding

end Ring

end BanachCK

end TopologyByExample
