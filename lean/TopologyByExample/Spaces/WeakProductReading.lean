/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WeakProductPositions

/-!
# Splitting the isolated summand from the group values

The status determines an ordered list of active entries for each
block. All the lists together have only finitely many nonidentity
entries.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

namespace Switch

variable {I G : Type} [One G] {L : Set I}

/-- Record which slots are active. -/
def status (x : Mixed G L) : Status L :=
  ⟨fun i ↦ active (x.val i), (supp_finite x).subset fun i hi he ↦ hi
    ((congrArg active he).trans (active_base L i))⟩

/-- All the group entries in the lists for the individual blocks. -/
abbrev Values (G I : Type) [One G] := Space (fun _ : I × ℕ ↦ (1 : G))

namespace Blocks

variable (d : Blocks L)

/-- Read the group entries in order. -/
def entries (x : Mixed G L) : Values G I :=
  ⟨fun p ↦ value (x.val (d.place (status x) p)),
    ((supp_finite x).preimage (d.place_injective (status x)).injOn).subset
      fun _ hp he ↦ hp ((congrArg value he).trans (value_base _ _))⟩

/-- Recover a tuple from its status and its lists of group entries. -/
def assemble (z : Status L × Values G I) : Mixed G L :=
  ⟨fun i ↦ slot (z.1.val i) (z.2.val (d.position z.1 i)), by
    refine ((supp_finite z.1).union ((supp_finite z.2).image (d.place z.1))).subset ?_
    intro i hi
    change slot (z.1.val i) (z.2.val (d.position z.1 i)) ≠ base G L i at hi
    by_cases h : i ∈ supp z.1
    · exact Or.inl h
    have he : z.1.val i = baseBit L i := not_not.mp h
    by_cases ht : z.1.val i = true
    · exact Or.inr ⟨d.position z.1 i, fun hn ↦ hi (by rw [he, hn]; rfl),
        d.place_position z.1 ht⟩
    refine (hi ?_).elim
    rw [base, ← he, Bool.eq_false_iff.mpr ht]
    rfl⟩

@[simp] theorem status_assemble (z : Status L × Values G I) :
    status (d.assemble z) = z.1 :=
  Subtype.ext (funext fun _ ↦ active_slot _ _)

theorem entries_assemble (z : Status L × Values G I) :
    d.entries (d.assemble z) = z.2 := by
  apply Subtype.ext
  funext p
  simp only [entries, status_assemble]
  change value (slot (z.1.val (d.place z.1 p)) (z.2.val (d.position z.1 (d.place z.1 p)))) = _
  rw [d.place_active, d.position_place]
  rfl

theorem assemble_entries (x : Mixed G L) : d.assemble (status x, d.entries x) = x := by
  apply Subtype.ext
  funext i
  change slot ((status x).val i)
    (value (x.val (d.place (status x) (d.position (status x) i)))) = _
  by_cases hi : (status x).val i = true
  · rw [d.place_position _ hi]
    exact recover _
  have he := Bool.eq_false_iff.mpr hi
  rw [he]
  exact (inactive he).symm

end Blocks

end Switch

end TopologyByExample.WeakProduct
