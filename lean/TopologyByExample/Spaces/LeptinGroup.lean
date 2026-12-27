/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeptinBasic
public import TopologyByExample.Spaces.RankedPGroup

/-!
# The Boolean group and its coordinate projections

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.Leptin

open RankedP
open scoped symmDiff

variable {I : Type}

theorem closed_under_difference (S T : Set I) (hs : S.Finite) (ht : T.Finite) :
    (S ∆ T).Finite :=
  (hs.union ht).subset symmDiff_subset_union

instance : CommGroup (SumSpace I) where
  __ := differenceGroup (F := {s | s.Finite}) finite_empty
    (fun S hs T ht ↦ closed_under_difference S T hs ht)
  mul_comm x y := Row.ext (symmDiff_comm x.val y.val)

instance : IsTopologicalGroup (SumSpace I) where
  continuous_inv := continuous_id
  continuous_mul := by
    apply continuous_def.mpr
    intro U hu
    apply isOpen_iff_mem_nhds.mpr
    rintro ⟨x, y⟩ hx
    obtain ⟨A, ha, hs⟩ := RankedP.isOpen_iff.mp hu (x * y) hx
    have ho := (box_clopen x ha).isOpen.prod (box_clopen y ha).isOpen
    refine mem_of_superset (ho.mem_nhds ⟨mem_box, mem_box⟩) ?_
    rintro ⟨z, w⟩ ⟨hz, hw⟩
    apply hs
    change Agree (z.val ∆ w.val) (x.val ∆ y.val) A
    intro i hi
    rw [mem_symmDiff, mem_symmDiff, hz i hi, hw i hi]

/-- Restricting the columns gives a group endomorphism. -/
def projection (A : Set I) : SumSpace I →* SumSpace I where
  toFun := trim A
  map_one' := Row.ext (empty_inter _)
  map_mul' x y := by
    apply Row.ext
    ext i
    change i ∈ (x.val ∆ y.val) ∩ A ↔ i ∈ (x.val ∩ A) ∆ (y.val ∩ A)
    simp only [mem_symmDiff, mem_inter_iff]
    tauto

end TopologyByExample.Leptin
