/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.AtomRecognition
public import TopologyByExample.Forcing.Logic.SwitchPrinciples

/-!
# Preserving arithmetic, strict ordinals and the topology profile

Every moved label is outside the sets of natural numbers. A label
which would be a strict ordinal is ruled out on either side by a self-edge
or a transitivity gap. This leaves the ordinal input to F unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}}

namespace AtomCoding

variable [M.Has .pairing] [M.Has .separation]
variable {x y z p q r : M.Domain}
variable [M.Has .union]


theorem old_fixed (h : M.Ordinal p) : turn p = p := by
  have noA (i : M.Domain) : ¬ M.Ordinal (atom i) :=
    fun k => empty_not_atom (k.1 _ (code_atom _) _ (empty_code i))
  apply Classical.byContradiction
  intro e
  rcases support e with ⟨i, rfl⟩ | ⟨i, rfl⟩ | ⟨i, rfl⟩ | ⟨i, rfl⟩
  · exact noA i h
  · exact empty_not_record (h.1 _ (code_record _) _ (empty_code i))
  · exact noA i (h.mem ((mem_single _ _).mpr rfl))
  · exact empty_not_entry (h.1 _ (mem_entry.mpr (.inr (.inr rfl))) _ (empty_code i))

theorem new_fixed (h : (world M).Ordinal p) : turn p = p := by
  apply Classical.byContradiction
  intro e
  have gap (i : M.Domain) (hi : code i ∈ turn p) : M.empty ∈ turn p := by
    have he : (world M).mem M.empty (code (M := M) i) := by
      rw [mem, code_turn]
      exact empty_code _
    exact h.1 _ hi _ he
  rcases support e with ⟨i, rfl⟩ | ⟨i, rfl⟩ | ⟨i, rfl⟩ | ⟨i, rfl⟩
  · exact h.not_self ((self i _).mpr rfl)
  · exact h.not_self ((mem_record i _).mpr (.inl rfl))
  · rw [former_turn] at gap
    exact empty_not_atom (gap _ (code_atom _))
  · rw [entry_turn] at gap
    exact empty_not_record (gap _ (code_record _))

variable [M.Has .extensionality] {w : M.Domain}

theorem real_fixed (hw : M.Naturals w) (h : M.Real w p) : turn p = p := by
  have na : tagA M ∉ w := hw.single_not_mem isZero_empty ((mem_single _ _).mpr rfl)
  have nr : tagR M ∉ w := hw.single_not_mem isZero_empty ((mem_single _ _).mpr rfl)
  have nn (i : M.Domain) : atom i ∉ w :=
    fun k => na (hw.down k _ ((mem_upair _ _ _).mpr (.inl rfl)))
  apply Classical.byContradiction
  intro e
  rcases support e with ⟨i, rfl⟩ | ⟨i, rfl⟩ | ⟨i, rfl⟩ | ⟨i, rfl⟩
  · exact na (h _ ((mem_upair _ _ _).mpr (.inl rfl)))
  · exact nr (h _ ((mem_upair _ _ _).mpr (.inl rfl)))
  · exact nn i (h _ ((mem_single _ _).mpr rfl))
  · exact nn i (h _ (mem_entry.mpr (.inr (.inl rfl))))

variable [M.Has .foundation] [M.Has .replacement]

/-- The atom construction as a reversible change of columns. -/
def exchange (M : MembershipModel.{u}) [M.Has .extensionality] [M.Has .pairing]
    [M.Has .union] [M.Has .separation] [M.Has .foundation] [M.Has .replacement] : Switch M :=
  matching.switch definable recovered

theorem nonregular (hw : M.Naturals w) : (exchange M).Nonregular w :=
  ⟨hw, fun _ hn => real_fixed hw (hw.down hn), fun _ hr => real_fixed hw hr,
    ⟨atom (M := M) w, self w⟩, fun h => old_fixed h, fun h => new_fixed (M := M) h⟩

theorem profile [M.Has .infinity] [M.Has .powerset] : (world M).SameProfile M := by
  obtain ⟨_, hw⟩ := exists_naturals (M := M)
  exact (nonregular hw).sameProfile

end AtomCoding

end TopologyByExample.Forcing.MembershipModel
