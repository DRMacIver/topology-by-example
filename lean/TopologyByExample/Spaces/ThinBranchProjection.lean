/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinBranchClipping

/-!
# Projections onto subgroups supported over smaller alphabets

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.ThinBranch

open RankedP
open scoped symmDiff

variable {I : Type} [Nonempty I] {B : Set (ℕ → I)}

instance : CommGroup (Space B) where
  __ := differenceGroup span_zero span_difference
  mul_comm x y := Row.ext (symmDiff_comm x.val y.val)

instance : IsTopologicalGroup (Space B) where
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

/-- Restriction to the nodes over any prescribed alphabet. -/
def projection (S : Set I) : Space B →* Space B where
  toFun x := ⟨x.val ∩ over S, (lower_over S).clip x⟩
  map_one' := Row.ext (empty_inter _)
  map_mul' x y := by
    apply Row.ext
    ext i
    change i ∈ (x.val ∆ y.val) ∩ over S ↔ i ∈ (x.val ∩ over S) ∆ (y.val ∩ over S)
    simp only [mem_symmDiff, mem_inter_iff]
    tauto

theorem continuous_projection (S : Set I) : Continuous (projection (B := B) S) := by
  apply continuous_def.mpr
  intro U ho
  refine RankedP.isOpen_iff.mpr fun x hx ↦ ?_
  obtain ⟨K, hk, hs⟩ := RankedP.isOpen_iff.mp ho _ hx
  refine ⟨K, hk, fun y hy ↦ hs fun i hi ↦ ?_⟩
  exact and_congr (hy i hi) Iff.rfl

theorem Thin.countable_projection (h : Thin B) {S : Set I} (hs : S.Countable) :
    Countable (projection (B := B) S).range := by
  let T := ((fun s ↦ s ∩ over S) '' span (chains B))
  have : Countable T := (group_kurepa_iff.mpr h _ (over_countable hs)).to_subtype
  have hm (y : (projection (B := B) S).range) : y.val.val ∈ T := by
    obtain ⟨x, he⟩ := y.property
    rw [← he]
    exact mem_image_of_mem _ x.mem
  exact Function.Injective.countable (f := fun y ↦ (⟨_, hm y⟩ : T))
    (fun x y he ↦ Subtype.ext (Row.ext (congrArg Subtype.val he)))

end TopologyByExample.ThinBranch
