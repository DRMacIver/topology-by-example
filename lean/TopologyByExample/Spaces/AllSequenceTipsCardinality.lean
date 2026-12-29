/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AllSequenceTips
public import Mathlib.Analysis.Real.Cardinality

/-!
# The cardinality of the space of all sequence tips

Encode every isolated point by a constant sequence, leaving the injective
sequences for their tips.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal

namespace TopologyByExample.AllSequenceTips

open Space

/-- The tips and isolated points together have cardinality at most the continuum. -/
theorem cardinality_le : #Space ≤ 𝔠 := by
  let code : Space → ℕ → ℝ
    | pt x => fun _ ↦ x
    | tip s => s
  have hne (s : ℕ ↪ ℝ) (x : ℝ) : code (tip s) ≠ code (pt x) := by
    intro h
    exact (zero_ne_one : (0 : ℕ) ≠ 1) (s.injective
      ((congrFun h 0).trans (congrFun h 1).symm))
  have hi : Function.Injective code := by
    rintro (x | s) (y | t) h
    · exact congrArg pt (congrFun h 0)
    · exact (hne t x h.symm).elim
    · exact (hne s y h).elim
    exact congrArg tip (Function.Embedding.ext (congrFun h))
  refine (mk_le_of_injective hi).trans_eq ?_
  rw [mk_arrow, lift_id, lift_id, mk_real, mk_nat, continuum_power_aleph0]

end TopologyByExample.AllSequenceTips
