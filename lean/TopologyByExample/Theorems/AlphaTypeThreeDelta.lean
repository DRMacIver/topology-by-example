/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTypeThreeDeltaCover
public import TopologyByExample.Theorems.AlphaTypeThreeSelection
public import TopologyByExample.Theorems.AlphaTypeThreeTight
public import TopologyByExample.Theorems.AlphaSpreadGame
import TopologyByExample.Operators.IndiscreteBlowUps
import TopologyByExample.Theorems.CoverPairs
import TopologyByExample.Theorems.DeltaSetSpaceLocal
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.QuotientPointProperties

/-!
# The third α-property on completely normal Δ-spaces

Use the countable open cover outside a countably supported ultrafilter
on the punctured space to isolate its ambient limit by closed members.
At points of countable type this gives α₃. A winning k-Menger strategy
and α₄ let us apply the same argument on compact tests.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha

open KolmogorovQuotient CoverGames

variable {X : Type*} [TopologicalSpace X] [CompletelyNormalSpace X]

/-- Puncturing a T₁ completely normal space leaves a normal subspace.
The countable cover argument there gives closed members upstairs. -/
private theorem three_delta_t1 [T1Space X] (h : DeltaSetSpace X)
    (ht : PointwiseCountableType X) : Space .three X := by
  apply three_of_ultrafilters
  intro x p hp C hc hpc
  by_cases hx : {x} ∈ p
  · exact ⟨𝓟 {x}, inferInstance, le_principal_iff.mpr hx,
      fun _ hw ↦ mem_principal.mpr (singleton_subset_iff.mpr (mem_of_mem_nhds hw))⟩
  let Y := ({x}ᶜ : Set X)
  let j : Y → X := Subtype.val
  have hi : Function.Injective j := Subtype.val_injective
  have hj : range j ∈ p := by
    rw [show range j = Y from Subtype.range_coe]
    exact Ultrafilter.compl_mem_iff_notMem.mpr hx
  let q := p.comap hi hj
  have hq : Tendsto j (q : Filter Y) (𝓝 x) := (map_comap_le : map j (q : Filter Y) ≤ p).trans hp
  have hn (y : Y) : ¬ (q : Filter Y) ≤ 𝓝 y := fun h' ↦
    y.property (tendsto_nhds_unique ((continuous_subtypeVal.tendsto y).mono_left h') hq)
  have hqc : j ⁻¹' C ∈ q := by
    apply (p.mem_comap hi hj).mpr
    rw [image_preimage_eq_inter_range]
    exact inter_mem hpc hj
  obtain ⟨U, hu, he⟩ := (h.subtype Y).open_cover_of_no_limit q (hc.preimage hi) hqc hn
  refine base_of_closed_members (ht x) hp (countable_range fun n ↦ (j '' U n)ᶜ)
    (forall_mem_range.mpr fun n ↦ ?_) ?_
  · refine ⟨Ultrafilter.compl_mem_iff_notMem.mpr fun hm ↦
      (hu n).2 ((p.mem_comap hi hj).mpr hm), ?_⟩
    exact (isClosed_singleton.isOpen_compl.isOpenEmbedding_subtypeVal.isOpenMap _
      (hu n).1).isClosed_compl
  intro y hy
  by_contra hne
  let z : Y := ⟨y, hne⟩
  obtain ⟨n, hn'⟩ := mem_iUnion.mp (he.symm.subset (mem_univ z))
  exact hy _ (mem_range_self n) ⟨z, hn', rfl⟩

variable [R0Space X]

/-- The T₁ result applies after identifying indistinguishable points. -/
theorem three_of_delta_type (h : DeltaSetSpace X) (ht : PointwiseCountableType X) :
    Space .three X := by
  have := t1Space_iff_r0Space.mpr (inferInstance : R0Space X)
  have := completelyNormalSpace_iff.mpr (inferInstance : CompletelyNormalSpace X)
  exact alphaThree_iff.mp (three_delta_t1 h.kolmogorov (pointwiseCountableType_iff.mpr ht))

/-- A winning strategy and α₄ allow us to work in compact subspaces. -/
theorem three_of_delta_game [Space .four X] (h : DeltaSetSpace X)
    (hw : Wins .compact .fin .history X) : Space .three X := by
  have : LindelofSpace X := menger_lindelof hw.selection.point_finite
  have : ParacompactSpace X := paracompactSpace_of_regularSpace_of_lindelofSpace
  apply AlphaSpread.game_of_compact hw
  intro K hk
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  exact three_of_delta_type (h.subtype K) fun y ↦
    ⟨univ, mem_univ y, isCompact_univ, by rw [nhdsSet_univ]; infer_instance⟩

end TopologyByExample.Alpha
