/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.CohenPermutations
public import TopologyByExample.Forcing.Logic.SymmetricRange
public import TopologyByExample.Forcing.Logic.SymmetricZF
public import TopologyByExample.Forcing.Logic.GroundNaturals

/-!
# The unordered set of Cohen reals

Each column name has a singleton support. The name for the
whole set is fixed by every permutation. The natural numbers
are ordinary ground names for von Neumann numerals.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u v

namespace TopologyByExample.Forcing

open ZFFormula

namespace BinaryCohen

open MembershipModel ForcingOrder

noncomputable section

/-- Interpret the full iterative ground by check names. -/
abbrev ground : system.model.Ground iterative.{0} :=
  system.ground Trees.wf

/-- A name for the ground natural numbers. -/
def omega : system.Name := ground.name (Full.omega _)

/-- A ground numeral. -/
def num (n : Nat) : system.Name := ground.name (Full.numeral _ n)

theorem move_num (g : order.Aut) (n : Nat) :
    g.move (num n).val = (num n).val := g.move_check (V := iterative) Trees.wf _

theorem rename_num (σ : Permutation) (n : Nat) :
    system.rename σ.admitted (num n) = num n := Subtype.ext (move_num _ _)

theorem num_eq {p : Condition} {i j : Nat} (h : system.model.eq p (num i) (num j)) :
    i = j := Full.numeral_injective (ground.faithful p _ _ h)

theorem num_mem (p : Condition) (i : Nat) : system.model.mem p (num i) omega :=
  (ground.holds_mem p _ _).mpr (Full.numeral_mem i)

theorem num_lt (p : Condition) {i j : Nat} (h : i < j) :
    system.model.mem p (num i) (num j) :=
  (ground.holds_mem p _ _).mpr (Full.numeral_lt.mpr h)

/-- Put numeral k into column i exactly on conditions giving that bit value one. -/
def column (i : Nat) : order.Name :=
  order.assemble (fun t : {t : Nat × Condition // t.2.bit i t.1 = some true} =>
    (num t.val.1).val) (fun t => t.val.2)

theorem edge_column (i : Nat) (x : order.Name) (p : Condition) :
    order.edge (column i) x p ↔ ∃ k, (num k).val = x ∧ p.bit i k = some true := by
  rw [column, edge_assemble]
  constructor
  · rintro ⟨⟨⟨k, q⟩, h⟩, he, rfl⟩
    exact ⟨k, he, h⟩
  rintro ⟨k, rfl, h⟩
  exact ⟨⟨(k, p), h⟩, rfl, rfl⟩

theorem move_column (σ : Permutation) (i : Nat) :
    σ.aut.move (column i) = column (σ.send i) := by
  apply σ.aut.name_eq
  intro x p
  rw [edge_column, edge_column]
  refine exists_congr fun k => and_congr ?_ ?_
  · exact ⟨fun h => σ.aut.move_inj ((move_num σ.aut k).trans h),
      fun h => (move_num σ.aut k).symm.trans (congrArg _ h)⟩
  exact iff_of_eq (congrArg (· = some true) (σ.at_send p i k))

theorem hs_column (i : Nat) : system.HS (column i) := by
  refine .intro _ ⟨i+1, fun σ h => ?_⟩ ?_
  · exact (move_column σ i).trans (congrArg column (h i (Nat.lt_succ_self i)))
  rintro x ⟨p, he⟩
  obtain ⟨n, rfl, _⟩ := (edge_column i x p).mp he
  exact (num n).property

/-- A real in the symmetric model. -/
def real (i : Nat) : system.Name := ⟨column i, hs_column i⟩

theorem rename_real (σ : Permutation) (i : Nat) :
    system.rename σ.admitted (real i) = real (σ.send i) :=
  Subtype.ext (move_column σ i)

theorem invariant : system.Invariant real := by
  rintro _ ⟨σ, rfl⟩ i
  exact ⟨_, rename_real σ i⟩

/-- The set of the Cohen reals. -/
def reals : system.Name := system.range real invariant

theorem real_mem (p : Condition) (i : Nat) : system.model.mem p (real i) reals :=
  Symmetries.mem_range invariant p i

end

end BinaryCohen

end TopologyByExample.Forcing
