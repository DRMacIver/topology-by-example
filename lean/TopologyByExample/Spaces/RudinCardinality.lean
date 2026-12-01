/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RudinCardinalEncoding
public import Mathlib.SetTheory.Cardinal.Continuum

/-!
# The exact cardinality of Rudin's Dowker space

The cardinality is `ℵ_ω ^ ℵ₀`. The lower bound uses the diagonal encoding of
countably many ambient points; the ambient space already has cardinality at
least `ℵ_ω`. This also makes the comparisons with the continuum and its power
set explicit, without silently imposing any continuum hypothesis.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set
open scoped Cardinal Ordinal

namespace TopologyByExample.RudinDowker

/-- A bounded coordinate interval has its corresponding infinite cardinality. -/
theorem cardinal_coordinate (n : ℕ) : Cardinal.mk (Coordinate n) = Cardinal.aleph (n + 1) := by
  simp only [Coordinate, Cardinal.mk_toType, Order.succ_eq_add_one, Ordinal.card_add_one,
    Ordinal.card_omega, Cardinal.add_one_eq (Cardinal.aleph0_le_aleph _)]

/-- Evaluation at any coordinate is surjective on the ambient product. -/
theorem ambient_eval_surjective (n : ℕ) : Function.Surjective (fun x : Ambient ↦ x n) := by
  classical
  intro a
  exact ⟨Function.update zero n a, Function.update_self n a zero⟩

/-- The ambient product dominates every finite aleph. -/
theorem aleph_nat_le_cardinal_ambient (n : ℕ) : Cardinal.aleph n ≤ Cardinal.mk Ambient := by
  calc
    Cardinal.aleph n ≤ Cardinal.aleph (n + 1) := Cardinal.aleph.monotone le_self_add
    _ = Cardinal.mk (Coordinate n) := (cardinal_coordinate n).symm
    _ ≤ Cardinal.mk Ambient := Cardinal.mk_le_of_surjective (ambient_eval_surjective n)

/-- The ambient product has cardinality at least `ℵ_ω`. -/
theorem aleph_omega_le_cardinal_ambient : Cardinal.aleph.{0} ω ≤ Cardinal.mk Ambient := by
  rw [Cardinal.aleph_limit Ordinal.isSuccLimit_omega0]
  apply ciSup_le'
  intro a
  obtain ⟨n, hn⟩ := Ordinal.lt_omega0.1 a.property
  simpa only [hn] using aleph_nat_le_cardinal_ambient n

/-- The ambient product is bounded by the countable power of `ℵ_ω`. -/
theorem cardinal_ambient_le : Cardinal.mk Ambient ≤ Cardinal.aleph.{0} ω ^ ℵ₀ := by
  rw [Cardinal.mk_pi]
  calc
    Cardinal.prod (fun n : ℕ ↦ Cardinal.mk (Coordinate n)) ≤
        Cardinal.prod (fun _ : ℕ ↦ Cardinal.aleph.{0} ω) := by
      apply Cardinal.prod_le_prod
      intro n
      rw [cardinal_coordinate]
      exact Cardinal.aleph.monotone (by
        simpa only [Nat.cast_add, Nat.cast_one] using (Ordinal.natCast_lt_omega0 (n + 1)).le)
    _ = Cardinal.aleph.{0} ω ^ ℵ₀ := by simp [Cardinal.prod_const]

/-- Rudin's exact source carrier has cardinality `ℵ_ω ^ ℵ₀`. -/
theorem cardinality : Cardinal.mk Space = Cardinal.aleph.{0} ω ^ ℵ₀ := by
  apply le_antisymm
  · exact (Cardinal.mk_le_of_injective (fun x y h ↦ Space.ext h)).trans cardinal_ambient_le
  · calc
      Cardinal.aleph.{0} ω ^ ℵ₀ ≤ Cardinal.mk Ambient ^ ℵ₀ :=
        Cardinal.power_le_power_right aleph_omega_le_cardinal_ambient
      _ = Cardinal.mk (ℕ → Ambient) := by simp
      _ ≤ Cardinal.mk Space := cardinal_ambient_sequence_le

/-- The space has at least continuum many points. -/
theorem continuum_le_cardinal : Cardinal.continuum.{0} ≤ Cardinal.mk Space := by
  rw [cardinality, Cardinal.continuum]
  exact Cardinal.power_le_power_right
    ((Cardinal.natCast_le_aleph0 (n := 2)).trans (Cardinal.aleph0_le_aleph _))

/-- The space also has at least `ℵ_ω` points. -/
theorem aleph_omega_le_cardinal : Cardinal.aleph.{0} ω ≤ Cardinal.mk Space := by
  rw [cardinality]
  exact Cardinal.self_le_power _ Cardinal.one_le_aleph0

/-- Comparison with a cardinal fixed by countable powers reduces to `ℵ_ω`. -/
theorem cardinal_le_iff {c : Cardinal.{0}} (hc : c ^ ℵ₀ = c) :
    Cardinal.mk Space ≤ c ↔ Cardinal.aleph.{0} ω ≤ c := by
  constructor
  · exact aleph_omega_le_cardinal.trans
  · intro h
    rw [cardinality]
    exact (Cardinal.power_le_power_right h).trans_eq hc

/-- Rudin's space has cardinality continuum exactly when `ℵ_ω ≤ 𝔠`. -/
theorem cardinal_eq_continuum_iff :
    Cardinal.mk Space = Cardinal.continuum.{0} ↔ Cardinal.aleph.{0} ω ≤ Cardinal.continuum.{0} := by
  rw [le_antisymm_iff, and_iff_left continuum_le_cardinal]
  apply cardinal_le_iff
  rw [Cardinal.continuum, ← Cardinal.power_mul, Cardinal.aleph0_mul_aleph0]

/-- The power-set comparison is likewise equivalent to an explicit inequality. -/
theorem cardinal_le_two_power_continuum_iff :
    Cardinal.mk Space ≤ 2 ^ Cardinal.continuum.{0} ↔
      Cardinal.aleph.{0} ω ≤ 2 ^ Cardinal.continuum.{0} := by
  apply cardinal_le_iff
  rw [← Cardinal.power_mul,
    Cardinal.mul_eq_left Cardinal.aleph0_le_continuum Cardinal.aleph0_le_continuum
      Cardinal.aleph0_ne_zero]

end TopologyByExample.RudinDowker
