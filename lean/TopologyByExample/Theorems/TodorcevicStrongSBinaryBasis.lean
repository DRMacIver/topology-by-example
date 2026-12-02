/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Bases
public import Mathlib.Topology.Separation.Basic

/-!
# Binary codes retaining a second-countable topology

Membership in a countable open basis gives an injective binary code for a
T0 space. The code need not be continuous in the original topology. Instead,
any topology making the code continuous is finer than the original topology.
This is the direction needed when refining arbitrary sets of reals.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- A countable sequence whose range is a topological basis. -/
structure BinaryBasis (X : Type*) [TopologicalSpace X] where
  /-- The basis sets, with empty sets allowed to handle an empty space. -/
  sets : ℕ → Set X
  /-- The sequence is a basis for the specified original topology. -/
  basis : IsTopologicalBasis (range sets)

/-- Every second-countable topology has such a sequence of basis sets. -/
theorem nonempty_binaryBasis (X : Type*) [TopologicalSpace X] [SecondCountableTopology X] :
    Nonempty (BinaryBasis X) := by
  let B := insert ∅ (countableBasis X)
  have hc : B.Countable := (countable_countableBasis X).insert ∅
  obtain ⟨v, hv⟩ := hc.exists_surjective (by exact ⟨∅, mem_insert _ _⟩)
  have hrange : range (fun n ↦ (v n).val) = B := by
    ext U
    constructor
    · rintro ⟨n, rfl⟩
      exact (v n).property
    · intro hU
      obtain ⟨n, hn⟩ := hv ⟨U, hU⟩
      exact ⟨n, congrArg Subtype.val hn⟩
  refine ⟨⟨fun n ↦ (v n).val, ?_⟩⟩
  rw [hrange]
  exact (isBasis_countableBasis X).insert_empty

namespace BinaryBasis

variable {X : Type*} [TopologicalSpace X] (B : BinaryBasis X)

/-- The binary code records membership in each basis set. -/
def code (x : X) (n : ℕ) : Bool := by
  classical
  exact decide (x ∈ B.sets n)

/-- The code separates points in a T0 space. -/
theorem injective_code [T0Space X] : Function.Injective B.code := by
  intro x y h
  apply B.basis.eq_iff.2
  rintro _ ⟨n, rfl⟩
  have hn := congrFun h n
  simpa only [code, decide_eq_decide] using hn

/-- Continuity of the natural-valued code implies continuity into the original space. -/
theorem continuous_of_code {Y : Type*} [TopologicalSpace Y] {f : Y → X}
    (hf : Continuous (fun y n ↦ (B.code (f y) n).toNat)) : Continuous f := by
  apply B.basis.continuous_iff.2
  rintro _ ⟨n, rfl⟩
  have hn := (isOpen_discrete ({1} : Set ℕ)).preimage ((continuous_apply n).comp hf)
  convert hn using 1
  ext y
  simp [code]

end BinaryBasis
end TopologyByExample
