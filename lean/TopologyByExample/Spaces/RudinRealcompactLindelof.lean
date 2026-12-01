/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RudinRealcompactProfile

/-!
# An uncountable open partition of Rudin's realcompactification

Clopen coordinate cuts at the least point realise every binary pattern. Their
countable intersections form an open partition indexed by all binary sequences,
so the space is not Lindelöf.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace
open scoped Cardinal Ordinal
open TopologyByExample.RudinDowker

namespace TopologyByExample.RudinRealcompactification

/-- The two zeroth-coordinate choices used in the binary encoding. -/
def binaryInput (b : Bool) : Coordinate 0 := if b then constantOmegaOne.coord 0 else zero 0

/-- Encode every binary sequence with all coordinate cofinalities equal to `ℵ₁`. -/
def binaryPoint (s : ℕ → Bool) : Space where
  coord
    | 0 => constantOmegaOne.coord 0
    | n + 1 => coordinate (n + 1) (inflate (ordinal (binaryInput (s n))))
        (by simpa only [Nat.cast_add, Nat.cast_one, add_assoc, one_add_one_eq_two] using
          (inflate_lt_next (Nat.zero_le n) (binaryInput (s n))).le)
  cofinalities := by
    intro n
    cases n with
    | zero => exact RudinDowker.uncountable_cofinality constantOmegaOne 0
    | succ n => simpa only [ordinal_coordinate, cof_inflate] using Cardinal.aleph0_lt_aleph_one

/-- Read the coordinates above the least allowed value. -/
def binaryPattern (x : Space) (n : ℕ) : Bool :=
  decide (constantOmegaOne.coord (n + 1) < x.coord (n + 1))

/-- The binary encoding realises its prescribed pattern. -/
theorem binaryPattern_binaryPoint (s : ℕ → Bool) : binaryPattern (binaryPoint s) = s := by
  funext n
  simp only [binaryPattern, binaryPoint, ← ordinal_lt_ordinal, ordinal_coordinate,
    constantOmegaOne]
  cases hs : s n with
  | false => simp [binaryInput, zero, ordinal_coordinate, inflate]
  | true =>
    have h : ω₁ < inflate ω₁ := by
      simpa only [inflate, zero_add, mul_one] using inflate_strictMono (Ordinal.omega_pos 1)
    simp only [binaryInput, ↓reduceIte, constantOmegaOne,
      ordinal_coordinate, h, decide_true]

/-- Every binary sequence occurs as a coordinate-cut pattern. -/
theorem binaryPattern_surjective : Function.Surjective binaryPattern :=
  fun s ↦ ⟨binaryPoint s, binaryPattern_binaryPoint s⟩

/-- Every fibre of the pattern map is open. -/
theorem isOpen_binaryPattern_fiber (s : ℕ → Bool) : IsOpen (binaryPattern ⁻¹' {s}) := by
  have he : binaryPattern ⁻¹' {s} = ⋂ n,
      if s n then {x : Space | x.coord (n + 1) ≤ constantOmegaOne.coord (n + 1)}ᶜ
      else {x : Space | x.coord (n + 1) ≤ constantOmegaOne.coord (n + 1)} := by
    ext x
    simp only [mem_preimage, mem_singleton_iff, funext_iff, mem_iInter, binaryPattern]
    apply forall_congr'
    intro n
    cases s n <;> simp
  rw [he]
  apply PSpace.isOpen_iInter
  intro n
  split_ifs
  · exact (isClopen_coordinate_le (n + 1) (constantOmegaOne.coord (n + 1))).compl.isOpen
  · exact (isClopen_coordinate_le (n + 1) (constantOmegaOne.coord (n + 1))).isOpen

/-- Rudin's realcompactification is not Lindelöf. -/
theorem not_lindelofSpace : ¬LindelofSpace Space := by
  intro h
  let := h
  let : TopologicalSpace (ℕ → Bool) := ⊥
  let : DiscreteTopology (ℕ → Bool) := ⟨rfl⟩
  have hc : Continuous binaryPattern :=
    (IsLocallyConstant.iff_isOpen_fiber.2 isOpen_binaryPattern_fiber).continuous
  let : LindelofSpace (ℕ → Bool) :=
    LindelofSpace.of_continuous_surjective hc binaryPattern_surjective
  have he : Cardinal.mk (ℕ → Bool) = Cardinal.continuum := by
    simp only [Cardinal.mk_arrow, Cardinal.mk_bool, Cardinal.mk_nat, Cardinal.lift_id,
      Cardinal.two_power_aleph0]
  have : Countable (ℕ → Bool) := countable_of_Lindelof_of_discrete
  have hcount := Cardinal.mk_le_aleph0 (α := ℕ → Bool)
  rw [he] at hcount
  exact Cardinal.aleph0_lt_continuum.not_ge hcount

end TopologyByExample.RudinRealcompactification
