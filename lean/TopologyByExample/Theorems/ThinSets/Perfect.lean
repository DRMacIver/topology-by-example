/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ThinSets.ClosedRows
public import TopologyByExample.Theorems.ThinSets.Towers
public import TopologyByExample.Theorems.Separation
import TopologyByExample.Spaces.MooreLSpace.HereditarilyLindelof

/-!
# Perfect normality from thin sets and a large tower number

A right-separated sequence in a regular space has closed neighbourhoods meeting only
countable initial segments of the sequence. Hereditary separability both gives the
uncovered countable sets required by the thin set principle and rules out its conclusion.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample

open Set Topology TopologicalSpace Cardinal

/-- When the tower number exceeds `ℵ₁` and the thin set principle holds, every
hereditarily separable regular T₁ space is hereditarily Lindelöf. -/
theorem hereditarilyLindelofSpace_of_lt_towerNumber_thinSetPrinciple
    (ht : ℵ₁ < towerNumber) (hti : ThinSetPrinciple)
    {X : Type*} [TopologicalSpace X] [RegularSpace X] [T1Space X]
    [HereditarilySeparableSpace X] : HereditarilyLindelofSpace X := by
  by_contra h
  obtain ⟨x, U, ho, hx, hu⟩ :=
    OpenProblems.Solutions.MooreLSpace.exists_rightSeparated_of_not_hereditarilyLindelofSpace' h
  choose F hn hf hs using fun i ↦ exists_mem_nhds_isClosed_subset ((ho i).mem_nhds (hx i))
  have hle {i j} (hm : x j ∈ U i) : j ≤ i := le_of_not_gt fun h ↦ hu i j h hm
  have hi : Function.Injective x := by
    intro i j e
    exact le_antisymm (hle (e.symm ▸ hx j)) (hle (e ▸ hx i))
  have hc (i) : (x ⁻¹' F i).Countable :=
    (OmegaOne.countable_Iic i).mono fun _ h ↦ hle (hs i h)
  have hm (i) : x i ∈ F i := mem_of_mem_nhds (hn i)
  obtain ⟨b, hb, hb'⟩ := ThinSets.exists_thin_of_lt_towerNumber ht hti
    hm (ThinSets.uncovered hi hf hc)
  exact hb (ThinSets.countable hi (fun i ↦ mem_iUnion.mpr
    ⟨i, mem_interior_iff_mem_nhds.mpr (hn i)⟩) hb')

/-- Perfect normality follows without any compactness hypothesis. -/
theorem perfectlyNormalSpace_of_lt_towerNumber_thinSetPrinciple
    (ht : ℵ₁ < towerNumber) (hti : ThinSetPrinciple)
    {X : Type*} [TopologicalSpace X] [RegularSpace X] [T1Space X]
    [HereditarilySeparableSpace X] : PerfectlyNormalSpace X := by
  have : HereditarilyLindelofSpace X :=
    hereditarilyLindelofSpace_of_lt_towerNumber_thinSetPrinciple ht hti
  exact perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace

end TopologyByExample
