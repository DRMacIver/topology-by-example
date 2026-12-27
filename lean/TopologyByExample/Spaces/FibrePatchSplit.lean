/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FibrePatchCondensation

/-!
# Splitting a large set of code pairs

A single bit in each projection separates two large subfamilies,
even after closure.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FibrePatches

open Set Filter Topology PiNat

/-- The two bit tests at the indicated positions. -/
def cell (x : Pair) (n : Bool → ℕ) : Set Pair :=
  ⋂ b : Bool, {z | z b (n b) = x b (n b)}

theorem clopen_cell (x : Pair) (n : Bool → ℕ) : IsClopen (cell x n) := by
  have h (b : Bool) : Continuous fun z : Pair ↦ z b (n b) :=
    (continuous_apply _).comp (continuous_apply _)
  exact ⟨isClosed_iInter fun b ↦ isClosed_singleton.preimage (h b),
    isOpen_iInter_of_finite fun b ↦ (isOpen_discrete {x b (n b)}).preimage (h b)⟩

/-- An uncountable collection with countable coordinate fibres. -/
def Large := {S : Set Pair // ¬S.Countable ∧ Light S}

namespace Large

theorem split (S : Large) :
    ∃ f : Bool → Large, (∀ i, (f i).val ⊆ S.val) ∧ ∀ i j, i ≠ j →
      ∀ x ∈ closure (f i).val, ∀ y ∈ closure (f j).val, ∀ b, x b ≠ y b := by
  obtain ⟨x, y, h, hx, hy⟩ := separated_condensation S.property.1 S.property.2
  let p : Bool → Pair := fun i ↦ if i then y else x
  let n := fun b ↦ firstDiff (x b) (y b)
  have hp (i : Bool) : ¬(S.val ∩ cell (p i) n).Countable := by
    have hm := (clopen_cell (p i) n).2.mem_nhds
      (show p i ∈ cell (p i) n from mem_iInter.mpr fun _ ↦ rfl)
    cases i
    · exact hx _ hm
    · exact hy _ hm
  let f (i : Bool) : Large :=
    ⟨S.val ∩ cell (p i) n, hp i, S.property.2.mono inter_subset_left⟩
  have hc (i : Bool) : closure (f i).val ⊆ cell (p i) n :=
    closure_minimal inter_subset_right (clopen_cell _ _).1
  refine ⟨f, fun i ↦ inter_subset_left, ?_⟩
  intro i j hij u hu v hv b he
  have hu' : u b (n b) = p i b (n b) := mem_iInter.mp (hc i hu) b
  have hv' : v b (n b) = p j b (n b) := mem_iInter.mp (hc j hv) b
  have hh := (hu'.symm.trans (congrFun he _)).trans hv'
  cases i <;> cases j
  · exact hij rfl
  · exact apply_firstDiff_ne (h b) hh
  · exact apply_firstDiff_ne (h b) hh.symm
  · exact hij rfl

/-- Fixed choice of the two successors. -/
def step (S : Large) : Bool → Large := S.split.choose

theorem step_subset (S : Large) (b : Bool) : (S.step b).val ⊆ S.val :=
  S.split.choose_spec.1 b

theorem step_separated (S : Large) {i j : Bool} (h : i ≠ j) {u v : Pair}
    (hu : u ∈ closure (S.step i).val) (hv : v ∈ closure (S.step j).val) (b : Bool) :
    u b ≠ v b := S.split.choose_spec.2 i j h _ hu _ hv b

end Large

end TopologyByExample.FibrePatches
