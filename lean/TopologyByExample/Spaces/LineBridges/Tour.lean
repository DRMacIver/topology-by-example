/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Nat.Pairing
public import Mathlib.Data.Rat.Denumerable
public import Mathlib.Topology.Instances.Rat
public import Mathlib.NumberTheory.Real.Irrational

/-!
# A dense sequence on countably many lines

Arrange the requests for rational points so that successive requests
visit different lines. Between two requests insert a new line with
a larger index than either one. This will prevent any pair of lines
from being joined twice.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LineBridges

namespace BridgedEarring

/-- Schedule all pairs of natural numbers with alternating parity
in the first entry. -/
def scan : ℕ ≃ ℕ × ℕ where
  toFun n := (2 * (Nat.unpair (n / 2)).1 + n % 2, (Nat.unpair (n / 2)).2)
  invFun p := 2 * Nat.pair (p.1 / 2) p.2 + p.1 % 2
  left_inv n := by
    dsimp
    rw [show (2 * (Nat.unpair (n / 2)).1 + n % 2) / 2 = (Nat.unpair (n / 2)).1 by omega,
      Nat.pair_unpair]
    omega
  right_inv p := by
    dsimp
    rw [show (2 * Nat.pair (p.1 / 2) p.2 + p.1 % 2) / 2 = Nat.pair (p.1 / 2) p.2 by omega,
      Nat.unpair_pair]
    exact Prod.ext (by dsimp; omega) rfl

/-- The line visited by the kth request. -/
def request (k : ℕ) := (scan k).1

theorem request_le (k : ℕ) : request k ≤ k := by
  change 2 * (Nat.unpair (k / 2)).1 + k % 2 ≤ k
  have := Nat.unpair_left_le (k / 2)
  omega

theorem request_parity (k : ℕ) : request k % 2 = k % 2 := by
  change (2 * (Nat.unpair (k / 2)).1 + k % 2) % 2 = k % 2
  omega

/-- The kth request as a line and a rational coordinate on it. -/
def index : ℕ ≃ ℕ × ℚ :=
  scan.trans (Equiv.prodCongr (Equiv.refl _) (Denumerable.eqv ℚ).symm)

/-- A rational point of a line, with its coordinate taken as a real number. -/
def rational (p : ℕ × ℚ) : ℕ × ℝ := (p.1, (p.2 : ℝ))

theorem rational_injective : Injective rational := fun _ _ e ↦
  Prod.ext (congrArg (Prod.fst : ℕ × ℝ → ℕ) e)
    (Rat.cast_injective (α := ℝ) (congrArg Prod.snd e))

theorem rational_dense : DenseRange rational :=
  (surjective_id : Surjective (id : ℕ → ℕ)).denseRange.prodMap Rat.denseRange_cast

/-- At position 2k make the kth request. At position 2k+1 visit line k+2. -/
def visit (n : ℕ) : ℕ × ℝ :=
  if n % 2 = 0 then rational (index (n / 2)) else (n / 2 + 2, √2)

theorem even (k : ℕ) : visit (2 * k) = rational (index k) := by
  simp only [visit, show 2 * k % 2 = 0 by omega, ite_true, show 2 * k / 2 = k by omega]

theorem odd (k : ℕ) : visit (2 * k + 1) = (k + 2, √2) := by
  simp only [visit, show (2 * k + 1) % 2 = 1 by omega, one_ne_zero, ite_false,
    show (2 * k + 1) / 2 = k by omega]

theorem parity (k : ℕ) : ∃ n, k = 2 * n ∨ k = 2 * n + 1 :=
  ⟨k / 2, by omega⟩

theorem visit_injective : Injective visit := by
  intro m n h
  obtain ⟨a, rfl | rfl⟩ := parity m <;>
    obtain ⟨b, rfl | rfl⟩ := parity n <;>
    simp only [even, odd] at h
  · rw [index.injective (rational_injective h)]
  · exact (irrational_sqrt_two.ne_rat (index a).2 (congrArg Prod.snd h).symm).elim
  · exact (irrational_sqrt_two.ne_rat (index b).2 (congrArg Prod.snd h)).elim
  have he : a + 2 = b + 2 := congrArg Prod.fst h
  omega

theorem visit_dense : DenseRange visit := by
  apply rational_dense.mono
  rintro _ ⟨p, rfl⟩
  obtain ⟨k, rfl⟩ := index.surjective p
  exact ⟨2 * k, even k⟩

end BridgedEarring

end TopologyByExample.LineBridges
