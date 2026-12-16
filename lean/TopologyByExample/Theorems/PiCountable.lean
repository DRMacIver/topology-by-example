/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.LocalProperties

/-!
# Countable neighbourhoods and closed countable sets

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A countable neighbourhood localises any closure witness. -/
theorem LocallyCountableSpace.countablyTightSpace [LocallyCountableSpace X] :
    CountablyTightSpace X where
  out A x hx := by
    obtain ⟨U, hU, hc⟩ := LocallyCountableSpace.out x
    refine ⟨U ∩ A, inter_subset_right, hc.mono inter_subset_left, mem_closure_iff_nhds.mpr ?_⟩
    intro V hV
    obtain ⟨y, ⟨hy, hyU⟩, hyA⟩ := mem_closure_iff_nhds.mp hx _ (inter_mem hV hU)
    exact ⟨y, hy, hyU, hyA⟩

/-- In a locally countable P-space arbitrary intersections of open sets are open. -/
theorem LocallyCountableSpace.alexandrovDiscrete [LocallyCountableSpace X] [PSpace X] :
    AlexandrovDiscrete X where
  isOpen_sInter S hS := by
    refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
    obtain ⟨U, hU, hc⟩ := LocallyCountableSpace.out x
    have := (hc.mono (sdiff_subset : U \ ⋂₀ S ⊆ U)).to_subtype
    have hex : ∀ y : ↥(U \ ⋂₀ S), ∃ V ∈ S, y.val ∉ V := by
      intro y
      simpa using y.property.2
    choose V hV hy using hex
    have ho := PSpace.isOpen_iInter V fun i ↦ hS _ (hV i)
    have hxV : x ∈ ⋂ i, V i := mem_iInter.mpr fun i ↦ mem_sInter.mp hx _ (hV i)
    refine mem_of_superset (inter_mem hU (ho.mem_nhds hxV)) fun y h ↦ ?_
    by_contra hys
    exact hy ⟨y, h.1, hys⟩ (mem_iInter.mp h.2 _)

/-- If countable sets are closed, a countable dense set exhausts the space. -/
theorem CountableSetsClosed.countable [SeparableSpace X] [CountableSetsClosed X] :
    Countable X := by
  obtain ⟨D, hc, hd⟩ := exists_countable_dense X
  exact countable_univ_iff.mp (hc.mono fun x _ ↦ (CountableSetsClosed.out D hc).closure_subset
    (hd x))

end TopologyByExample
