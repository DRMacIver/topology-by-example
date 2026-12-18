/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.LinesWithOrigins
public import TopologyByExample.Theorems.SparseTwin013
import Mathlib.Analysis.Real.Cardinality

/-!
# The discrete fibre of the line with continuum many origins

Written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov (@ep599).
-/

public section

open Set Cardinal

namespace TopologyByExample.LineWithOrigins

/-- The projection has continuum many points over zero in the real-indexed example. -/
theorem continuumFibre :
    ∃ s : Set (LineWithOrigins ℝ), IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s := by
  obtain ⟨_, h⟩ := isClosed_range_origin_and_not_accPt (I := ℝ)
  obtain ⟨hc, hd⟩ := isClosed_and_isDiscrete_iff_forall_not_accPt.mpr h
  refine ⟨_, hc, hd, ?_⟩
  rw [mk_range_eq _ WithOrigins.origin_injective, mk_real]

end TopologyByExample.LineWithOrigins
