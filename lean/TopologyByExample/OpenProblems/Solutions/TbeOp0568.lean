/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0568.InfiniteShift

/-!
# Nonreducibility to equivalence of measures

R. Wang, *Comparisons of benchmark equivalence relations*, arXiv:2610.35025v2,
Theorems 4.7 and 4.9, gives the real-exponent threshold and the null-sequence result.
Here we adapt the finite-torus obstruction in §4 to Cantor cylinder codes.

The proof uses short binary translations. On each orbit of such translations the codes
are all equivalent and thus lie in a separable space for the variation distance. A late
change of bits gives a small mean variation. Averaging a finite quadratic inequality
for square roots of cylinder probabilities then finds an axis half-turn of small mean
variation in each large block. A summable subsequence produces two equivalent codes
whose real sequences differ by infinitely many half-turns.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function
open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.EncyclopediaAndHandbook
open MeasureTheory
open scoped BigOperators

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0568

private theorem measurable_cylinder {F : (ℕ → ℝ) → CantorProbMeasure}
    (hF : IsBorelMap F) (s : List Bool) :
    Measurable (fun x ↦ (F x).val s) := by
  apply measurable_of_isOpen
  intro U hU
  have hc : Continuous (fun μ : CantorProbMeasure ↦ μ.val s) :=
    (continuous_apply s).comp continuous_subtypeVal
  exact hF _ (hU.preimage hc) {A | MeasurableSet A} (fun _ ho ↦ ho.measurableSet)
    (fun A hm ↦ show MeasurableSet Aᶜ from MeasurableSet.compl hm)
    (fun g hm ↦ show MeasurableSet (⋃ n, g n) from
      MeasurableSet.iUnion (fun n ↦ hm n))

private theorem nonreduction (R : (ℕ → ℝ) → (ℕ → ℝ) → Prop)
    (hR : R = EquivC0 ∨ ∃ p : ℕ, 3 ≤ p ∧ R = EquivEllP p) :
    ¬ IsBorelReducible R EquivMeasure := by
  rintro ⟨F, hF, hred⟩
  obtain ⟨a, ca, hs, hf, hi⟩ := coding R hR
  have hm (s) : Measurable fun x ↦ (F (a x)).val s :=
    (measurable_cylinder hF s).comp ca.measurable
  obtain ⟨x, z, hinf, heq⟩ := infinite_half_turns (F ∘ a) hm
    (fun x b ↦ (hred _ _).mp (hs x b)) (fun x z hz ↦ (hred _ _).mp (hf x z hz))
  exact hi x z hinf ((hred _ _).mpr heq)

/-- TBE-OP-0568 holds for every integer exponent at least three. -/
theorem proved : EllPNotBorelReducibleToMeasureEquivForPGtTwo :=
  fun p hp ↦ nonreduction _ (.inr ⟨p, hp, rfl⟩)

/-- TBE-OP-0763 has a negative answer for the null-sequence relation. -/
theorem cZero_disproved : ¬ CZeroBorelReducibleToMeasureEquiv :=
  nonreduction _ (.inl rfl)

end TopologyByExample.OpenProblems.Solutions.TbeOp0568
