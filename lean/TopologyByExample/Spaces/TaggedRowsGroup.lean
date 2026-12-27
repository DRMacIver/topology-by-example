/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TaggedRowsSupport

/-!
# The Boolean operation and translation by finite tag sets

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.TaggedRows

open RankedP ThinBranch
open scoped symmDiff

namespace Data

variable {I D : Type} [LinearOrder I] (A : Data I D)


instance : CommGroup A.Space where
  __ := differenceGroup span_zero span_difference
  mul_comm x y := Row.ext (symmDiff_comm x.val y.val)

theorem mul (x y : A.Space) : (x * y).val = x.val ∆ y.val := rfl

instance : IsTopologicalGroup A.Space where
  continuous_inv := continuous_id
  continuous_mul := by
    apply continuous_def.mpr
    intro U hu
    apply isOpen_iff_mem_nhds.mpr
    rintro ⟨x, y⟩ hx
    obtain ⟨K, hk, hs⟩ := RankedP.isOpen_iff.mp hu (x * y) hx
    have ho := (box_clopen x hk).isOpen.prod (box_clopen y hk).isOpen
    refine mem_of_superset (ho.mem_nhds ⟨mem_box, mem_box⟩) ?_
    rintro ⟨z, w⟩ ⟨hz, hw⟩
    apply hs
    change Agree (z.val ∆ w.val) (x.val ∆ y.val) K
    intro i hi
    rw [mem_symmDiff, mem_symmDiff, hz i hi, hw i hi]

theorem group : AdmitsTopologicalGroupStructure A.Space :=
  ⟨inferInstance, inferInstance⟩

/-- The tagged generator indexed by a label. -/
def point (d : D) : A.Space := ⟨A.full d, span_contains (Or.inl (mem_range_self d))⟩

theorem twice_mul (x y : A.Space) : x * (x * y) = y := by
  rw [← mul_assoc, show x * x = 1 from inv_mul_cancel _, one_mul]

theorem tags_mul (x y : A.Space) : A.tags (x * y) = A.tags x ∆ A.tags y := by
  ext d
  exact Iff.rfl

theorem represents {T : Set D} (ht : T.Finite) : ∃ x, A.tags x = T := by
  induction T, ht using Set.Finite.induction_on with
  | empty => exact ⟨1, rfl⟩
  | @insert d T hn _ ih =>
    obtain ⟨x, hx⟩ := ih
    refine ⟨A.point d * x, ?_⟩
    rw [tags_mul, hx]
    have he : A.tags (A.point d) = {d} := Set.ext fun _ ↦ A.inr
    ext i
    rw [he, mem_symmDiff, mem_singleton_iff, mem_insert_iff]
    by_cases h : i = d
    · subst i
      simp [hn]
    tauto

end Data

end TopologyByExample.TaggedRows
