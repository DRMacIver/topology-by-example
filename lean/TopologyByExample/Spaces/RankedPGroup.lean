/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedPFamily
public import Mathlib.Data.Set.SymmDiff
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Boolean groups from the outer two support restrictions

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.RankedP

open scoped symmDiff

variable {I : Type} {F : Set (Set I)}

/-- The group of supports under symmetric difference. -/
@[instance_reducible] def differenceGroup (h0 : ∅ ∈ F)
    (h : ∀ S ∈ F, ∀ T ∈ F, S ∆ T ∈ F) : Group (Row F) where
  mul x y := ⟨x.val ∆ y.val, h _ x.mem _ y.mem⟩
  one := ⟨∅, h0⟩
  inv := id
  one_mul x := Row.ext (bot_symmDiff x.val)
  mul_one x := Row.ext (symmDiff_bot x.val)
  mul_assoc x y z := Row.ext (symmDiff_assoc x.val y.val z.val)
  inv_mul_cancel x := Row.ext (symmDiff_self x.val)

theorem group_of_difference (h0 : ∅ ∈ F) (h : ∀ S ∈ F, ∀ T ∈ F, S ∆ T ∈ F) :
    AdmitsTopologicalGroupStructure (Row F) := by
  let : Group (Row F) := differenceGroup h0 h
  refine ⟨this, { continuous_mul := ?_, continuous_inv := continuous_id }⟩
  apply continuous_def.mpr
  intro U hu
  apply isOpen_iff_mem_nhds.mpr
  rintro ⟨x, y⟩ hx
  obtain ⟨K, hk, hs⟩ := isOpen_iff.mp hu (x * y) hx
  have ht : box x K ×ˢ box y K ∈ 𝓝 (x, y) :=
    ((box_clopen x hk).isOpen.prod (box_clopen y hk).isOpen).mem_nhds ⟨mem_box, mem_box⟩
  refine mem_of_superset ht ?_
  rintro ⟨v, w⟩ ⟨hv, hw⟩
  apply hs
  change Agree (v.val ∆ w.val) (x.val ∆ y.val) K
  intro i hi
  rw [mem_symmDiff, mem_symmDiff, hv i hi, hw i hi]

theorem group_countable (A : Type) : AdmitsTopologicalGroupStructure (Space A .countable) := by
  apply group_of_difference (F := family A .countable) ⟨countable_empty, empty_subset _⟩
  intro S hs T ht
  exact ⟨(hs.1.union ht.1).mono symmDiff_subset_union,
    symmDiff_subset_union.trans (union_subset hs.2 ht.2)⟩

theorem group_full (A : Type) : AdmitsTopologicalGroupStructure (Space A .full) := by
  apply group_of_difference (F := family A .full) ⟨countable_le countable_empty, empty_subset _⟩
  intro S hs T ht
  exact ⟨(mk_le_mk_of_subset symmDiff_subset_union).trans (union_le hs.1 ht.1),
    symmDiff_subset_union.trans (union_subset hs.2 ht.2)⟩

end TopologyByExample.RankedP
