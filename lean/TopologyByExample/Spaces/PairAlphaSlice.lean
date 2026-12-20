/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MADLabelled
public import TopologyByExample.Theorems.PairAlternativeAlpha

/-!
# An α₄ space which fails α₃

Take the zero and one classes in the countable labelling of a maximal
almost-disjoint family. The slicing property gives the two trace conditions
of the orthogonal-family criterion.

## References

* E. K. van Douwen, An anti-Hausdorff Fréchet space in which convergent
  sequences have unique limits, Lemmas 7.2–7.5 (the labelled family).

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.Alpha.Slice

open MADSlicing Orthogonal

/-- The sets bearing a specified label. -/
def part (n : ℕ) : Set (Set ℕ) :=
  {a ∈ labelledFamily.family | labelledFamily.label a = n}

private theorem finite_trace {X : Set ℕ} {m : ℕ} (h : Avoids (part m) X) (n : ℕ) :
    (trace (part n) X).Finite := by
  by_contra hi
  have hp : Positive (part n) X := hi
  have hx : Positive labelledFamily.family X := hp.family_mono (fun _ ha ↦ ha.1)
  obtain ⟨a, ha, hinf⟩ := (labelledFamily.captures m X (subset_univ _) hx).nonempty
  exact hinf (by rw [inter_comm]; exact h a ha)

/-- Any two different labels yield an orthogonal pair satisfying both trace conditions. -/
theorem pair {m n : ℕ} (hne : m ≠ n) : Pair (part m) (part n) := by
  have h := labelledFamily.maximal
  have hp := positive_univ h.toIsAlmostDisjointFamily labelledFamily.infinite
  have hq : Positive (part n) univ := labelledFamily.captures n univ subset_rfl hp
  refine ⟨hq.mono (support_subset _ _), fun _ ha ↦ h.infinite_members _ ha.1,
    fun b hb a ha ↦ ?_, fun _ hh ↦ finite_trace hh _, fun _ hh ↦ finite_trace hh _⟩
  exact h.finite_inter hb.1 ha.1 (fun he ↦ hne (ha.2.symm.trans (he ▸ hb.2)))

/-- The countable space with convergence at zero determined by the zero-labelled family. -/
def Point := ℕ

instance : TopologicalSpace Point := Orthogonal.topology (part 0)
instance : Countable Point := inferInstanceAs (Countable ℕ)
instance : Nonempty Point := inferInstanceAs (Nonempty ℕ)
instance : Nontrivial Point := inferInstanceAs (Nontrivial ℕ)

/-- The convergence criterion at the single distinguished point. -/
theorem converges_iff (S : Set ℕ) :
    @Converges Point _ (0 : ℕ) S ↔ Avoids (part 0) S :=
  Orthogonal.converges_iff (part 0) S

/-- Selecting a transversal uses the one-labelled family. -/
theorem four : Space .four Point :=
  Orthogonal.four (pair (m := 0) (n := 1) zero_ne_one)

/-- The one-labelled family also supplies the rows witnessing failure of α₃. -/
theorem not_three : ¬Space .three Point :=
  Orthogonal.not_three (pair (m := 0) (n := 1) zero_ne_one)

end TopologyByExample.Alpha.Slice
