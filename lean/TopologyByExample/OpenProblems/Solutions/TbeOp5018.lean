/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
public import TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace
import all TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace

/-!
# TBE-OP-5018: a $T_0$ space with torsion homeomorphism group that is not compact-open topological

We prove
`FrontierMined.HomeomorphismGroupsRowMUA2x005TorsionHomeomorphismGroupAndNotCompactOpenHHCD1428`.
The witness is the space of `TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace`: an apex, a
chain of markers whose neighbourhoods are the tails above them, and isolated leaves, whose
homeomorphism group has exponent dividing `6` while composition is not continuous in the
compact-open topology. It remains to check that the space is $T_0$: each leaf is isolated, the tail
above a marker contains that marker and no smaller marker, and it does not contain the apex.

A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5018

open Set TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace
open TopologyByExample.OpenProblems.FrontierMined

private theorem tail_isOpen (m : ℕ) : IsOpen (tail m) := by
  refine ⟨fun j hj ↦ ?_, False.elim⟩
  rintro (_ | k | ⟨k, t⟩) hk
  · exact hk
  · exact Nat.le_trans (show m ≤ j from hj) hk
  · exact Nat.le_trans (show m ≤ j from hj) hk

private theorem leaf_isOpen (i : ℕ) (t : Fin 3) : IsOpen ({Point.leaf i t} : Set Point) :=
  ⟨by simp, by simp⟩

private theorem mark_mem_tail {j m : ℕ} : Point.mark j ∈ tail m ↔ m ≤ j := Iff.rfl

private theorem apex_notMem_tail (m : ℕ) : Point.apex ∉ tail m := id

/-- The space of `TorsionHomeoNonCompactOpenSpace` is $T_0$. -/
theorem t0Space : T0Space Point := by
  refine (t0Space_iff_inseparable Point).2 fun x y hxy ↦ ?_
  have key : ∀ U : Set Point, IsOpen U → (x ∈ U ↔ y ∈ U) := fun U hU ↦ hxy.mem_open_iff hU
  have leaf_case : ∀ (a b : Point) (i : ℕ) (t : Fin 3), a = Point.leaf i t →
      (∀ U : Set Point, IsOpen U → (a ∈ U ↔ b ∈ U)) → a = b := by
    rintro a b i t rfl h
    exact ((h _ (leaf_isOpen i t)).1 rfl).symm
  rcases x with _ | m | ⟨i, t⟩ <;> rcases y with _ | n | ⟨j, s⟩
  · rfl
  · exact ((apex_notMem_tail n) ((key _ (tail_isOpen n)).2 (mark_mem_tail.2 le_rfl))).elim
  · exact (leaf_case _ _ j s rfl fun U hU ↦ (key U hU).symm).symm
  · exact ((apex_notMem_tail m) ((key _ (tail_isOpen m)).1 (mark_mem_tail.2 le_rfl))).elim
  · have h₁ : m ≤ n := mark_mem_tail.1 ((key _ (tail_isOpen m)).1 (mark_mem_tail.2 le_rfl))
    have h₂ : n ≤ m := mark_mem_tail.1 ((key _ (tail_isOpen n)).2 (mark_mem_tail.2 le_rfl))
    rw [le_antisymm h₁ h₂]
  · exact (leaf_case _ _ j s rfl fun U hU ↦ (key U hU).symm).symm
  · exact leaf_case _ _ i t rfl key
  · exact leaf_case _ _ i t rfl key
  · exact leaf_case _ _ i t rfl key

/-- TBE-OP-5018 holds: the space of `TorsionHomeoNonCompactOpenSpace` is a $T_0$ space whose
homeomorphism group is torsion but not a topological group in the compact-open topology. -/
theorem proved :
    HomeomorphismGroupsRowMUA2x005TorsionHomeomorphismGroupAndNotCompactOpenHHCD1428 :=
  ⟨Point, inferInstance, composition_fails, t0Space, torsion⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5018
