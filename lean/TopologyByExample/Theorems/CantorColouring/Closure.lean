/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CantorColouring.Chain
public import TopologyByExample.Theorems.Consolidated.GeneralLayer013

/-!
# The easy cardinal step in the Cantor partition argument

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CantorColouring

open Set Filter Topology TopologicalSpace Cardinal

open CardinalFunctions.CountableSpread

variable {X : Type} [TopologicalSpace X]

/-- The smallest sequentially closed superset. -/
def hull (D : Set X) : Set X := {x | ∀ U, D ⊆ U → IsSeqClosed U → x ∈ U}

theorem subset_hull (D : Set X) : D ⊆ hull D :=
  fun _ hx _ hs _ ↦ hs hx

theorem hull_mono : Monotone (hull (X := X)) :=
  fun _ _ hs _ h U hu hc ↦ h U (hs.trans hu) hc

theorem closed_hull (D : Set X) : IsSeqClosed (hull D) :=
  fun _ _ h ht U hu hc ↦ hc (fun n ↦ h n U hu hc) ht

theorem mk_hull [T2Space X] [Nonempty X] {D : Set X} {μ : Cardinal}
    (hm : ℵ₀ ≤ μ) (he : μ ^ ℵ₀ = μ) (hd : #D ≤ μ) : #(hull D) ≤ μ := by
  let F (s : ℕ → X) := insert (limUnder atTop s) D
  have hF (s) : #(F s) ≤ μ :=
    mk_insert_le.trans (add_le_of_le hm hd (one_le_aleph0.trans hm))
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨H, hx, hc, hs⟩ := exists_closed_under hm he F hF x
  have h : D ⊆ H := fun y hy ↦ hs (fun _ ↦ x) (fun _ ↦ hx) (Or.inr hy)
  have h' : IsSeqClosed H := by
    intro s y hmem ht
    rw [← ht.limUnder_eq]
    exact hs s hmem (mem_insert _ _)
  exact (mk_le_mk_of_subset (show hull D ⊆ H from fun _ hu ↦ hu H h h')).trans hc

theorem of_subtype (A : Set X) (h : Splittable (univ : Set A)) : Splittable A := by
  classical
  obtain ⟨c, hc⟩ := h
  refine ⟨fun x ↦ if h : x ∈ A then c ⟨x, h⟩ else false, fun f hf hs ↦ ?_⟩
  let g : Cantor → A := fun z ↦ ⟨f z, hs (mem_range_self z)⟩
  have hg : IsEmbedding g := (IsEmbedding.subtypeVal.of_comp_iff (f := g)).mp hf
  obtain ⟨x, y, he⟩ := hc g hg (subset_univ _)
  refine ⟨x, y, ?_⟩
  simp only [dite_eq_left (hs (mem_range_self x)), dite_eq_left (hs (mem_range_self y))]
  exact he

/-- All cardinals strictly below this one admit a small upper bound closed under
countable powers. -/
def Below (κ₀ : Cardinal) : Prop :=
  ∀ κ < κ₀, ∃ μ < κ₀, ℵ₀ ≤ μ ∧ μ ^ ℵ₀ = μ ∧ κ ≤ μ

theorem of_below [T2Space X] (hX : ℵ₀ ≤ #X) (hb : Below #X)
    (ih : ∀ A : Set X, #A < #X → Splittable A) : Splittable (univ : Set X) := by
  have : Infinite X := infinite_iff.mpr hX
  let L := (ord #X).ToType
  have hL : #L = #X := mk_ord_toType _
  obtain ⟨e⟩ : Nonempty (L ≃ X) := Cardinal.eq.mp hL
  let P (i : L) := hull (e '' Iic i)
  refine of_chain P (fun _ _ h ↦ hull_mono (image_mono (Iic_subset_Iic.mpr h)))
    (fun _ ↦ closed_hull _) (fun x ↦ ?_) (fun i ↦ ih _ ?_)
  · exact ⟨e.symm x, subset_hull _ ⟨e.symm x, self_mem_Iic, e.apply_symm_apply x⟩⟩
  · have hi := mk_Iic_lt i (by rw [hL]; exact (Ordinal.type_toType _).symm)
      (hX.trans_eq hL.symm)
    obtain ⟨μ, hμ, hm, he, hd⟩ := hb _ (hi.trans_eq hL)
    exact (mk_hull hm he (mk_image_le.trans hd)).trans_lt hμ

end TopologyByExample.CantorColouring
