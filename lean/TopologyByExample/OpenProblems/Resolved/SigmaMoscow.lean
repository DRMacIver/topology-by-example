/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.RecentProgress2
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.OpenProblems.Resolved.MoscowCompletion

/-!
# Countably tight groups are Moscow and PT

Translate the countably many witnesses for a closure point together.
Apply Deklan Webster's real extension theorem for Moscow groups.

This file was written by Codex (OpenAI's GPT-6 model) under the direction
of Evgenii Pavlov.
-/

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.Amplifier

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

/-- Countably many witnesses to closure give a Gδ of simultaneous translations. -/
public theorem moscow_of_tight [CountablyTightSpace G] : IsMoscowSpace G := by
  intro U hu x hx
  obtain ⟨C, hc, hcnt, h⟩ := CountablyTightSpace.out U x hx
  let test (a : G) : Set G := {y | a * x⁻¹ * y ∈ U}
  have ho (a : G) : IsOpen (test a) :=
    hu.preimage (show Continuous (fun y : G ↦ a * x⁻¹ * y) from
      continuous_const.mul continuous_id)
  refine ⟨⋂ a ∈ C, test a, IsGδ.biInter_of_isOpen hcnt fun a _ ↦ ho a, ?_, ?_⟩
  · exact mem_iInter₂.mpr fun a ha ↦ by simpa [test] using hc ha
  · intro y hy
    let f (a : G) := a * x⁻¹ * y
    have hf : Continuous f := (continuous_id.mul continuous_const).mul continuous_const
    have hs : f '' C ⊆ U := by
      rintro _ ⟨a, ha, rfl⟩
      exact mem_iInter₂.mp hy a ha
    simpa [f] using closure_mono hs (mem_closure_image hf.continuousAt h)

/-- In the Raĭkov completion formulation of the PT property, apply the extension
theorem for Moscow groups to every completion. -/
public theorem pt_of_moscow [T2Space G] (hm : IsMoscowSpace G) :
    RecentProgress2.IsPTGroup G := by
  refine ⟨inferInstance, inferInstance, ?_⟩
  intro R _ _ j hj f hf
  have : IsTopologicalGroup R := hj.1.1
  exact MoscowCompletion.exists_real_extension hm hj.2.1 hj.2.2 hf

end TopologyByExample.OpenProblems.Resolved.Amplifier
