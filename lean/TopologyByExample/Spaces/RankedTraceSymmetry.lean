/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedTracePairs

/-!
# Translations and reflections

Explicit motions exhibit algebraic obstructions and a fixed-point-free map.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.RankedTrace

variable {X : Type} [TopologicalSpace X] {r : X ≃ Branch}

theorem no_hfpp : ¬ HomeomorphismFixedPointProperty (Space r) := by
  intro h
  obtain ⟨x, hx⟩ := h.out (lift r (Motion.shift 1))
  linarith [show 1 + out x = out x from congrArg out hx]

theorem not_abelian : ¬ AbelianHomeomorphismGroup (Space r) := by
  intro h
  have he := congrArg (fun g : Space r ≃ₜ Space r ↦ out (g (out.symm 0)))
    (h.out (lift r (Motion.shift 1)) (lift r (Motion.reflection 0)))
  change (0 : ℝ) - (1 + 0) = 1 + (0 - 0) at he
  norm_num at he

theorem not_torsion : ¬ TorsionHomeomorphismGroup (Space r) := by
  intro h
  let f : Space r → Space r := lift r (Motion.shift 1)
  have he (n : ℕ) : out (f^[n] (out.symm 0)) = n := by
    induction n with
    | zero => exact (Nat.cast_zero (R := ℝ)).symm
    | succ n ih =>
      rw [iterate_succ_apply']
      change 1 + out (f^[n] (out.symm 0)) = _
      rw [ih, Nat.cast_succ, add_comm]
  obtain ⟨n, hn, hf⟩ := h.out (lift r (Motion.shift 1))
  have h0 : (0 : ℝ) = n := (congrArg out (congrFun hf (out.symm 0))).symm.trans (he n)
  exact Nat.ne_of_gt hn (by exact_mod_cast h0.symm)

theorem uncountable_group : ¬ CountableHomeomorphismGroup (Space r) := by
  intro h
  have := h.out
  have hi : Injective (fun c : ℝ ↦ lift r (Motion.shift c)) := by
    intro a b he
    exact add_right_cancel (show a + (0 : ℝ) = b + 0 from
      congrArg (fun g : Space r ≃ₜ Space r ↦ out (g (out.symm 0))) he)
  exact not_countable (Function.Injective.countable hi)

end TopologyByExample.RankedTrace
