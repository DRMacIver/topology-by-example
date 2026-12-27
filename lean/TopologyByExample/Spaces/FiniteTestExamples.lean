/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteTestBasic
public import TopologyByExample.Spaces.OmegaOne

/-!
# Binary, ordinal and injective tests

Three choices ask membership, equality or exact identity. A fourth
choice identifies all ordinals below a specified bound.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FiniteTests

open Set

open Classical in
/-- The binary question of membership in a set. -/
def bit {Y : Type} (A : Set Y) (y : Y) : Bool :=
  if y ∈ A then true else false

theorem bit_reads {Y : Type} (A : Set Y) : ∀ y ∈ A, ∀ z ∉ A, bit A y ≠ bit A z := by
  intro y hy z hz
  simp [bit, hy, hz]

/-- All binary tests on a set of tips. -/
abbrev binary (Y : Type) : Data where
  Y := Y
  I := Set Y
  K := Bool
  label := bit
  distinguish y := ⟨{{y}}, fun z hz ↦
    ⟨{y}, Finset.mem_singleton_self _, bit_reads {y} y rfl z fun h ↦ hz (Eq.symm h)⟩⟩

theorem binary_universal (Y : Type) : (binary Y).Universal :=
  fun A ↦ ⟨A, bit_reads A⟩

/-- Binary equality tests only. -/
abbrev equalities (Y : Type) : Data where
  Y := Y
  I := Y
  K := Bool
  label i := bit {i}
  distinguish y := ⟨{y}, fun z hz ↦
    ⟨y, Finset.mem_singleton_self _, bit_reads {y} y rfl z fun h ↦ hz (Eq.symm h)⟩⟩

/-- An injective single test. -/
abbrev identityTest (Y : Type) : Data where
  Y := Y
  I := Unit
  K := Y
  label _ y := y
  distinguish _ := ⟨{()}, fun _ hz ↦ ⟨(), Finset.mem_singleton_self _, hz⟩⟩

/-- The test at an ordinal identifies each earlier ordinal separately. -/
abbrev bounded : Data where
  Y := OmegaOne
  I := OmegaOne
  K := Option OmegaOne
  label i y := if y < i then some y else none
  distinguish y := by
    obtain ⟨i, hi⟩ := exists_gt y
    refine ⟨{i}, fun z hz ↦ ⟨i, Finset.mem_singleton_self _, ?_⟩⟩
    rw [ite_eq_left hi]
    split
    · exact fun h ↦ hz (Option.some.inj h)
    exact Option.some_ne_none _

end TopologyByExample.FiniteTests
