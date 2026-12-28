/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.ClosureCovers
public import TopologyByExample.Theorems.CountableCompactSubsets
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.Disconnectedness

/-!
# An endpoint approached through isolated ordinals

At the endpoint of the countable ordinals retain only the isolated
ordinals from each tail. One cover member still has a whole tail in
its closure, but all compact subsets of the refinement are countable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OrdinalEndpoint

/-- The countable ordinals with one extra point. -/
inductive Point
  /-- An ordinal in the open copy. -/
  | old (x : OmegaOne)
  /-- The new endpoint. -/
  | apex

open Point

instance : Nontrivial Point := ⟨old ⊥, apex, by simp⟩

/-- The isolated ordinals. -/
def isolated : Set OmegaOne := {x | IsOpen ({x} : Set OmegaOne)}

private theorem isolated_dense : Dense isolated := by
  intro x
  refine mem_closure_iff.mpr fun U ho hx ↦ ?_
  obtain ⟨y, hy, V, hv, hs⟩ :=
    scatteredSpace_iff_exists_isolated.mp OmegaOne.scatteredSpace U ⟨x, hx⟩
  refine ⟨y, hy, ?_⟩
  change IsOpen ({y} : Set OmegaOne)
  apply isOpen_iff_mem_nhds.mpr
  rintro _ rfl
  exact mem_of_superset (inter_mem hv (ho.mem_nhds hy)) hs

instance : TopologicalSpace Point where
  IsOpen U := IsOpen (old ⁻¹' U) ∧
    (apex ∈ U → ∃ b, Ioi b ∩ isolated ⊆ old ⁻¹' U)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ ⟨⊥, subset_univ _⟩⟩
  isOpen_inter _ _ hu hv := by
    refine ⟨hu.1.inter hv.1, fun h ↦ ?_⟩
    obtain ⟨a, ha⟩ := hu.2 h.1
    obtain ⟨b, hb⟩ := hv.2 h.2
    exact ⟨max a b, fun _ hx ↦ ⟨ha ⟨(lt_of_le_of_lt (le_max_left a b) (mem_Ioi.mp hx.1)), hx.2⟩,
      hb ⟨(lt_of_le_of_lt (le_max_right a b) (mem_Ioi.mp hx.1)), hx.2⟩⟩⟩
  isOpen_sUnion S hs := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (hs U hu).1
    rintro ⟨U, hu, hx⟩
    obtain ⟨b, hb⟩ := (hs U hu).2 hx
    exact ⟨b, hb.trans (preimage_mono (subset_sUnion_of_mem hu))⟩

/-- The old ordinals keep their order topology. -/
theorem embedding : IsOpenEmbedding old := by
  have hi : Function.Injective old := fun _ _ h ↦ old.inj h
  refine .of_continuous_injective_isOpenMap (continuous_def.mpr fun _ hu ↦ hu.1) hi fun U hu ↦ ?_
  exact ⟨by rwa [preimage_image_eq _ hi], by simp⟩

private theorem initial_open (b : OmegaOne) : IsOpen (old '' Iic b) :=
  embedding.isOpenMap _ (OmegaOne.isOpen_Iic b)

private theorem initial_compact (b : OmegaOne) : IsCompact (old '' Iic b) :=
  (OmegaOne.isCompact_Iic b).image embedding.continuous

private theorem tail_open (b : OmegaOne) : IsOpen (old '' Iic b)ᶜ := by
  refine ⟨?_, fun _ ↦ ⟨b, ?_⟩⟩
  · rw [preimage_compl, preimage_image_eq _ embedding.injective]
    exact isClosed_Iic.isOpen_compl
  rw [preimage_compl, preimage_image_eq _ embedding.injective, compl_Iic]
  exact inter_subset_left

instance : T2Space Point where
  t2 x y h := by
    cases x <;> cases y
    · rename_i a b
      obtain ⟨U, V, hu, hv, ha, hb, hd⟩ := t2_separation
        (show a ≠ b from fun e ↦ h (congrArg old e))
      exact ⟨_, _, embedding.isOpenMap U hu, embedding.isOpenMap V hv, mem_image_of_mem _ ha,
        mem_image_of_mem _ hb, disjoint_image_of_injective embedding.injective hd⟩
    · rename_i a
      exact ⟨_, _, initial_open a, tail_open a, mem_image_of_mem _ self_mem_Iic,
        by simp, disjoint_compl_right⟩
    · rename_i b
      exact ⟨_, _, tail_open b, initial_open b, by simp, mem_image_of_mem _ self_mem_Iic,
        disjoint_compl_left⟩
    exact (h rfl).elim

instance : ScatteredSpace Point := by
  have := OmegaOne.scatteredSpace
  apply scatteredSpace_iff_exists_isolated.mpr
  intro S hs
  by_cases h : (S ∩ range old).Nonempty
  · exact ScatteredSpace.exists_isolated_of_isOpenEmbedding embedding h
  have he : S ⊆ {apex} := by
    rintro (x | _) hx
    · exact (h ⟨_, hx, mem_range_self x⟩).elim
    exact rfl
  obtain ⟨x, hx⟩ := hs
  obtain rfl : x = apex := he hx
  exact ⟨_, hx, univ, univ_mem, inter_subset_right.trans he⟩

/-- The closure of a neighbourhood of the endpoint covers an entire tail. -/
theorem tail_closure {U : Set Point} (hu : IsOpen U) (ha : apex ∈ U) :
    ∃ b, old '' Ioi b ⊆ closure U := by
  obtain ⟨b, hb⟩ := hu.2 ha
  refine ⟨b, image_subset_iff.mpr fun x hx ↦ mem_closure_iff.mpr ?_⟩
  intro V hv hm
  obtain ⟨y, ⟨hy, hy'⟩, hi⟩ := isolated_dense.inter_open_nonempty _
    (hv.1.inter isOpen_Ioi) ⟨x, hm, hx⟩
  exact ⟨old y, hy, hb ⟨hy', hi⟩⟩

/-- One member covers the tail by its closure and a compact initial segment remains. -/
theorem hClosed : HClosedSpace Point := by
  refine ⟨inferInstance, fun 𝒰 ho hc ↦ ?_⟩
  obtain ⟨U, hu, ha⟩ := mem_sUnion.mp (hc.symm ▸ mem_univ apex : apex ∈ ⋃₀ 𝒰)
  obtain ⟨b, hb⟩ := tail_closure (ho _ hu) ha
  obtain ⟨F, hf, hf', hs⟩ := (initial_compact b).elim_finite_subcover_image
    (c := fun V ↦ V) ho (by rw [← sUnion_eq_biUnion, hc]; exact subset_univ _)
  refine ⟨insert U F, insert_subset hu hf, hf'.insert _, ?_⟩
  rintro (x | _)
  · rcases le_or_gt x b with h | h
    · obtain ⟨V, hv, hm⟩ := mem_iUnion₂.mp (hs (mem_image_of_mem old h))
      exact ⟨V, .inr hv, subset_closure hm⟩
    exact ⟨U, .inl rfl, hb (mem_image_of_mem old h)⟩
  exact ⟨U, .inl rfl, subset_closure ha⟩

/-- Countably many old points are bounded, hence have compact closure even after adding the
endpoint. -/
theorem omegaBounded (S : Set Point) (hs : S.Countable) : IsCompact (closure S) := by
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (hs.preimage embedding.injective)
  have h : S ⊆ insert apex (old '' Iic b) := by
    rintro (x | _) hx
    · exact Or.inr (mem_image_of_mem old (show x ∈ Iic b from hb hx))
    exact .inl rfl
  have hk := (initial_compact b).insert apex
  exact hk.of_isClosed_subset isClosed_closure (closure_minimal h hk.isClosed)

private theorem endpoint_open : IsOpen (insert apex (old '' isolated)) := by
  have ho : IsOpen isolated := by
    apply isOpen_iff_mem_nhds.mpr
    intro x hx
    exact mem_of_superset ((show IsOpen ({x} : Set OmegaOne) from hx).mem_nhds rfl)
      (singleton_subset_iff.mpr hx)
  refine ⟨?_, fun _ ↦ ⟨⊥, fun y hy ↦ Or.inr (mem_image_of_mem old hy.2)⟩⟩
  have he : old ⁻¹' insert apex (old '' isolated) = isolated := by ext; simp
  rwa [he]

private theorem bounded_nonisolated {K : Set Point} (hk : IsCompact K) :
    ∃ b, (old ⁻¹' K) \ isolated ⊆ Iic b := by
  have hs : K \ insert apex (old '' isolated) ⊆ range old := by
    rintro (x | _) hx
    · exact mem_range_self x
    exact (hx.2 (.inl rfl)).elim
  have hc := (embedding.isInducing.isCompact_preimage_iff hs).mpr (hk.diff endpoint_open)
  obtain ⟨b, hb⟩ := hc.bddAbove
  refine ⟨b, fun x hx ↦ hb ⟨hx.1, ?_⟩⟩
  simpa using hx.2

private theorem finite_closed_isolated {S : Set OmegaOne} (hs : IsClosed S)
    (hi : S ⊆ isolated) : S.Finite := by
  by_contra h
  let e := (show S.Infinite from h).natEmbedding S
  let A := range fun n ↦ (e n : OmegaOne)
  have ha : A.Infinite := infinite_range_of_injective (Subtype.val_injective.comp e.injective)
  have hc := OmegaOne.omegaBounded A (countable_range _)
  apply ha
  apply (hc.finite _).subset subset_closure
  have hsub : closure A ⊆ S := closure_minimal (range_subset_iff.mpr fun n ↦ (e n).property) hs
  exact isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦
    ⟨{x}, hi (hsub hx), inter_eq_left.mpr (singleton_subset_iff.mpr hx)⟩

/-- In every compact subset the old ordinals form a countable set. -/
theorem compactSetsCountable : CompactSetsCountable Point := by
  intro K hk
  obtain ⟨b, hb⟩ := bounded_nonisolated hk
  have hc : IsClosed ((old ⁻¹' K) \ Iic b) :=
    (hk.isClosed.preimage embedding.continuous).sdiff (OmegaOne.isOpen_Iic b)
  have hf := finite_closed_isolated hc fun _ hx ↦ by
    by_contra hn
    exact hx.2 (hb ⟨hx.1, hn⟩)
  have h : (old ⁻¹' K).Countable := ((OmegaOne.countable_Iic b).union hf.countable).mono
    fun _ hx ↦ or_iff_not_imp_left.mpr fun hn ↦ ⟨hx, hn⟩
  apply ((h.image old).insert apex).mono
  rintro (x | _) hx
  · exact .inr (mem_image_of_mem old hx)
  exact .inl rfl

/-- Every neighbourhood of the endpoint meets the old ordinals, but no countable set of
ordinals accumulates there. -/
theorem not_countablyTight : ¬ CountablyTightSpace Point := by
  intro h
  have ha : apex ∈ closure (range old) := by
    refine mem_closure_iff.mpr fun U hu hm ↦ ?_
    obtain ⟨b, hb⟩ := hu.2 hm
    obtain ⟨y, hy⟩ := exists_gt b
    obtain ⟨x, hx, hi⟩ := isolated_dense.inter_open_nonempty _ isOpen_Ioi ⟨y, hy⟩
    exact ⟨old x, hb ⟨hx, hi⟩, mem_range_self x⟩
  obtain ⟨C, hc, hn, hm⟩ := h.out _ _ ha
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (hn.preimage embedding.injective)
  obtain ⟨x, hx, hx'⟩ := mem_closure_iff.mp hm _ (tail_open b) (by simp)
  obtain ⟨y, rfl⟩ := hc hx'
  exact hx (mem_image_of_mem old (show y ∈ Iic b from hb hx'))

end TopologyByExample.OrdinalEndpoint
