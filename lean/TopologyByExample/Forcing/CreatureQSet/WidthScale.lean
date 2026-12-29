/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Filter.AtTopBot.Basic
public import TopologyByExample.Forcing.CreatureQSet.Class
import Mathlib.Computability.Primrec.List
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import TopologyByExample.Forcing.CreatureQSet.Primitive

/-!
# Widths measured against a scale

Taking fourth roots preserves the condition that a fixed power of the width eventually
dominates a given scale. This lets the same localization argument use either the number
of points or its logarithm.

The proof for the number of points was written by Claude (Anthropic's AI model).
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.CreatureQSet

open TransitiveModel PartitionForcing

/-- Widths of which some fixed power eventually dominates the scale. -/
def widthsAbove (scale : ℕ → ℕ) (M : Set ZFSet.{u}) [TransitiveModel M] : WidthClass M where
  Wide c := ∃ i : ℕ, ∀ᶠ j in Filter.atTop, scale j ≤ c j ^ i
  root := by
    intro e γ hγ hg h1 hw
    obtain ⟨φ, hφ⟩ := exists_width_of_primrec (V := M) (f := fun n ↦ n.sqrt.sqrt)
      (Primrec.nat_iff.mp (Primrec.nat_sqrt.comp .nat_sqrt))
    have := hφ.mem
    have := hγ.mem
    have hω : ZFSet.omega.{u} ∈ M := omega_mem
    obtain ⟨ρ, hρ⟩ := exists_width (V := M) (R := fun n m ↦ ∃ a ∈ ZFSet.omega.{u},
      ZFSet.pair n a ∈ γ ∧ ZFSet.pair a m ∈ φ) (by zfdef) (c := fun n ↦ (e n).sqrt.sqrt)
      fun n m ↦ by
        simp only [exists_mem_omega, Width.pair_iff hφ, Width.pair_iff hγ]
        simp
    have key (n : ℕ) : n.sqrt.sqrt ^ 4 ≤ n := by
      calc _ = (n.sqrt.sqrt * n.sqrt.sqrt) * (n.sqrt.sqrt * n.sqrt.sqrt) := by ring
        _ ≤ n.sqrt * n.sqrt := Nat.mul_le_mul (Nat.sqrt_le _) (Nat.sqrt_le _)
        _ ≤ n := Nat.sqrt_le _
    have hs {k n : ℕ} (h : k ^ 4 ≤ n) : k ≤ n.sqrt.sqrt := by
      rw [Nat.le_sqrt, Nat.le_sqrt]
      exact (by ring : k * k * (k * k) = k ^ 4).trans_le h
    have hg' : Grows fun n ↦ (e n).sqrt.sqrt := fun k ↦ by
      obtain ⟨m, hm⟩ := hg (k ^ 4)
      exact ⟨m, fun n hn ↦ hs (hm n hn)⟩
    refine ⟨_, ρ, hρ, hg', fun n ↦ hs (by simpa using h1 n), ?_, fun n ↦ key _⟩
    obtain ⟨i, hi⟩ := hw
    obtain ⟨m, hm⟩ := hg' 2
    refine ⟨8 * i, ?_⟩
    filter_upwards [hi, Filter.eventually_ge_atTop m] with n hn hmn
    have h2 : 2 ≤ (e n).sqrt.sqrt := hm n hmn
    have h3 : e n ≤ (e n).sqrt.sqrt ^ 8 := by
      by_contra hc
      have := hs (k := (e n).sqrt.sqrt + 1) (n := e n) (by
        refine le_trans ?_ (not_le.mp hc).le
        generalize (e n).sqrt.sqrt = q at h2
        calc (q + 1) ^ 4 ≤ (q * q) ^ 4 := Nat.pow_le_pow_left (by nlinarith) _
          _ = q ^ 8 := by ring)
      omega
    rw [pow_mul]
    exact hn.trans (Nat.pow_le_pow_left h3 _)

end TopologyByExample.Forcing.CreatureQSet
