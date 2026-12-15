/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.FiniteProfileGeneral
public import TopologyByExample.Cardinals.FiniteProfileNecessary
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Classification of the unfloored finite profiles

In the T₀ quotient one needs at most two points in addition to a largest
antichain to prescribe both the density and the Lindelöf degree. In the
whole space, prescribe the extent by repeating minimal points of this quotient.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.Cardinals.Unfloored

open Cardinal

variable {n r w a b e : ℕ}

/-- The possible triples of density, Lindelöf degree and spread at each positive
finite size in the T₀ case. -/
theorem t0_profile_iff (hn : 0 < n) :
    (∃ (X : Type) (_ : TopologicalSpace X), T0Space X ∧ Profile X n n a b w b) ↔
      0 < a ∧ 0 < b ∧ a ≤ w ∧ b ≤ w ∧
      w + (if a < w then 1 else 0) + (if b < w then 1 else 0) ≤ n := by
  constructor
  · rintro ⟨X, t, _, h⟩
    have : Finite X := mk_lt_aleph0_iff.mp (by rw [h.size]; exact natCast_lt_aleph0)
    have : Nonempty X := mk_ne_zero_iff.mp (by rw [h.size]; exact_mod_cast hn.ne')
    exact size_constraints h
  rintro ⟨ha, hb, haw, hbw, hr⟩
  exact exists_t0_profile n w a b ha hb haw hbw hr

/-- The complete list of constraints on all six counts at each positive finite size. -/
theorem finite_profile_iff (hn : 0 < n) :
    (∃ (X : Type) (_ : TopologicalSpace X), Profile X n r a b w e) ↔
      0 < a ∧ 0 < b ∧ a ≤ w ∧ b ≤ w ∧
      w + (if a < w then 1 else 0) + (if b < w then 1 else 0) ≤ r ∧
      e ≤ b ∧ r + (b - e) ≤ n ∧ (r < n → b < r ∨ e < b) := by
  constructor
  · rintro ⟨X, t, h⟩
    have : Finite X := mk_lt_aleph0_iff.mp (by rw [h.size]; exact natCast_lt_aleph0)
    have : Nonempty X := mk_ne_zero_iff.mp (by rw [h.size]; exact_mod_cast hn.ne')
    obtain ⟨ha, hb, haw, hbw, hr⟩ := size_constraints h
    exact ⟨ha, hb, haw, hbw, hr, repetition_constraints h⟩
  rintro ⟨ha, hb, haw, hbw, hr, he, hs, hx⟩
  exact exists_finite_profile n r w a b e ha hb haw hbw hr he hs hx

/-- The only profile at size zero has every count zero. -/
theorem empty_profile_iff :
    (∃ (X : Type) (_ : TopologicalSpace X), Profile X 0 r a b w e) ↔
      r = 0 ∧ a = 0 ∧ b = 0 ∧ w = 0 ∧ e = 0 := by
  constructor
  · rintro ⟨X, t, h⟩
    have : IsEmpty X := mk_eq_zero_iff.mp (by simp [h.size])
    have h' := profile_discrete h.size
    exact ⟨by exact_mod_cast h.weight.symm.trans h'.weight,
      by exact_mod_cast h.density.symm.trans h'.density,
      by exact_mod_cast h.lindelofDegree.symm.trans h'.lindelofDegree,
      by exact_mod_cast h.spread.symm.trans h'.spread,
      by exact_mod_cast h.extent.symm.trans h'.extent⟩
  rintro ⟨rfl, rfl, rfl, rfl, rfl⟩
  let : TopologicalSpace Empty := ⊥
  exact ⟨Empty, inferInstance, profile_discrete (by simp)⟩

/-- The triple of the 93-point example first occurs on 47 points. -/
theorem example_triple_iff (hn : 0 < n) :
    (∃ (X : Type) (_ : TopologicalSpace X), T0Space X ∧ Profile X n n 6 42 45 42) ↔
      47 ≤ n := by
  rw [t0_profile_iff hn]
  norm_num

assert_standard_axioms t0_profile_iff
assert_standard_axioms finite_profile_iff
assert_standard_axioms empty_profile_iff
assert_standard_axioms example_triple_iff

end TopologyByExample.Cardinals.Unfloored
