/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FilteredCoincidences
public import TopologyByExample.Theorems.LeafBundle008

/-!
# Splicing at indistinguishable path values

For two paths into a coherent well-filtered R₀ space the pairs of parameters
where the values are indistinguishable form a closed set. This allows us to
splice injective paths without separating points in the ambient space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [CoherentSpace X] [WellFilteredSpace X] [R0Space X]

/-- Indistinguishability is closed along pairs of maps from compact regular spaces. -/
theorem isClosed_inseparable_of_coherent_wellFiltered
    {K : Type*} [TopologicalSpace K] [CompactSpace K] [RegularSpace K]
    {f g : K → X} (hf : Continuous f) (hg : Continuous g) :
    IsClosed {p | Inseparable (f p) (g p)} := by
  classical
  let u (p : K) := if Inseparable (f p) (g p) then f p else g p
  have hi (p : K) : Inseparable (u p) (g p) := by
    unfold u
    split
    · assumption
    exact Inseparable.refl _
  have hu := (continuous_congr_of_inseparable hi).mpr hg
  refine isClosed_of_closure_subset fun p hp ↦ ?_
  have hm : {s | Inseparable (f s) (g s)} ⊆ {s | f s = u s} := by
    intro s hs
    exact (ite_eq_left (show Inseparable (f s) (g s) from hs)).symm
  obtain ⟨z, ha, hb⟩ := exists_specializes_of_mem_closure_coincidences hf hu (closure_mono hm hp)
  exact ha.inseparable.symm.trans (hb.inseparable.trans (hi p))

/-- In a coherent well-filtered R₀ space one can splice at indistinguishable values. -/
theorem isSplicingRelation_inseparable_of_coherent_wellFiltered :
    IsSplicingRelation (Inseparable (X := X)) where
  of_left h := (specializes_iff_mem_closure.mpr h).inseparable.symm
  of_right h := (specializes_iff_mem_closure.mpr h).inseparable
  inter h := ⟨_, specializes_iff_mem_closure.mp h.specializes, subset_closure rfl⟩
  closed_left x := by
    simp only [← specializes_iff_inseparable, specializes_iff_mem_closure, ofPred_mem_eq]
    exact isClosed_closure
  closed_right y := by
    have he : {x | Inseparable x y} = closure ({y} : Set X) := by
      ext x
      exact ⟨fun h ↦ specializes_iff_mem_closure.mp h.specializes',
        fun h ↦ (specializes_iff_mem_closure.mpr h).inseparable.symm⟩
    rw [he]
    exact isClosed_closure
  closed_paths hf hg := isClosed_inseparable_of_coherent_wellFiltered
    (hf.comp continuous_fst) (hg.comp continuous_snd)

/-- Local injective path connectedness globalises in connected coherent
well-filtered R₀ spaces. -/
theorem injectivelyPathConnected_of_r0_coherent_wellFiltered
    [PreconnectedSpace X] [LocallyInjectivelyPathConnectedSpace X] :
    InjectivelyPathConnectedSpace X :=
  isSplicingRelation_inseparable_of_coherent_wellFiltered.injectivelyPathConnected

end TopologyByExample
