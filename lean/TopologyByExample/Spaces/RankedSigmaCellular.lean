/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedSigmaTraces
public import TopologyByExample.Cardinals.Basic

/-!
# A cellularity bound from countable tests

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.RankedSigma

open RankedP

variable {I : Type} {F : Set (Set I)} {W : Set I}

theorem intersect_boxes (ha : parts W ⊆ F) (hs : ∀ S ∈ F, S ⊆ W)
    {x y : Row F} {K L : Set I} (hk : K.Countable) (hl : L.Countable)
    (he : Agree y.val x.val (K ∩ L)) : (box x K ∩ box y L).Nonempty := by
  let S := x.val ∩ K ∪ y.val ∩ L
  have hm : S ∈ parts W :=
    ⟨(hk.mono inter_subset_right).union (hl.mono inter_subset_right),
    union_subset (inter_subset_left.trans (hs _ x.mem)) (inter_subset_left.trans (hs _ y.mem))⟩
  refine ⟨⟨S, ha hm⟩, fun i hi ↦ ?_, fun i hi ↦ ?_⟩
  · exact ⟨fun h ↦ h.elim And.left (fun t ↦ (he i ⟨hi, t.2⟩).mp t.1),
      fun h ↦ Or.inl ⟨h, hi⟩⟩
  exact ⟨fun h ↦ h.elim (fun t ↦ (he i ⟨t.2, hi⟩).mpr t.1) And.left,
    fun h ↦ Or.inr ⟨h, hi⟩⟩

/-- Including all countable subsets gives the upper bound regardless of the sizes
of the other supports. -/
theorem cellular_le (ha : parts W ⊆ F) (hs : ∀ S ∈ F, S ⊆ W) :
    Cardinals.cellularity (Row F) ≤ 𝔠 := by
  apply (Cardinals.cellularity_le_iff aleph0_le_continuum).mpr
  intro U ho hd
  choose x hx using fun i : U ↦ (ho i.val i.property).2
  choose K hk ht using fun i : U ↦ RankedP.isOpen_iff.mp (ho i.val i.property).1 _ (hx i)
  obtain ⟨M, D, hD, hsD, hr⟩ := trace_hull (fun i ↦ (x i).val) K (fun i ↦ countable_le (hk i))
  suffices he : D = Set.univ by rwa [he, mk_univ] at hD
  apply eq_univ_of_forall
  intro i
  obtain ⟨j, hj, hji⟩ := hr (K i ∩ M) ⟨(hk i).mono inter_subset_left, inter_subset_right⟩ i
  obtain ⟨z, hz, hz'⟩ := intersect_boxes ha hs (x := x i) (y := x j) (hk i) (hk j)
    (hji.mono (inter_subset_inter_right _ (hsD _ hj)))
  have he : i = j := by
    apply Subtype.ext
    by_contra hne
    exact Set.disjoint_left.mp (hd i.property j.property hne) (ht i hz) (ht j hz')
  exact he.symm ▸ hj

theorem cellular_eq (ha : parts W ⊆ F) (hs : ∀ S ∈ F, S ⊆ W)
    {K : Set I} (hk : K ∈ parts W) (he : #K = ℵ₀) :
    Cardinals.cellularity (Row F) = 𝔠 := by
  refine le_antisymm (cellular_le ha hs) ?_
  let x (s : 𝒫 K) : Row F := ⟨s.val, ha ⟨hk.1.mono s.property, s.property.trans hk.2⟩⟩
  let U (s : 𝒫 K) := box (x s) K
  have unique {s t : 𝒫 K} {y : Row F} (h : y ∈ U s) (h' : y ∈ U t) : s = t := by
    apply Subtype.ext
    ext i
    exact ⟨fun hi ↦ (h' i (s.property hi)).mp ((h i (s.property hi)).mpr hi),
      fun hi ↦ (h i (t.property hi)).mp ((h' i (t.property hi)).mpr hi)⟩
  have hi : Function.Injective U := fun s _ h ↦ unique (y := x s) mem_box
    (h ▸ (show x s ∈ U s from mem_box))
  rw [← two_power_aleph0, ← he, ← mk_powerset, ← mk_range_eq U hi]
  apply Cardinals.mk_le_cellularity
  · rintro _ ⟨s, rfl⟩
    exact ⟨(box_clopen _ hk.1).isOpen, x s, mem_box⟩
  rintro _ ⟨s, rfl⟩ _ ⟨t, rfl⟩ hne
  exact Set.disjoint_left.mpr fun _ h h' ↦ hne (congrArg U (unique h h'))

end TopologyByExample.RankedSigma
