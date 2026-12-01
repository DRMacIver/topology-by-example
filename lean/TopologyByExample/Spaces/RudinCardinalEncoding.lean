/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RudinTopology
public import Mathlib.SetTheory.Cardinal.Ordinal
public import Mathlib.Data.Nat.Pairing

/-!
# Encoding countably many ambient points in Rudin's space

Replace each ordinal `a` by `ω₁ * (a + 1)`. This is injective and has cofinality
`ω₁`. A diagonal rearrangement moves each encoded coordinate to a strictly
larger coordinate bound. Thus a countable sequence of arbitrary ambient points
can be encoded by a single point with constant cofinality `ω₁`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set
open scoped Cardinal Ordinal

namespace TopologyByExample.RudinDowker

/-- An injective ordinal encoding with fixed uncountable cofinality. -/
def inflate (a : Ordinal.{0}) : Ordinal.{0} := ω₁ * (a + 1)

/-- The encoding is strictly increasing. -/
theorem inflate_strictMono : StrictMono inflate := by
  intro a b hab
  apply mul_lt_mul_of_pos_left _ (Ordinal.omega_pos 1)
  simpa only [Order.succ_eq_add_one] using (Order.succ_lt_succ hab)

/-- Every encoded ordinal has cofinality `ℵ₁`. -/
theorem cof_inflate (a : Ordinal.{0}) : (inflate a).cof = ℵ₁ := by
  rw [inflate, mul_add, mul_one, Ordinal.cof_add _ (Ordinal.omega_pos _).ne',
    Cardinal.cof_omega_one]

/-- Moving one coordinate upward leaves enough room for the ordinal encoding. -/
theorem inflate_lt_next {m k : ℕ} (hmk : m ≤ k) (a : Coordinate m) :
    inflate (ordinal a) < Ordinal.omega (k + 2) := by
  apply Ordinal.isPrincipal_mul_omega
  · exact Ordinal.omega_strictMono (by norm_cast; omega)
  · apply (Cardinal.isSuccLimit_omega (k + 2)).add_one_lt
    exact (ordinal_le a).trans_lt (Ordinal.omega_strictMono (by norm_cast; omega))

/-- Encode a countable array of bounded coordinates as one point of the space. -/
def encodeAmbientSequence (x : ℕ → Ambient) : Space where
  coord
    | 0 => coordinate 0 ω₁ (by simp)
    | k + 1 => coordinate (k + 1)
        (inflate (ordinal (x (Nat.unpair k).1 (Nat.unpair k).2)))
        (by simpa only [Nat.cast_add, Nat.cast_one, add_assoc, one_add_one_eq_two] using
          (inflate_lt_next (Nat.unpair_right_le k)
            (x (Nat.unpair k).1 (Nat.unpair k).2)).le)
  cofinalities := by
    refine ⟨2, fun n ↦ ?_⟩
    cases n <;> simp only [ordinal_coordinate, Cardinal.cof_omega_one, cof_inflate]
    all_goals exact ⟨Cardinal.aleph0_lt_aleph_one,
      Cardinal.aleph.strictMono (by norm_num)⟩

/-- The diagonal encoding loses no coordinate of any input point. -/
theorem encodeAmbientSequence_injective : Function.Injective encodeAmbientSequence := by
  intro x y h
  funext i m
  apply ordinal_injective
  apply inflate_strictMono.injective
  have he := congrArg (fun z : Space ↦ ordinal (z.coord (Nat.pair i m + 1))) h
  simp only [encodeAmbientSequence, ordinal_coordinate] at he
  rw [Nat.unpair_pair] at he
  exact he

/-- The space is large enough to encode a countable sequence of ambient points. -/
theorem cardinal_ambient_sequence_le : Cardinal.mk (ℕ → Ambient) ≤ Cardinal.mk Space :=
  Cardinal.mk_le_of_injective encodeAmbientSequence_injective

end TopologyByExample.RudinDowker
