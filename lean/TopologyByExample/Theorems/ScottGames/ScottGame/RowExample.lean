/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.ScottGame.RowCompact

/-!
# The remaining T₁ example for the W-space study

The open part consisting of the ordinary points is nowhere core-compact
in the ambient sense. The family of cofinite sets of tips disproves
well-filteredness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.ScottGame.RowsT1

open X

theorem not_core : ¬CoreCompactSpace X := by
  intro h
  obtain ⟨U, hu, hx, hw⟩ := h.exists_wayBelowOpen ordinary open_ordinary (pt ⊥ 0) ⟨_, _, rfl⟩
  obtain ⟨i, hi⟩ := (hu.1 ⟨_, hx⟩).exists
  let V n := cut i (pt i n)
  have hc : ordinary ⊆ ⋃₀ (V '' univ) := by
    rintro _ ⟨j, n, rfl⟩
    refine mem_sUnion.mpr ⟨V n, mem_image_of_mem _ trivial, ?_⟩
    by_cases he : j = i
    · exact Or.inl (by rw [he])
    exact Or.inr he
  obtain ⟨F, hf, hfin, he⟩ := hw.2 (V '' univ)
    (by rintro _ ⟨n, _, rfl⟩; exact open_cut _ _ (by simp)) hc
  obtain ⟨N, _, hn, rfl⟩ := hfin.exists_subset_finite_image_eq hf
  obtain ⟨n, h⟩ := hn.exists_notMem
  obtain ⟨_, ⟨m, hm, rfl⟩, ha⟩ := mem_sUnion.mp (he (hi n))
  exact h ((pt.inj (Or.resolve_right ha (not_not.mpr rfl))).2.symm ▸ hm)

theorem spec {x y : X} (h : SpecLE x y) : x = y := by simpa [SpecLE] using h

theorem saturated (S : Set X) : IsSaturated S :=
  isSaturated_iff_forall_specLE.mpr fun _ hx _ h ↦ spec h ▸ hx

theorem not_scott : ¬ScottTopologySpace X := by
  intro h
  have ho : IsOpen ({tip ⊥} : Set X) := by
    apply (h.isOpen_iff_isScottOpenSpec _).mpr
    refine ⟨saturated _, fun D ⟨d, hd⟩ _ s hs hm ↦ ⟨d, hd, ?_⟩⟩
    exact (spec (hs.1 d hd)).symm ▸ hm
  obtain ⟨i, hi⟩ := (ho.1 (singleton_nonempty _)).exists
  exact X.noConfusion (show pt i 0 = tip ⊥ from hi 0)

theorem not_well_filtered : ¬WellFilteredSpace X := by
  classical
  intro h
  let K (F : Finset OmegaOne) := tip '' (F : Set OmegaOne)ᶜ
  have hd : Directed (· ⊇ ·) K :=
    fun F G ↦ ⟨F ∪ G, image_mono (compl_subset_compl.mpr Finset.subset_union_left),
      image_mono (compl_subset_compl.mpr Finset.subset_union_right)⟩
  have hk (F) : IsCompact (K F) := by
    apply compact_of_full
    intro i _
    rw [show {n | pt i n ∈ K F} = ∅ by ext; simp [K]]
    exact finite_empty
  have he : ⋂₀ (range K) ⊆ ∅ := by
    intro x hx
    obtain ⟨i, _, rfl⟩ := mem_sInter.mp hx _ (mem_range_self ∅)
    obtain ⟨j, hj, eq⟩ := mem_sInter.mp hx _ (mem_range_self {i})
    exact hj (tip.inj eq ▸ Finset.mem_singleton_self _)
  obtain ⟨_, ⟨F, rfl⟩, hF⟩ := h.exists_subset_of_sInter_subset _ (range_nonempty K)
    (directedOn_range.mpr hd) (by rintro _ ⟨F, rfl⟩; exact ⟨hk F, saturated _⟩)
      _ isOpen_empty he
  obtain ⟨i, hi⟩ := F.finite_toSet.exists_notMem
  exact hF (mem_image_of_mem tip hi)

/-- The new T₁ profile before taking any sums. -/
theorem example_t1 :
    T1Space X ∧ DSpace X ∧ ¬KCSpace X ∧ ¬WellFilteredSpace X ∧ ¬SoberSpace X ∧
    ¬ScottTopologySpace X ∧ CompactSpace X ∧ CoherentSpace X ∧ ¬CoreCompactSpace X ∧
    BaireSpace X ∧ WSpace X ∧ ¬FirstCountableTopology X :=
  ⟨inferInstance, dSpace_of_t1Space, not_kc, not_well_filtered,
    fun _ ↦ not_well_filtered wellFilteredSpace_of_soberSpace, not_scott, inferInstance,
    inferInstance, not_core, inferInstance, inferInstance, not_first⟩

end TopologyByExample.ScottGame.RowsT1
