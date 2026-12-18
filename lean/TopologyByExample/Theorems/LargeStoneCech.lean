/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Cardinals.TinyBundle004
public import TopologyByExample.Cardinals.TinyBundle006
public import TopologyByExample.Theorems.GridProperties

/-!
# The Stone–Čech compactification of a large discrete space

Apply the cardinal estimates for ultrafilter spaces to the discrete
power set of the reals.

Written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Cardinal

namespace TopologyByExample.LargeStoneCech

private theorem large : ℵ₀ < #(Set ℝ) := by
  rw [mk_set, mk_real]
  exact aleph0_lt_continuum.trans (cantor _)

/-- Every principal ultrafilter is isolated. -/
theorem isolated : HasIsolatedPoint (Ultrafilter (Set ℝ)) :=
  ⟨pure ∅, Cardinals.Standard.isOpen_singleton_pure (Set ℝ) ∅⟩

/-- The principal singletons give an uncountable family of disjoint open sets. -/
theorem not_ccc :
    ¬ ∀ S : Set (Set (Ultrafilter (Set ℝ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  intro h
  exact large.not_ge ((Cardinals.Standard.mk_le_cellularity_ultrafilter (Set ℝ)).trans_eq
    (Cardinals.cellularity_eq_aleph0_iff.mpr h))

/-- Uniform ultrafilters witness uncountable π-character. -/
theorem not_piCharacter : ¬ CountablePiCharacter (Ultrafilter (Set ℝ)) := by
  intro h
  exact large.not_ge ((Cardinals.Standard.mk_le_piCharacter_ultrafilter (Set ℝ)).trans_eq
    (Cardinals.piCharacter_eq_aleph0_iff.mpr h))

/-- The ultrafilter space has more than two to the continuum many points. -/
theorem not_cardinalityAtMostTwoToC : ¬ #(Ultrafilter (Set ℝ)) ≤ 2 ^ 𝔠 := by
  rw [mk_ultrafilter_of_infinite, mk_set, mk_real]
  exact not_le_of_gt ((cantor (2 ^ 𝔠)).trans (cantor _))

end TopologyByExample.LargeStoneCech
