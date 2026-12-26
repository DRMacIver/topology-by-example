/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Theorems.Banach.Selection.Avoid
public import TopologyByExample.Theorems.Banach.Selection.Fine
import TopologyByExample.Theorems.Banach.Selection.Michael

/-!
# Selections into convex Gδ subsets of Banach spaces

Let a lower hemicontinuous field over a collectionwise normal domain
take nonempty convex values, each either compact in the target or
equal to the whole target. Passing to the ambient closures gives a
selection in the Banach space. A sequence of perturbations takes it
into the target without losing the selection property. This permits
a continuous error bound relative to any prescribed selection of
the closures.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter

namespace TopologyByExample.Banach

variable {X E : Type*} [TopologicalSpace X] [CollectionwiseNormalSpace X]
  [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
  {Y : Set E} {F : X → Set E}

/-- Approximate any selection of the ambient closed values by a
selection into the convex Gδ. Each value must either be contained
in the target or contain the target. -/
theorem exists_near_selection_into_convex_gdelta (hF : LowerHemicontinuous F)
    (hcv : ∀ x, Convex ℝ (F x)) (hcl : ∀ x, IsClosed (F x))
    (hu : ∀ x, ¬ IsCompact (F x) → UpperHemicontinuousAt F x)
    (hY : Convex ℝ Y) (hG : IsGδ Y) (hsub : ∀ x, F x ⊆ closure Y)
    (hbig : ∀ x, ¬ F x ⊆ Y → Y ⊆ F x)
    {f : X → E} (hf : Continuous f) (hm : ∀ x, f x ∈ F x)
    {d : X → ℝ} (hd : Continuous d) (hp : ∀ x, 0 < d x) :
    ∃ g : X → E, Continuous g ∧ (∀ x, g x ∈ F x ∩ Y) ∧ ∀ x, dist (f x) (g x) ≤ d x := by
  have ha : CanAvoidClosed F Y := fun _ ho hdis _ hc hv _ hdc hdp ↦
    exists_near_selection_avoiding hF hcv hcl hu hY hG hsub hbig ho hdis hc hv hdc hdp
  exact ha.exists_selection hcl hG hf hm hd hp

/-- Selection for compact-or-full fields in a convex Gδ target. -/
theorem exists_selection_into_convex_gdelta (hF : LowerHemicontinuous F)
    (hcv : ∀ x, Convex ℝ (F x)) (hne : ∀ x, (F x).Nonempty)
    (hY : Convex ℝ Y) (hG : IsGδ Y) (hsub : ∀ x, F x ⊆ Y)
    (hk : ∀ x, IsCompact (F x) ∨ F x = Y) :
    ∃ g : X → E, Continuous g ∧ ∀ x, g x ∈ F x := by
  let H (x : X) := closure (F x)
  have hH : LowerHemicontinuous H := lowerHemicontinuous_closure hF
  have hc (x) : Convex ℝ (H x) := (hcv x).closure
  have hs (x) : H x ⊆ closure Y := closure_mono (hsub x)
  have he (x) : (H x = F x ∧ H x ⊆ Y) ∨ (H x = closure Y ∧ F x = Y) := by
    rcases hk x with h | h
    · have heq : H x = F x := h.isClosed.closure_eq
      exact Or.inl ⟨heq, heq.le.trans (hsub x)⟩
    · exact Or.inr ⟨congrArg closure h, h⟩
  have hu (x) (hn : ¬ IsCompact (H x)) : UpperHemicontinuousAt H x := by
    have h : H x = closure Y := by
      rcases hk x with h | h
      · exact (hn (by simpa only [H, h.isClosed.closure_eq] using h)).elim
      · exact congrArg closure h
    refine UpperHemicontinuousAt.of_forall_isOpen fun U _ hU ↦ ?_
    exact Eventually.of_forall fun z ↦ (hs z).trans (h.ge.trans hU)
  have hb (x) (hn : ¬ H x ⊆ Y) : Y ⊆ H x :=
    subset_closure.trans ((he x).resolve_left (fun h ↦ hn h.2)).1.ge
  obtain ⟨f, hf, hm⟩ := exists_selection_of_upper_at_noncompact hH hc
    (fun x ↦ (hne x).mono subset_closure) (fun _ ↦ isClosed_closure) hu
  obtain ⟨g, hg, hgm, -⟩ := exists_near_selection_into_convex_gdelta hH hc
    (fun _ ↦ isClosed_closure) hu hY hG hs hb hf hm continuous_const (fun _ ↦ zero_lt_one)
  refine ⟨g, hg, fun x ↦ ?_⟩
  rcases he x with h | h
  · exact h.1.le (hgm x).1
  · exact h.2.ge (hgm x).2

/-- The subtype form, with open tests taken relative to the target. -/
theorem exists_selection_convex_gdelta_subtype (hY : Convex ℝ Y) (hG : IsGδ Y)
    {Φ : X → Set Y} (hΦ : LowerHemicontinuous Φ)
    (hcv : ∀ x, Convex ℝ (Subtype.val '' Φ x : Set E)) (hne : ∀ x, (Φ x).Nonempty)
    (hk : ∀ x, IsCompact (Φ x) ∨ Φ x = univ) :
    ∃ g : X → Y, Continuous g ∧ ∀ x, g x ∈ Φ x := by
  let F (x : X) := Subtype.val '' Φ x
  have hF : LowerHemicontinuous F := by
    rw [lowerHemicontinuous_iff_isOpen_inter_nonempty] at hΦ ⊢
    intro U ho
    have he : {x | (F x ∩ U).Nonempty} = {x | (Φ x ∩ Subtype.val ⁻¹' U).Nonempty} := by
      ext x
      constructor
      · rintro ⟨_, ⟨z, hz, rfl⟩, hu⟩
        exact ⟨z, hz, hu⟩
      · rintro ⟨z, hz, hu⟩
        exact ⟨z.val, mem_image_of_mem _ hz, hu⟩
    rw [he]
    exact hΦ _ (ho.preimage continuous_subtypeVal)
  have hs (x) : F x ⊆ Y := image_subset_iff.mpr (fun z _ ↦ z.property)
  have hkn (x) : IsCompact (F x) ∨ F x = Y := by
    rcases hk x with h | h
    · exact Or.inl (h.image continuous_subtypeVal)
    · right
      simp [F, h]
  obtain ⟨g, hg, hm⟩ := exists_selection_into_convex_gdelta hF hcv
    (fun x ↦ (hne x).image _) hY hG hs hkn
  refine ⟨fun x ↦ ⟨g x, hs x (hm x)⟩, hg.subtype_mk _, fun x ↦ ?_⟩
  obtain ⟨z, hz, he⟩ := hm x
  change (⟨g x, hs x (hm x)⟩ : Y) ∈ Φ x
  rwa [← (show z = ⟨g x, hs x (hm x)⟩ from Subtype.ext he)]

end TopologyByExample.Banach
