/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SmallEnvelope

/-!
# Neighbourhood bounds in the small envelope

A neighbourhood of the tip leaves at most countably many original points
and a subset of one small ultrafilter test in the remainder. At an ultrafilter
containing a small set, a single positive test with a countable compact set
removed suffices to refine any neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace Filter

namespace TopologyByExample.SmallEnvelope

variable {X : Type} {W : Set (SmallEnvelope X)}

private theorem hat_subset {A B : Set X} (h : A ⊆ B) : hat A ⊆ hat B := by
  rintro _ ⟨u, hu, rfl⟩
  exact ⟨u, mem_of_superset hu h, rfl⟩

/-- A neighbourhood of the tip misses countably many old points. Its complement
in the remainder is contained in the ultrafilters on one small set. -/
theorem tip_bounds [TopologicalSpace X] (ho : IsOpen W) (ht : tip ∈ W) :
    ∃ D : Set X, Small D ∧ (old ⁻¹' Wᶜ).Countable ∧ rest X ⊆ W ∪ hat D := by
  change GenerateOpen {s | Subbasic s} W at ho
  induction ho with
  | basic W h =>
    change Subbasic W at h
    cases h with
    | orig U _ => simp at ht
    | pos A _ U _ _ => simp [plus] at ht
    | avoid K _ hc =>
      refine ⟨∅, Small.empty, ?_, fun z hz ↦ Or.inl ?_⟩
      · exact hc.mono fun x hx ↦ by simpa using hx
      · exact fun h ↦ hz (image_subset_range old K h)
    | neg A ha =>
      refine ⟨A, ha, ?_, fun z hz ↦ or_iff_not_imp_right.mpr ?_⟩
      · exact ha.1.mono fun x hx ↦ by simpa [minus] using hx
      · exact fun h ↦ not_or.mpr ⟨fun k ↦ hz (image_subset_range old A k), h⟩
  | univ => exact ⟨∅, Small.empty, by simp, fun _ _ ↦ Or.inl trivial⟩
  | inter U V _ _ ihu ihv =>
    obtain ⟨A, ha, hcu, hu⟩ := ihu ht.1
    obtain ⟨B, hb, hcv, hv⟩ := ihv ht.2
    refine ⟨A ∪ B, ha.union hb, ?_, fun z hz ↦ ?_⟩
    · rw [compl_inter, preimage_union]
      exact hcu.union hcv
    rcases hu hz with h | h
    · exact (hv hz).imp (fun k ↦ ⟨h, k⟩) (fun k ↦ hat_subset subset_union_right k)
    · exact Or.inr (hat_subset subset_union_left h)
  | sUnion S _ ih =>
    obtain ⟨U, hu, hx⟩ := ht
    obtain ⟨A, ha, hc, hr⟩ := ih U hu hx
    exact ⟨A, ha, hc.mono (preimage_mono (compl_subset_compl.mpr (subset_sUnion_of_mem hu))),
      hr.trans (union_subset_union (subset_sUnion_of_mem hu) Subset.rfl)⟩

private theorem refine_test {A B U V K L : Set X} (ha : A ⊆ B) (hu : U ⊆ V) (hk : K ⊆ L) :
    plus A U \ (old '' L) ⊆ plus B V \ (old '' K) :=
  fun _ h ↦ ⟨union_subset_union (image_mono hu) (hat_subset ha) h.1,
    fun k ↦ h.2 (image_mono hk k)⟩

private theorem refine_minus (D A : Set X) : plus (D ∩ Aᶜ) Aᶜ ⊆ minus A := by
  rintro _ (⟨x, hx, rfl⟩ | ⟨u, hu, rfl⟩)
  · simpa [minus] using hx
  · have h : Aᶜ ∈ u := mem_of_superset hu inter_subset_right
    simpa [minus] using (Ultrafilter.compl_mem_iff_notMem.mp h)

/-- At an ultrafilter containing a small set, positive tests with a countable
compact subset of the original space removed give a neighbourhood basis. -/
theorem added_basis [TopologicalSpace X] (ho : IsOpen W) {D : Set X} (hd : Small D)
    {u : Ultrafilter X} (hu : D ∈ u) (hw : added u ∈ W) :
    ∃ A V K : Set X, Small A ∧ A ⊆ D ∧ A ∈ u ∧ IsOpen V ∧ A ⊆ V ∧
      IsCompact K ∧ K.Countable ∧ plus A V \ (old '' K) ⊆ W := by
  change GenerateOpen {s | Subbasic s} W at ho
  induction ho with
  | basic W h =>
    change Subbasic W at h
    cases h with
    | orig U _ => simp at hw
    | avoid K hk hc =>
      exact ⟨D, univ, K, hd, Subset.rfl, hu, isOpen_univ, subset_univ _, hk, hc, fun _ h ↦ h.2⟩
    | neg B hb =>
      have hn : B ∉ u := by simpa [minus] using hw
      refine ⟨D ∩ Bᶜ, Bᶜ, ∅, hd.subset inter_subset_left, inter_subset_left,
        inter_mem hu (Ultrafilter.compl_mem_iff_notMem.mpr hn), hb.closed.isOpen_compl,
        inter_subset_right, isCompact_empty, countable_empty, ?_⟩
      exact sdiff_subset.trans (refine_minus D B)
    | pos B _ U ho hsub =>
      have hB : B ∈ u := by simpa [plus] using hw
      refine ⟨D ∩ B, U, ∅, hd.subset inter_subset_left, inter_subset_left, inter_mem hu hB,
        ho, inter_subset_right.trans hsub, isCompact_empty, countable_empty, ?_⟩
      exact sdiff_subset.trans (union_subset_union Subset.rfl (hat_subset inter_subset_right))
  | univ =>
    exact ⟨D, univ, ∅, hd, Subset.rfl, hu, isOpen_univ, subset_univ _, isCompact_empty,
      countable_empty, subset_univ _⟩
  | inter U V _ _ ihu ihv =>
    obtain ⟨A, P, K, ha, had, hau, hp, hap, hk, hck, hs⟩ := ihu hw.1
    obtain ⟨B, Q, L, _, _, hbu, hq, hbq, hl, hcl, ht⟩ := ihv hw.2
    refine ⟨A ∩ B, P ∩ Q, K ∪ L, ha.subset inter_subset_left, inter_subset_left.trans had,
      inter_mem hau hbu, hp.inter hq, inter_subset_inter hap hbq, hk.union hl,
      hck.union hcl, subset_inter ?_ ?_⟩
    · exact (refine_test inter_subset_left inter_subset_left subset_union_left).trans hs
    · exact (refine_test inter_subset_right inter_subset_right subset_union_right).trans ht
  | sUnion S _ ih =>
    obtain ⟨U, hU, hx⟩ := hw
    obtain ⟨A, P, K, ha, had, hau, hp, hap, hk, hck, hs⟩ := ih U hU hx
    exact ⟨A, P, K, ha, had, hau, hp, hap, hk, hck, hs.trans (subset_sUnion_of_mem hU)⟩

end TopologyByExample.SmallEnvelope
