/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
import TopologyByExample.OpenProblems.Resolved.TauDiagonalBounds

/-!
# The one-piece partition in TBE-OP-3755

For a one-piece partition of a dominating family, the first alternative of the
formal partition property always holds. But no single meagre set covers the reals.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/
public section

open Cardinal Set TopologyByExample.CardinalCharacteristics

namespace TopologyByExample.OpenProblems.Resolved.AvoidingMiddlesSingleton

/-- TBE-OP-3755. The formal implication fails for a singleton index type. -/
theorem disproved : ¬ SpmAndArxivSurveys.TsabanCovMeagreLeAddAvoidingMiddles := by
  intro h
  have hle : covMeagre ≤ 1 := by
    apply h 1 univ (fun g => ⟨g, mem_univ _, 0, fun _ _ => le_rfl⟩)
    intro ι P hi hu _
    obtain ⟨e⟩ := Cardinal.eq.mp (hi.trans (mk_eq_one Unit).symm)
    let i := e.symm ()
    have he (j : ι) : j = i := e.injective (Subsingleton.elim _ _)
    refine ⟨i, fun g => Or.inl ⟨g, ?_, 0, fun _ _ => le_rfl⟩⟩
    obtain ⟨j, hj⟩ := mem_iUnion.mp (show g ∈ ⋃ j, P j by rw [hu]; trivial)
    rwa [he j] at hj
  exact (one_lt_aleph0.trans aleph0_lt_aleph_one).not_ge
    (TauDiagonalBounds.alephOne_le_covMeagre.trans hle)

end TopologyByExample.OpenProblems.Resolved.AvoidingMiddlesSingleton
