/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChartOrdinal.NoSigma
public import TopologyByExample.Theorems.EngelkingIntegration

/-!
# Lindelöfness and completeness from intersections of large closed sets

If the space is regular, every point without a countable neighbourhood
is a limit of the cocountable filter. Such a point makes the space
Lindelöf, which in a Tychonoff space implies realcompactness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartOrdinal

variable {X : Type*} [TopologicalSpace X]

/-- A point whose every neighbourhood has countable complement
forces Lindelöfness. -/
theorem lindelof_of_limit {x : X} (h : cocountable ≤ 𝓝 x) : LindelofSpace X := by
  refine ⟨isLindelof_of_countable_subcover ?_⟩
  intro ι U hu hcov
  obtain ⟨i,hi⟩ := mem_iUnion.mp (hcov (mem_univ x))
  have hc := mem_cocountable.mp (h ((hu i).mem_nhds hi))
  obtain ⟨D,hd,he⟩ := hc.isLindelof.elim_countable_subcover U hu
    ((subset_univ _).trans hcov)
  refine ⟨insert i D,hd.insert i,fun y _ ↦ ?_⟩
  by_cases hy : y ∈ U i
  · exact mem_iUnion₂.mpr ⟨i,mem_insert _ _,hy⟩
  obtain ⟨j,hj,hj'⟩ := mem_iUnion₂.mp (he hy)
  exact mem_iUnion₂.mpr ⟨j,mem_insert_of_mem _ hj,hj'⟩

variable (h : ClosedIntersection X)

include h

/-- In a regular space where any two uncountable closed sets meet,
a point with no countable neighbourhood has only cocountable neighbourhoods. -/
theorem ClosedIntersection.point [RegularSpace X] {x : X}
    (hx : ∀ U ∈ 𝓝 x, ¬ (U : Set X).Countable) : cocountable ≤ 𝓝 x := by
  intro U hu
  obtain ⟨V,hvu,ho,hv⟩ := mem_nhds_iff.mp hu
  obtain ⟨K,hk,hc,hkv⟩ := exists_mem_nhds_isClosed_subset (ho.mem_nhds hv)
  have hcc : Vᶜ.Countable := by
    by_contra hn
    obtain ⟨y,hy,hy'⟩ := h K Vᶜ hc ho.isClosed_compl (hx K hk) hn
    exact hy' (hkv hy)
  exact mem_cocountable.mpr (hcc.mono (compl_subset_compl.mpr hvu))

/-- For an uncountable regular space where every two uncountable
closed sets meet, Lindelöfness and local countability are complementary. -/
theorem ClosedIntersection.lindelof_iff [RegularSpace X] [Uncountable X] :
    LindelofSpace X ↔ ¬ LocallyCountableSpace X := by
  refine ⟨fun _ _ ↦ not_countable (LocallyCountableSpace.countable (X := X)),
    fun hn ↦ ?_⟩
  by_contra hd
  refine hn ⟨fun x ↦ ?_⟩
  by_contra! he
  exact hd (lindelof_of_limit (h.point he))

variable [T1Space X]

/-- Under the closed set hypothesis, Dieudonné completeness implies Lindelöfness. -/
theorem ClosedIntersection.lindelof_of_dieudonne [DieudonneCompleteSpace X] :
    LindelofSpace X := by
  by_cases hc : Countable X
  · exact ⟨(countable_univ_iff.mpr hc).isLindelof⟩
  have : Uncountable X := not_countable_iff.mp hc
  obtain ⟨_,hl⟩ := h.limit
  exact lindelof_of_limit hl

/-- In the Tychonoff case, realcompactness, Dieudonné completeness
and Lindelöfness are equivalent. -/
theorem ClosedIntersection.complete [CompletelyRegularSpace X] :
    (RealcompactSpace X ↔ LindelofSpace X) ∧
    (DieudonneCompleteSpace X ↔ LindelofSpace X) := by
  have eq : DieudonneCompleteSpace X ↔ LindelofSpace X := by
    refine ⟨fun _ ↦ h.lindelof_of_dieudonne, fun _ ↦ ?_⟩
    have : RealcompactSpace X := realcompactSpace_of_lindelofSpace
    exact dieudonneComplete_of_realcompact
  exact ⟨⟨fun _ ↦ eq.mp dieudonneComplete_of_realcompact,
    fun _ ↦ realcompactSpace_of_lindelofSpace⟩,eq⟩

/-- Every σ-discrete T₁ subspace of a W-group where any two
uncountable closed sets meet is Lindelöf. -/
theorem ClosedIntersection.lindelof [SigmaDiscreteSpace X] [EmbedsInWGroup X] :
    LindelofSpace X := by
  have := EmbedsInWGroup.completelyRegular (X := X)
  by_cases hc : Countable X
  · exact ⟨(countable_univ_iff.mpr hc).isLindelof⟩
  have : Uncountable X := not_countable_iff.mp hc
  exact h.lindelof_iff.mpr fun _ ↦ h.not_embeds inferInstance

end TopologyByExample.ChartOrdinal
