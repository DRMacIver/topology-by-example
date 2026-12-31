/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Lie.Detector.Perpendicular
public import TopologyByExample.Theorems.MaltsevCompact.Lie.JointWeights

/-!
# Ideals inside the complexified compact Lie algebra

The orthogonal complement of an ideal is again an ideal and commutes
with it. Projecting joint weight vectors gives the weight decomposition
on any ideal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Matrix NormedSpace
open scoped Matrix.Norms.Frobenius

namespace TopologyByExample.MaltsevCompact.Lie

attribute [local instance 100] LieRing.ofAssociativeRing

variable {ι : Type} [Fintype ι] [DecidableEq ι] {S : Closed ι}

attribute [local instance] tracePair

open scoped InnerProductSpace

variable {I : Submodule ℂ (Mat ι)}

/-- Trivial centre of the complexification. -/
def CentreFree (S : Closed ι) : Prop :=
  ∀ ⦃X⦄, X ∈ S.cx → (∀ Y ∈ S.cx, ⁅Y, X⁆ = (0 : Mat ι)) → X = 0

/-- A complex Lie ideal described in the ambient matrix algebra. -/
structure MatrixIdeal (S : Closed ι) (I : Submodule ℂ (Mat ι)) : Prop where
  le : I ≤ S.cx
  bracket : ∀ ⦃X⦄, X ∈ S.cx → ∀ ⦃Y⦄, Y ∈ I → ⁅X, Y⁆ ∈ I

namespace MatrixIdeal

variable (h : MatrixIdeal S I) {X Y : Mat ι} {T : Cartan S}

include h

theorem right (hx : X ∈ I) (hy : Y ∈ S.cx) : ⁅X, Y⁆ ∈ I := by
  rw [← lie_skew]
  exact I.neg_mem (h.bracket hy hx)

theorem perp : MatrixIdeal S (S.cx ⊓ Iᗮ) where
  le := inf_le_left
  bracket _ hx _ hy := ⟨S.cx_bracket hx hy.1,
    bracket_orthogonal (h.bracket (S.cx_adjoint hx)) hy.2⟩

theorem cross (hx : X ∈ I) (hy : Y ∈ S.cx ⊓ Iᗮ) : ⁅X, Y⁆ = (0 : Mat ι) := by
  have hp := h.perp.bracket (h.le hx) hy
  exact (@inner_self_eq_zero ℂ _ _ _ _ _).mp (hp.2 _ (h.right hx hy.1))

theorem perp_ne_bot (hp : I ≠ S.cx) : S.cx ⊓ Iᗮ ≠ ⊥ := by
  intro he
  apply hp
  refine le_antisymm h.le fun X hx ↦ ?_
  have hz : X - I.starProjection X ∈ S.cx ⊓ Iᗮ :=
    ⟨S.cx.sub_mem hx (h.le (I.starProjection_apply_mem _)),
      Submodule.sub_starProjection_mem_orthogonal _⟩
  rw [he, Submodule.mem_bot, sub_eq_zero] at hz
  exact hz.symm ▸ I.starProjection_apply_mem X

theorem centre (hc : CentreFree S) (hx : X ∈ I) (hp : ∀ Y ∈ I, ⁅Y, X⁆ = (0 : Mat ι)) :
    X = 0 := by
  refine hc (h.le hx) fun Y hy ↦ ?_
  have hs : Y - I.starProjection Y ∈ S.cx ⊓ Iᗮ :=
    ⟨S.cx.sub_mem hy (h.le (I.starProjection_apply_mem _)),
      Submodule.sub_starProjection_mem_orthogonal _⟩
  have he := h.cross hx hs
  rw [← lie_skew, neg_eq_zero, sub_lie, hp _ (I.starProjection_apply_mem _), sub_zero] at he
  exact he

theorem project {α : T.Weight} (hx : T.HasWeight α X) :
    T.HasWeight α (I.starProjection X) := by
  refine ⟨h.le (I.starProjection_apply_mem X), fun A ↦ ?_⟩
  rw [← project_bracket (h.bracket (T.mem A)) (h.bracket (S.cx_adjoint (T.mem A))),
    hx.bracket, map_smul]

theorem weights_span (T : Cartan S) (W : Submodule ℂ (Mat ι))
    (hw : ∀ α : T.Weight, ∀ X ∈ I, X ≠ 0 → T.HasWeight α X → X ∈ W) : I ≤ W := by
  let p := I.starProjection.toLinearMap.comp S.cx.subtype
  have ht : ⨆ χ, T.joint χ ≤ W.comap p := by
    refine iSup_le fun χ v hv ↦ ?_
    obtain ⟨α, hα⟩ := Cartan.joint_weight hv
    change I.starProjection v.val ∈ W
    by_cases hn : I.starProjection v.val = 0
    · rw [hn]
      exact W.zero_mem
    exact hw α _ (I.starProjection_apply_mem _) hn (h.project hα)
  rw [T.joint_top] at ht
  intro X hx
  have he : I.starProjection X ∈ W :=
    ht (show (⟨X, h.le hx⟩ : S.cx) ∈ ⊤ from Submodule.mem_top)
  rwa [Submodule.starProjection_eq_self_iff.mpr hx] at he

theorem weight_of_eigen (A : T.space) (hx : X ∈ I) (hn : X ≠ 0)
    {z : ℂ} (he : ⁅A.val, X⁆ = z • X) :
    ∃ α : T.Weight, (α A : ℂ) = z ∧ ∃ Y ∈ I, Y ≠ 0 ∧ T.HasWeight α Y := by
  by_contra h'
  let W := (Submodule.span ℂ {X})ᗮ
  have ht : I ≤ W := by
    refine h.weights_span T W fun α Y hy hny hα ↦ ?_
    have hz : (α A : ℂ) ≠ z := fun e ↦ h' ⟨_, e, _, hy, hny, hα⟩
    have e := inner_bracket A.val Y X
    rw [(T.herm A).eq, hα.bracket, he, inner_smul_left, inner_smul_right,
      Complex.conj_ofReal] at e
    have ho : inner ℂ Y X = 0 := (mul_eq_mul_right_iff.mp e).resolve_left hz
    exact Submodule.mem_orthogonal_singleton_iff_inner_left.mpr ho
  exact hn ((@inner_self_eq_zero ℂ _ _ _ _ _).mp
    ((ht hx) X (Submodule.subset_span (Set.mem_singleton X))))

end MatrixIdeal

end TopologyByExample.MaltsevCompact.Lie
