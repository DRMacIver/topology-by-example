/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.Query

/-!
# Coding queries by reals

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set Cardinal Order

namespace Query

private abbrev Token := ℕ × List ℕ × Label

private def token : Query → Token
  | relation i => (0, [i], fun _ ↦ false)
  | less => (1, [], fun _ ↦ false)
  | equal => (2, [], fun _ ↦ false)
  | name c => (3, [], c)
  | subst l _ => (4, l, fun _ ↦ false)
  | neg _ => (5, [], fun _ ↦ false)
  | conj _ _ => (6, [], fun _ ↦ false)
  | any _ => (7, [], fun _ ↦ false)
  | ex _ => (8, [], fun _ ↦ false)

private def child : Query → ℕ → Query
  | subst _ q, _ => q
  | neg q, _ => q
  | conj p q, i => if i = 0 then p else q
  | any p, i => p i
  | ex q, _ => q
  | q, _ => q

private def trace (q : Query) : List ℕ → Token
  | [] => token q
  | i :: l => trace (child q i) l

private theorem trace_injective : Function.Injective trace := by
  intro p q h
  induction p generalizing q <;> have he := congrFun h [] <;>
    have hg : ∀ i, trace (child _ i) = trace (child q i) :=
      fun i ↦ funext fun l ↦ congrFun h (i :: l)
  all_goals cases q <;> simp [trace, token] at he
  all_goals simp only [child] at hg
  all_goals first
    | rfl
    | (have h₀ := hg 0; have h₁ := hg 1; dsimp at h₀ h₁; grind)
    | (have h₀ := hg 0; grind)
    | (apply congrArg any; funext i; solve_by_elim)

theorem size : #Query ≤ 𝔠 := by
  have ht : #Token ≤ 𝔠 := by
    simp only [Token, Label, mk_prod, mk_nat, mk_list_eq_aleph0, lift_id, mk_arrow, mk_bool]
    exact mul_le_of_le aleph0_le_continuum aleph0_le_continuum
      (mul_le_of_le aleph0_le_continuum aleph0_le_continuum (by simp))
  apply (mk_le_of_injective trace_injective).trans
  rw [← power_def, mk_list_eq_aleph0]
  exact (power_le_power_right ht).trans_eq continuum_power_aleph0

end Query

end TopologyByExample.Approachability
