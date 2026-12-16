/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Order.WithTop
public import TopologyByExample.Cardinals.StandardCompact
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Cardinal functions at a new last point

Cofinal subsets of the original order give neighbourhood bases at the
last point. Conversely, a cardinal below which all sets are bounded
bounds the π-character, pseudocharacter and tightness from below.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal Set Topology

namespace TopologyByExample.Cardinals.Standard

universe u
variable {I X : Type u} [TopologicalSpace X] {κ : Cardinal.{u}}

/-- Choose finitely many members of a given open cover for each compact piece. -/
theorem lindelofDegree_le_of_compact_cover (hk : ℵ₀ ≤ κ) (hi : #I ≤ κ)
    (K : I → Set X) (hc : ∀ i, IsCompact (K i)) (he : ∀ x, ∃ i, x ∈ K i) :
    lindelofDegree X ≤ κ := by
  rw [lindelofDegree_le_iff hk]
  intro U ho hu
  have hex (i : I) : ∃ V ⊆ U, Set.Finite V ∧ K i ⊆ ⋃₀ V := by
    simpa only [id, Set.sUnion_eq_biUnion] using
      (hc i).elim_finite_subcover_image (c := id) ho
        (by simpa only [id, ← Set.sUnion_eq_biUnion, hu] using subset_univ (K i))
  choose V hv hf hcov using hex
  refine ⟨⋃ i, V i, iUnion_subset hv, (mk_iUnion_le _).trans ?_, eq_univ_of_forall fun x ↦ ?_⟩
  · exact (mul_le_mul' hi (ciSup_le' fun i ↦
      (le_aleph0_iff_set_countable.mpr (hf i).countable).trans hk)).trans_eq (mul_eq_self hk)
  · obtain ⟨i, hi⟩ := he x
    exact sUnion_mono (subset_iUnion V i) (hcov i hi)

variable [LinearOrder X] [OrderTopology X] [Nonempty X]

private theorem exists_tail {U : Set (WithTop X)} (ho : IsOpen U) (ht : ⊤ ∈ U) :
    ∃ a : X, Ioi (a : WithTop X) ⊆ U := by
  obtain ⟨b, hb, hs⟩ := nhds_top_basis.mem_iff.mp (ho.mem_nhds ht)
  obtain ⟨a, rfl⟩ := WithTop.ne_top_iff_exists.mp hb.ne
  exact ⟨a, hs⟩

/-- Use a cofinal subset to bound the character at the new last point. -/
theorem character_withTop_le (hχ : character X ≤ κ) (hi : #I ≤ κ)
    (b : I → X) (hc : ∀ x, ∃ i, x ≤ b i) : character (WithTop X) ≤ κ := by
  have hk := (aleph0_le_character X).trans hχ
  rw [character_le_iff hk]
  intro x
  by_cases ht : x = ⊤
  · subst x
    refine ⟨range (fun i ↦ Ioi (b i : WithTop X)), ?_, ?_, mk_range_le.trans hi⟩
    · rintro _ ⟨i, rfl⟩
      exact ⟨isOpen_Ioi, WithTop.coe_lt_top _⟩
    · intro U ho ht
      obtain ⟨a, ha⟩ := exists_tail ho ht
      obtain ⟨i, h⟩ := hc a
      exact ⟨_, mem_range_self i, (Ioi_subset_Ioi (WithTop.coe_le_coe.mpr h)).trans ha⟩
  obtain ⟨a, rfl⟩ := WithTop.ne_top_iff_exists.mp ht
  obtain ⟨B, ho, hr, hs⟩ := (character_le_iff hk).mp hχ a
  refine ⟨image ((↑) : X → WithTop X) '' B, ?_, ?_, mk_image_le.trans hs⟩
  · rintro _ ⟨u, hu, rfl⟩
    exact ⟨WithTop.isOpenEmbedding_coe.isOpenMap _ (ho _ hu).1, mem_image_of_mem _ (ho _ hu).2⟩
  · intro U hU hx
    obtain ⟨u, hu, hs⟩ := hr _ (hU.preimage WithTop.continuous_coe) hx
    exact ⟨_, mem_image_of_mem _ hu, image_subset_iff.mpr hs⟩

variable [NoMaxOrder X]

private theorem denseRange_withTop : DenseRange ((↑) : X → WithTop X) := by
  intro x
  by_cases ht : x = ⊤
  · subst x
    refine mem_closure_iff.mpr ?_
    intro U ho ht
    obtain ⟨a, ha⟩ := exists_tail ho ht
    obtain ⟨b, hb⟩ := exists_gt a
    exact ⟨_, ha (WithTop.coe_lt_coe.mpr hb), mem_range_self _⟩
  exact subset_closure (WithTop.ne_top_iff_exists.mp ht)

/-- All points of a small set below the last point lie below a common cutoff. -/
theorem withTop_lower (h : ∀ S : Set X, #S < κ → BddAbove S) :
    κ ≤ piCharacter (WithTop X) ∧ κ ≤ tightness (WithTop X) ∧
      κ ≤ pseudocharacter (WithTop X) := by
  have hcl (S : Set X) (hs : #S < κ) :
      (⊤ : WithTop X) ∉ closure (((↑) : X → WithTop X) '' S) := by
    obtain ⟨a, ha⟩ := h S hs
    intro ht
    obtain ⟨_, hlt, x, hx, rfl⟩ :=
      mem_closure_iff.mp ht _ isOpen_Ioi (WithTop.coe_lt_top a)
    exact (WithTop.coe_lt_coe.mp hlt).not_ge (ha hx)
  refine ⟨?_, ?_, ?_⟩
  · by_contra! hn
    obtain ⟨S, hs, ht⟩ := exists_small_accumulating_image denseRange_withTop (⊤ : WithTop X)
    exact hcl S (hs.trans_lt hn) ht
  · by_contra! hn
    obtain ⟨B, hb, hs, ht⟩ := (tightness_le_iff (aleph0_le_tightness _)).mp le_rfl _ _
      (denseRange_withTop (⊤ : WithTop X))
    have hex (b : B) : ∃ x : X, (x : WithTop X) = b.val := hb b.property
    choose f hf using hex
    apply hcl (range f) (mk_range_le.trans_lt (hs.trans_lt hn))
    refine closure_mono ?_ ht
    intro b hb
    exact ⟨_, mem_range_self (⟨b, hb⟩ : B), hf _⟩
  · by_contra! hn
    obtain ⟨U, ho, he, hs⟩ := (pseudocharacter_le_iff (aleph0_le_pseudocharacter _)).mp
      le_rfl (⊤ : WithTop X)
    have ht : (⊤ : WithTop X) ∈ ⋂₀ U := by rw [he]; exact mem_singleton _
    choose f hf using fun u : U ↦ exists_tail (ho _ u.property) (mem_sInter.mp ht _ u.property)
    obtain ⟨a, ha⟩ := h (range f) (mk_range_le.trans_lt (hs.trans_lt hn))
    obtain ⟨b, hb⟩ := exists_gt a
    have hm : (b : WithTop X) ∈ ⋂₀ U := mem_sInter.mpr fun u hu ↦
      hf ⟨u, hu⟩ (WithTop.coe_lt_coe.mpr ((ha (mem_range_self _)).trans_lt hb))
    rw [he, mem_singleton_iff] at hm
    exact WithTop.coe_ne_top hm

assert_standard_axioms lindelofDegree_le_of_compact_cover
assert_standard_axioms character_withTop_le
assert_standard_axioms withTop_lower

end TopologyByExample.Cardinals.Standard
