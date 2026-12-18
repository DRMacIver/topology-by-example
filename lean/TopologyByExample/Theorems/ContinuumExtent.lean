/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.TinyBundle009

/-!
# Uncountable extent and the continuum

Written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov (@ep599).
-/

public section
open Cardinal Filter Topology Set

namespace TopologyByExample

universe u

private theorem closedDiscreteContinuum_aux {X : Type u} [TopologicalSpace X]
    (hc : continuum.{u} = aleph 1) (he : ¬∀ s : Set X, ¬s.Countable → ∃ x, AccPt x (𝓟 s)) :
    ∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s := by
  rw [countableExtent_iff] at he
  push Not at he
  obtain ⟨s, hs, hd, hu⟩ := he
  refine ⟨s, hs, hd, ?_⟩
  rw [hc, ← not_lt, lt_aleph_one_iff, le_aleph0_iff_set_countable]
  exact hu

/-- Under CH any witness to uncountable extent has size at least continuum. -/
theorem closedDiscreteContinuum_of_not_countableExtent_of_ch {X : Type u} [TopologicalSpace X]
    (hc : continuum.{0} = aleph 1) (he : ¬∀ s : Set X, ¬s.Countable → ∃ x, AccPt x (𝓟 s)) :
    ∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s := by
  refine closedDiscreteContinuum_aux ?_ he
  simpa using congrArg Cardinal.lift.{u, 0} hc

/-- The same conclusion is unconditional when the ambient cardinality identifies
the continuum with the first uncountable cardinal. -/
theorem closedDiscreteContinuum_of_not_countableExtent_of_alephOne {X : Type u}
    [TopologicalSpace X] (ha : #X = aleph 1) (hc : ¬ #X < 𝔠)
    (he : ¬∀ s : Set X, ¬s.Countable → ∃ x, AccPt x (𝓟 s)) :
    ∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s :=
  closedDiscreteContinuum_aux
    (le_antisymm ((le_of_not_gt hc).trans_eq ha) (aleph_one_le_iff.mpr aleph0_lt_continuum)) he

end TopologyByExample
