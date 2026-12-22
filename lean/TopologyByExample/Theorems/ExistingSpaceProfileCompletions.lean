/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CocountableAxis
public import TopologyByExample.Spaces.LeafBundle027
public import TopologyByExample.Theorems.HereditaryCovering
import Mathlib.Topology.Sequences

/-!
# Missing profile completions on existing spaces

We prove two missing properties on existing spaces in the catalogue:
1. `BranchFan.Space` (the countably branching fan) is sequential, hence a $k_1$- and
   $k_2$-space, providing a witness for `omega-lindelof & k1-space & ~k-lindelof`.
2. `CocountableAxis.Space` (the plane with a cocountable point on one axis) is
   hereditarily Lindelöf, providing a witness for
   `hereditarily-lindelof & semi-hausdorff & ~gdelta-points`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- The countably branching fan is sequential: a subset whose complement contains the tip
fails to be open only if some branch hits the subset infinitely often, yielding a
subsequence in the subset converging to the tip. -/
theorem BranchFan.sequentialSpace : SequentialSpace BranchFan.Space := by
  refine ⟨fun A hA ↦ isOpen_compl_iff.mp (BranchFan.open_iff.mpr fun ht s hs ↦ ?_)⟩
  by_contra hnot
  have hfreq : ∃ᶠ n in atTop, BranchFan.Space.pt (s n) ∈ A := by
    simpa only [Filter.not_eventually, mem_compl_iff, not_not] using hnot
  obtain ⟨φ, hφ_mono, hφ_mem⟩ := Filter.extraction_of_frequently_atTop hfreq
  have hbranch : Tendsto (BranchFan.Space.pt ∘ s) atTop (𝓝 BranchFan.Space.tip) :=
    tendsto_nhds.mpr fun _ ho h ↦ (BranchFan.open_iff.mp ho) h s hs
  exact ht (hA hφ_mem (hbranch.comp hφ_mono.tendsto_atTop))

/-- The plane with a cocountable point on one axis is hereditarily Lindelöf: it is the
union of the second-countable Euclidean plane and one additional point. -/
theorem CocountableAxis.hereditarilyLindelofSpace :
    HereditarilyLindelofSpace CocountableAxis.Space := by
  classical
  refine ⟨fun S _ ↦ ?_⟩
  have hcPlane : Continuous CocountableAxis.plane :=
    continuous_def.mpr fun U hU ↦
      ((isOpen_sup (t₁ := coinduced CocountableAxis.plane inferInstance)
        (t₂ := coinduced CocountableAxis.axis inferInstance)).mp hU).1
  have hplane_lind : IsLindelof (CocountableAxis.plane '' (CocountableAxis.plane ⁻¹' S)) :=
    (isLindelof_iff_lindelofSpace.mpr inferInstance).image hcPlane
  have hS : S = CocountableAxis.plane '' (CocountableAxis.plane ⁻¹' S) ∪
      (S ∩ {CocountableAxis.point}) := by
    ext x
    cases x with
    | none =>
      exact ⟨fun h ↦ Or.inr ⟨h, rfl⟩,
        fun h ↦ h.elim (fun ⟨_, _, he⟩ ↦ (Option.some_ne_none _ he).elim) (fun h ↦ h.1)⟩
    | some v =>
      exact ⟨fun h ↦ Or.inl ⟨v, h, rfl⟩,
        fun h ↦ h.elim (fun ⟨w, hw, he⟩ ↦ Option.some_injective _ he ▸ hw)
          (fun ⟨_, he⟩ ↦ (Option.some_ne_none _ he).elim)⟩
  rw [hS]
  refine hplane_lind.union ?_
  by_cases hp : CocountableAxis.point ∈ S
  · rw [show S ∩ {CocountableAxis.point} = {CocountableAxis.point} from
      inter_eq_right.mpr (singleton_subset_iff.mpr hp)]
    exact isLindelof_singleton
  · rw [show S ∩ {CocountableAxis.point} = ∅ from
      eq_empty_of_forall_notMem fun _ ⟨hx, he⟩ ↦ hp (mem_singleton_iff.mp he ▸ hx)]
    exact isLindelof_empty

end TopologyByExample
