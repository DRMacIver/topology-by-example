/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalTailAtoms

/-!
# Finite changes at successor coordinates

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OrdinalTail

open RankedP ThinBranch
open scoped symmDiff

variable {I : Type} [LinearOrder I] [WellFoundedLT I]

/-- The successor positions where the two adjacent bits disagree. -/
def jumps (S : Set (WithTop I)) : Set (active I) :=
  {i | ¬(addr i ∈ S ↔ (↑(succ i) : WithTop I) ∈ S)}

theorem jumps_tail {i : active I} {a : I} (h : i ∈ jumps (tail a)) : succ i = a := by
  apply le_antisymm
  · apply succ_le
    exact lt_of_not_ge fun ha ↦ h (iff_of_true (mem_tail.mpr ha)
      (mem_tail.mpr (ha.trans (lt_succ i).le)))
  exact le_of_not_gt fun ha ↦ h (iff_of_false (fun hv ↦
    ((lt_succ i).trans ha).not_ge (mem_tail.mp hv)) (fun hv ↦ ha.not_ge (mem_tail.mp hv)))

theorem finite_jumps (x : Space I) : (jumps x.val).Finite := by
  obtain ⟨L, hL⟩ := x.mem
  rw [← hL]
  clear hL
  induction L with
  | nil => simp [ThinBranch.add, jumps]
  | cons t L ih =>
    obtain ⟨a, ha⟩ := t.mem
    have hg : (jumps (tail a)).Subsingleton :=
      fun _ h _ h' ↦ succ_injective ((jumps_tail h).trans (jumps_tail h').symm)
    apply (hg.finite.union ih).subset
    intro i hi
    rw [ThinBranch.add, ← ha] at hi
    by_contra hn
    obtain ⟨h₁, h₂⟩ := not_or.mp hn
    have h₃ : addr i ∈ tail a ↔ (↑(succ i) : WithTop I) ∈ tail a := of_not_not h₁
    have h₄ : addr i ∈ ThinBranch.add L ↔ (↑(succ i) : WithTop I) ∈ ThinBranch.add L :=
      of_not_not h₂
    apply hi
    rw [mem_symmDiff, mem_symmDiff, h₃, h₄]

theorem open_jump (i : active I) : IsOpen {x : Space I | i ∈ jumps x.val} := by
  refine RankedP.isOpen_iff.mpr fun x hx ↦ ⟨_,
    (countable_singleton (↑(succ i) : WithTop I)).insert (addr i), fun y hy he ↦ hx ?_⟩
  exact (hy _ (Or.inl rfl)).symm.trans (he.trans (hy _ (Or.inr rfl)))

theorem single_jump (i : active I) : i ∈ jumps (single i).val :=
  fun h ↦ (lt_succ i).ne' (WithTop.coe_injective (h.mp (mem_singleton _)))

theorem next_jump {i : active I} {x : Space I} (hi : i ∉ jumps x.val) :
    i ∈ jumps (x * single i).val := by
  have hh : addr i ∈ x.val ↔ (↑(succ i) : WithTop I) ∈ x.val := of_not_not hi
  have hn : (↑(succ i) : WithTop I) ≠ addr i :=
    fun h ↦ (lt_succ i).ne' (WithTop.coe_injective h)
  change ¬(addr i ∈ x.val ∆ {addr i} ↔ (↑(succ i) : WithTop I) ∈ x.val ∆ {addr i})
  simp [mem_symmDiff, hh, hn]

end TopologyByExample.OrdinalTail
