/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Alephs.Indices
public import TopologyByExample.Forcing.Cichon.Alephs.Levels
import Mathlib.Tactic.FinCases

/-!
# Targets corresponding to a list of indices

The eight regular parameters are taken at their specified levels.
The last position is raised to the ground continuum if necessary.
This change affects only the all-equal request.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Cichon

universe u

open Cardinal Thinning

namespace Indices

variable (r : Indices)

/-- The parameters to use before the initial collapse. -/
def target : Targets.{u} 4 where
  b i := level (r.label ⟨i.val + 1, by omega⟩)
  d i := level (r.label ⟨8 - i.val, by omega⟩)
  c := max 𝔠 (level r.last)
  uncountable _ := uncountable _
  le i := mono_level (r.mono (by simp only [Fin.mk_le_mk]; omega))
  le_c i := (mono_level (r.le_last _)).trans (le_max_right _ _)
  b_mono _ _ h := mono_level (r.mono (Nat.succ_le_succ h))
  d_anti _ _ h := mono_level (r.mono (Nat.sub_le_sub_left h _))
  b_regular _ := regular _
  d_regular _ := regular _
  c_power := power r.last
  c_uncountable := aleph0_lt_continuum.trans_le (le_max_left _ _)

theorem mono_target {s : Indices} (h : r.last ≤ s.last) :
    r.target.{u}.c ≤ s.target.c := max_le_max le_rfl (mono_level h)

theorem last_level (h : r.last ≠ 1) : r.target.{u}.c = level r.last := by
  have hp := r.positive 9
  change 1 ≤ r.last at hp
  have hl : 2 ≤ r.last := by omega
  exact max_eq_right ((above 0).le.trans (mono_level hl))

private theorem earlier (i : Fin 10) (hi : i ≠ 9) :
    r.target.{u}.entry i.val = level (r.label i) := by
  fin_cases i
  · change ℵ₁ = level (r.label 0)
    rw [first]
    rfl
  all_goals first | rfl | exact (hi rfl).elim

theorem entry (h : r.last ≠ 1) (i : Fin 10) :
    r.target.{u}.entry i.val = level (r.label i) := by
  by_cases hi : i = 9
  · subst i
    exact r.last_level h
  exact r.earlier i hi

theorem entry_one (h : r.last = 1) (i : Fin 10) (hi : i ≠ 9) :
    r.target.{u}.entry i.val = ℵ₁ := by
  rw [r.earlier i hi, r.all_one h]
  rfl

theorem entry_last (h : r.last = 1) : r.target.{u}.entry 9 = 𝔠 := by
  change max 𝔠 (level.{u} r.last) = _
  rw [h]
  exact max_eq_left aleph_one_le_continuum

end Indices

end TopologyByExample.Forcing.Cichon
