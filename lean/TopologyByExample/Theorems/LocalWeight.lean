/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.LocalProperties

/-!
# Cardinality of a locally countable space with a small basis

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.LocallyCountableSpace

/-- The countable members of the basis already cover the space. -/
theorem cardinality_of_weight {X : Type*} [TopologicalSpace X] [LocallyCountableSpace X]
    [WeightAtMostContinuum X] : #X ≤ 𝔠 := by
  obtain ⟨B, hb, hc⟩ := WeightAtMostContinuum.out (X := X)
  let C := {s ∈ B | s.Countable}
  have cover : ⋃₀ C = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨U, hu, hcu⟩ := LocallyCountableSpace.out x
    obtain ⟨V, hv, hx, hs⟩ := hb.mem_nhds_iff.mp hu
    exact mem_sUnion.mpr ⟨V, ⟨hv, hcu.mono hs⟩, hx⟩
  have h := mk_sUnion_le C
  rw [cover, mk_univ] at h
  have hC : #C ≤ 𝔠 := (mk_le_mk_of_subset (show C ⊆ B from fun _ hs ↦ hs.1)).trans hc
  have hS : (⨆ s : C, #s.val) ≤ 𝔠 := ciSup_le' fun s : C ↦
    (mk_le_aleph0_iff.mpr s.property.2).trans aleph0_le_continuum
  exact h.trans ((mul_le_mul' hC hS).trans_eq continuum_mul_self)

end TopologyByExample.LocallyCountableSpace
