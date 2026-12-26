/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Shrinking.SumProjection

/-!
# Fine approximation of projections onto Banach factors

A near-homeomorphism can be cancelled on the right. In particular,
near-homeomorphism of the square projection implies the analogous
statement for every factor whose product with the base is homeomorphic
to the base.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open TopologicalSpace Topology Set Metric
open scoped ZeroAtInfty

namespace TopologyByExample.Banach

open Cardinals

namespace IsNearHomeomorphism

variable {A B C : Type*} [TopologicalSpace A] [TopologicalSpace B] [MetricSpace C]

/-- Precompose by a homeomorphism. -/
theorem precomp {f : B → C} (hf : IsNearHomeomorphism f) (e : A ≃ₜ B) :
    IsNearHomeomorphism (f ∘ e) := by
  intro U ho hd
  obtain ⟨d, hh⟩ := hf U ho hd
  exact ⟨e.trans d, fun p ↦ hh (e p)⟩

/-- If a composite and its first map are near-homeomorphisms,
cancel the first map. -/
theorem cancel {f : A → B} {g : B → C} (h : IsNearHomeomorphism (g ∘ f))
    (hf : IsNearHomeomorphism f) (hg : Continuous g) : IsNearHomeomorphism g := by
  intro U ho hd
  obtain ⟨V, hv, he, hm⟩ := Shrinking.refine_two ho hd
  obtain ⟨e, hh⟩ := h V hv he
  obtain ⟨d, h'⟩ := hf _ (hv.preimage ((hg.prodMap hg).comp continuous_swap)) fun p ↦ he (g p)
  refine ⟨d.symm.trans e, fun b ↦ hm ?_ (hh (d.symm b))⟩
  have hc : (g (d (d.symm b)), g (f (d.symm b))) ∈ V := h' (d.symm b)
  rwa [d.apply_symm_apply] at hc

/-- If the square projection of C is near a homeomorphism, then so
is projection away from any factor absorbed by C. -/
theorem fst_of_absorbs (h : IsNearHomeomorphism (@Prod.fst C C)) (e : C × B ≃ₜ C) :
    IsNearHomeomorphism (@Prod.fst C B) := by
  let a := (Homeomorph.prodAssoc C B C).trans
    ((Homeomorph.refl C).prodCongr ((Homeomorph.prodComm B C).trans e))
  have h₁ : IsNearHomeomorphism (@Prod.fst C B ∘ @Prod.fst (C × B) C) := h.precomp a
  apply h₁.cancel _ continuous_fst
  have h₂ := Shrinking.near_postcomp (h.precomp (e.prodCongr (Homeomorph.refl C))) e.symm
  have he : (e.symm ∘ (@Prod.fst C C ∘ e.prodCongr (Homeomorph.refl C))) =
      @Prod.fst (C × B) C := by
    funext p
    exact e.symm_apply_apply p.1
  rwa [he] at h₂

end IsNearHomeomorphism

/-- The square projection of any infinite-dimensional real Banach
space is a near-homeomorphism. -/
theorem near_fst_self {X : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X] [CompleteSpace X]
    (hi : ¬ FiniteDimensional ℝ X) : IsNearHomeomorphism (@Prod.fst X X) := by
  have : Nontrivial X := Shrinking.nontrivial_of_infinite hi
  have h := Shrinking.near_fst_c0 (E := X × X) hi
    (weight_prod_c0_le (X := X) le_rfl) (c0_prod_absorb X X)
  obtain ⟨e⟩ := Shrinking.homeomorph_c0 (E := X × X) hi
    (weight_prod_c0_le (X := X) le_rfl) (c0_prod_absorb X X)
  exact h.precomp ((Homeomorph.refl X).prodCongr e)

end TopologyByExample.Banach
