/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.SetTheory.Cardinal.Continuum
import Mathlib.Tactic.Choose

/-!
# Countable interpolation on a large set of rows

We use the countable-coordinate analogue of the Hewitt–Marczewski–Pondiczery
argument. Code the rows by binary strings of length continuum. A countable list
of rows is distinguished by the tests at countably many positions, one for
each pair. The tests, their answers and a list of desired natural numbers fit
in a single real.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Cardinal

namespace TopologyByExample.OpenProblems.Resolved.NovakRows

private abbrev Code :=
  (ℕ → ℕ → ℕ → Bool) × (ℕ → ℕ → ℕ → Bool) × (ℕ → ℕ)

private noncomputable def readCode (a : Code) (r : (ℕ → Bool) → Bool) : ℕ := by
  classical
  exact if h : ∃ n, ∀ j k, r (a.1 j k) = a.2.1 n j k then a.2.2 h.choose else 0

/-- A matrix with continuum many columns and up to two-to-the-continuum many
rows realizes every prescribed natural-number labelling of countably many rows
in some column. -/
public theorem rows (R : Type) (hR : #R ≤ 2 ^ 𝔠) :
    ∃ g : R → (ℕ → Bool) → ℕ, ∀ C : Set R, C.Countable → ∀ m : R → ℕ,
      ∃ i, ∀ r ∈ C, g r i = m r := by
  classical
  have hc : #Code = #(ℕ → Bool) := by
    simp only [Code, mk_prod, mk_arrow, lift_id, mk_bool, mk_nat, two_power_aleph0,
      aleph0_power_aleph0, continuum_power_aleph0, continuum_mul_self]
  obtain ⟨e⟩ := Cardinal.eq.mp hc
  have hsize : #R ≤ #((ℕ → Bool) → Bool) := by
    simpa only [mk_arrow, lift_id, mk_bool, mk_nat, two_power_aleph0] using hR
  obtain ⟨b⟩ := (le_def _ _).mp hsize
  refine ⟨fun r i ↦ readCode (e.symm i) (b r), ?_⟩
  intro C hC m
  by_cases he : C.Nonempty
  · have : Nonempty C := he.to_subtype
    have : Countable C := hC.to_subtype
    obtain ⟨t, ht⟩ := exists_surjective_nat C
    let x (n : ℕ) : R := (t n).val
    have pair (j k : ℕ) : ∃ i, b (x j) i = b (x k) i → x j = x k := by
      by_cases h : x j = x k
      · exact ⟨default, fun _ ↦ h⟩
      · obtain ⟨i, hi⟩ := Function.ne_iff.mp (b.injective.ne h)
        exact ⟨i, fun hh ↦ (hi hh).elim⟩
    choose test htest using pair
    let a : Code := (test, fun n j k ↦ b (x n) (test j k), fun n ↦ m (x n))
    refine ⟨e a, fun r hr ↦ ?_⟩
    obtain ⟨j, hj⟩ := ht ⟨r, hr⟩
    have hj' : x j = r := congrArg Subtype.val hj
    change readCode (e.symm (e a)) (b r) = m r
    rw [← hj', e.symm_apply_apply]
    have hex : ∃ n, ∀ u v, b (x j) (a.1 u v) = a.2.1 n u v := ⟨j, fun _ _ ↦ rfl⟩
    rw [readCode, dite_eq_left hex]
    exact congrArg m (htest j hex.choose (hex.choose_spec j hex.choose)).symm
  · exact ⟨default, fun r hr ↦ (he ⟨r, hr⟩).elim⟩

end TopologyByExample.OpenProblems.Resolved.NovakRows
