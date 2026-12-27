/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Products
public import TopologyByExample.Theorems.Banach.SubspaceExtension
public import TopologyByExample.Theorems.Banach.Power.Countable
public import TopologyByExample.Theorems.Banach.Shrinking.Density

/-!
# Splitting off a closed set of smaller density

The closed linear span of a set of smaller density still has
smaller density. The quotient therefore retains the ambient density,
so it absorbs another copy of the whole space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter TopologicalSpace

namespace TopologyByExample.Banach

open Cardinals Frechet

universe u v w z

open Cardinal

variable {E : Type u} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- Passing to the closed linear span preserves every infinite bound
on density. -/
theorem density_closed_span_le (A : Set E) :
    density (Submodule.span ℝ A).topologicalClosure ≤ density A := by
  let S := (Submodule.span ℝ A).topologicalClosure
  let i (a : A) : S := ⟨a.val, subset_closure (Submodule.subset_span a.property)⟩
  obtain ⟨D, hd, hc⟩ := exists_dense_mk_le_density A
  have hs : Dense (Submodule.span ℝ (i '' D) : Set S) := by
    intro x
    apply closure_subtype.mpr
    change x.val ∈ closure (↑((Submodule.span ℝ (i '' D)).map S.subtype) : Set E)
    rw [Submodule.map_span, image_image]
    let T := (Submodule.span ℝ (Subtype.val '' D)).topologicalClosure
    have hA : A ⊆ (T : Set E) := by
      intro a ha
      exact closure_mono (Submodule.subset_span (R := ℝ))
        (closure_subtype.mp (hd ⟨a, ha⟩))
    have hle : S ≤ T :=
      Submodule.topologicalClosure_minimal _ (Submodule.span_le.mpr hA)
        (Submodule.isClosed_topologicalClosure _)
    exact hle x.property
  exact (density_le_of_dense_span hs).trans
    (max_le (aleph0_le_density _) (mk_image_le.trans hc))

/-- A common closed linear subspace for the images of two continuous
maps. Its density is no greater than that of their common domain. -/
theorem exists_small_submodule {K : Type u} [TopologicalSpace K] {f g : K → E}
    (hf : Continuous f) (hg : Continuous g) :
    ∃ S : Submodule ℝ E, IsClosed (S : Set E) ∧ density S ≤ density K ∧
      (∀ x, f x ∈ S) ∧ ∀ x, g x ∈ S := by
  let A := range f ∪ range g
  let S := (Submodule.span ℝ A).topologicalClosure
  have ha : A ⊆ (S : Set E) := (Submodule.subset_span (R := ℝ)).trans subset_closure
  refine ⟨S, Submodule.isClosed_topologicalClosure _, (density_closed_span_le A).trans ?_,
    fun x ↦ ha (Or.inl (mem_range_self x)), fun x ↦ ha (Or.inr (mem_range_self x))⟩
  obtain ⟨D, hd, hc⟩ := exists_dense_mk_le_density K
  let f' (x : K) : A := ⟨f x, Or.inl (mem_range_self x)⟩
  let g' (x : K) : A := ⟨g x, Or.inr (mem_range_self x)⟩
  have hD : Dense (f' '' D ∪ g' '' D) := by
    rintro ⟨y, hy⟩
    rcases hy with ⟨x, rfl⟩ | ⟨x, rfl⟩
    · exact closure_mono subset_union_left
        (mem_closure_image (show Continuous f' from hf.subtype_mk _).continuousAt (hd x))
    · exact closure_mono subset_union_right
        (mem_closure_image (show Continuous g' from hg.subtype_mk _).continuousAt (hd x))
  refine (density_le_of_dense hD).trans (max_le (aleph0_le_density _) ?_)
  exact (mk_union_le _ _).trans ((add_le_add (mk_image_le.trans hc)
    (mk_image_le.trans hc)).trans_eq (add_eq_self (aleph0_le_density _)))

variable [CompleteSpace E] (S : Submodule ℝ E) [IsClosed (S : Set E)]

/-- Quotienting by a closed linear subspace of strictly smaller density
leaves the density unchanged. -/
theorem density_quotient_of_lt (h : density S < density E) :
    density (E ⧸ S) = density E := by
  have he := density_homeomorph (normPreservingSplit S)
  rw [density_prod, lift_id, lift_id] at he
  rcases le_total (density S) (density (E ⧸ S)) with ha | ha
  · rwa [max_eq_right ha, eq_comm] at he
  rw [max_eq_left ha] at he
  exact (h.ne he.symm).elim

/-- Split off a second copy of the whole space while fixing the given
subspace in the first coordinate. -/
theorem exists_square_fixing (h : density S < density E) :
    ∃ e : E ≃ₜ E × E, ∀ x ∈ S, e x = (x, 0) := by
  have he := density_quotient_of_lt S h
  have hi : ¬ FiniteDimensional ℝ (E ⧸ S) := by
    refine infiniteDimensional_of_not_separable fun hs ↦ ?_
    exact ((aleph0_le_density _).trans_lt h).ne ((density_eq_aleph0_iff.mpr hs).symm.trans he)
  obtain ⟨a⟩ := banach_homeomorph_prod hi he.ge
  let b := a.symm.trans (Homeomorph.addRight (-(a.symm 0)))
  have hb : b 0 = 0 := add_neg_cancel _
  let d := normPreservingSplit S
  refine ⟨d.trans (((Homeomorph.refl S).prodCongr b).trans
    ((Homeomorph.prodAssoc S (E ⧸ S) E).symm.trans
      (d.symm.prodCongr (Homeomorph.refl E)))), fun x hx ↦ ?_⟩
  have hd : d x = (⟨x, hx⟩, 0) := normPreservingSplit_apply_submodule S ⟨x, hx⟩
  change (d.symm ((d x).1, (b (d x).2).1), (b (d x).2).2) = (x, 0)
  rw [hd]
  change (d.symm (⟨x, hx⟩, (b 0).1), (b 0).2) = (x, 0)
  rw [hb]
  exact Prod.ext ((congrArg d.symm hd.symm).trans (d.symm_apply_apply x)) rfl

end TopologyByExample.Banach
