/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Theorems.Banach.Selection.Continuous
import TopologyByExample.Theorems.Banach.Selection.Michael

/-!
# Prescribing approximate selections on a closed subset

For a collectionwise normal domain, a field which is upper
hemicontinuous at its noncompact values admits exact extension
of partial selections. Approximate selections on a closed subset
can first be refined by intersecting with an open ball, then
extended to the whole space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Filter Topology

namespace TopologyByExample

variable {X E : Type*} [TopologicalSpace X] [CollectionwiseNormalSpace X] {s : Set X}

/-- Collectionwise normality is inherited by closed subspaces. -/
theorem CollectionwiseNormalSpace.of_isClosed (hs : IsClosed s) :
    CollectionwiseNormalSpace s := by
  constructor
  intro S hc hd
  let A (i : S) := Subtype.val '' i.val
  have ha (i : S) : IsClosed (A i) := hs.isClosedEmbedding_subtypeVal.isClosedMap _
    (hc i.val i.property)
  have hf : IsDiscreteFamily A := by
    apply isDiscreteFamily_of_pairwiseDisjoint_of_isClosed_biUnion
    · intro i j hij
      exact (hd.pairwiseDisjoint hij).image Subtype.val_injective.injOn
        (subset_univ _) (subset_univ _)
    · intro J
      simpa only [image_iUnion, A] using hs.isClosedEmbedding_subtypeVal.isClosedMap _
        (hd.isClosed_biUnion (fun i ↦ hc i.val i.property) J)
  obtain ⟨U, ho, hu, hp⟩ := CollectionwiseNormalSpace.disjoint_open_expansion A ha hf
  exact ⟨fun i ↦ Subtype.val ⁻¹' U i, fun i ↦ (ho i).preimage continuous_subtypeVal,
    fun i _ hx ↦ hu i (mem_image_of_mem _ hx), fun _ _ hij ↦ (hp hij).preimage _⟩

namespace Banach

variable [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E] {F : X → Set E}

/-- Extend any continuous selection prescribed on a closed subset. -/
theorem exists_selection_extension_of_upper_at_noncompact (hF : LowerHemicontinuous F)
    (hcv : ∀ x, Convex ℝ (F x)) (hne : ∀ x, (F x).Nonempty) (hcl : ∀ x, IsClosed (F x))
    (hu : ∀ x, ¬ IsCompact (F x) → UpperHemicontinuousAt F x)
    (hs : IsClosed s) {f : s → E} (hf : Continuous f) (hm : ∀ x, f x ∈ F x.val) :
    ∃ g : X → E, Continuous g ∧ (∀ x, g x ∈ F x) ∧ ∀ x : s, g x.val = f x := by
  classical
  let G (x : X) := if h : x ∈ s then {f ⟨x, h⟩} else F x
  have hg (x : X) : G x ⊆ F x := by
    unfold G
    split
    · rename_i hx
      exact singleton_subset_iff.mpr (hm ⟨x, hx⟩)
    · exact Subset.rfl
  have hu' (x : X) (hk : ¬ IsCompact (G x)) : UpperHemicontinuousAt G x := by
    have hx : x ∉ s := fun h ↦ hk (by simp [G, h])
    have heq : G x = F x := dite_eq_right hx
    rw [heq] at hk
    apply UpperHemicontinuousAt.of_forall_isOpen
    intro U ho hh
    rw [heq] at hh
    exact (hu x hk |>.forall_isOpen U ho hh).mono fun z hz ↦ (hg z).trans hz
  obtain ⟨g, hc, h⟩ := exists_selection_of_upper_at_noncompact (F := G)
    (lowerHemicontinuous_prescribe hF hs hf hm)
    (fun x ↦ by unfold G; split <;> [exact convex_singleton _; exact hcv x])
    (fun x ↦ by unfold G; split <;> [exact singleton_nonempty _; exact hne x])
    (fun x ↦ by unfold G; split <;> [exact isClosed_singleton; exact hcl x]) hu'
  refine ⟨g, hc, fun x ↦ hg x (h x), fun x ↦ ?_⟩
  simpa only [G, dite_eq_left x.property, mem_singleton_iff] using h x.val

/-- Approximate a prescribed map on a closed subset while selecting
throughout the space. -/
theorem exists_selection_near_on_closed_of_upper_at_noncompact
    (hF : LowerHemicontinuous F) (hcv : ∀ x, Convex ℝ (F x))
    (hne : ∀ x, (F x).Nonempty) (hcl : ∀ x, IsClosed (F x))
    (hu : ∀ x, ¬ IsCompact (F x) → UpperHemicontinuousAt F x)
    (hs : IsClosed s) {f : X → E} (hf : Continuous f) {ε : ℝ}
    (hnear : ∀ x ∈ s, (F x ∩ ball (f x) ε).Nonempty) :
    ∃ g : X → E, Continuous g ∧ (∀ x, g x ∈ F x) ∧ ∀ x ∈ s, dist (g x) (f x) ≤ ε := by
  let := CollectionwiseNormalSpace.of_isClosed hs
  let G (x : s) := F x.val
  let p (x : s) := f x.val
  have hp : Continuous p := hf.comp continuous_subtypeVal
  have hg : LowerHemicontinuous G := by
    rw [lowerHemicontinuous_iff_isOpen_inter_nonempty] at hF ⊢
    exact fun U ho ↦ (hF U ho).preimage continuous_subtypeVal
  have hb : HasOpenCGraph fun x ↦ ball (p x) ε :=
    isOpen_lt (continuous_snd.dist (hp.comp continuous_fst)) continuous_const
  have hk (x : s) : IsCompact (closure (G x ∩ ball (p x) ε)) ∨
      HausdorffUpperAt (fun z ↦ G z ∩ ball (p z) ε) x := by
    by_cases hc : IsCompact (G x)
    · exact Or.inl (hc.of_isClosed_subset isClosed_closure
        (closure_minimal inter_subset_left (hcl _)))
    have hu' : UpperHemicontinuousAt G x := UpperHemicontinuousAt.of_forall_isOpen
      fun U ho h ↦ continuous_subtypeVal.continuousAt ((hu x.val hc).forall_isOpen U ho h)
    exact Or.inr ((hausdorffUpperAt_of_upperHemicontinuousAt hu').inter_ball
      (hcv _) hp.continuousAt (hnear x x.property))
  obtain ⟨u, huc, hum⟩ := (hasSelectionRefinement_of_compact_or_upper
    (hg.inter_hasOpenCGraph hb) (fun x ↦ (hcv x.val).inter (convex_ball _ _))
    (fun x ↦ hnear x x.property) hk).exists_selection_closure
  obtain ⟨g, hc, hm, he⟩ := exists_selection_extension_of_upper_at_noncompact
    hF hcv hne hcl hu hs huc
    (fun x ↦ closure_minimal inter_subset_left (hcl _) (hum x))
  refine ⟨g, hc, hm, fun x hx ↦ ?_⟩
  rw [show g x = u ⟨x, hx⟩ from he ⟨x, hx⟩]
  exact mem_closedBall.mp (closure_ball_subset_closedBall
    (closure_mono inter_subset_right (hum ⟨x, hx⟩)))

end Banach

end TopologyByExample
