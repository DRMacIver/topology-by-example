/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardFanOrder
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Varying the enumerations in the ordinal fan

Leave the enumerations of the countable initial segments as parameters.
The recursion uses the first term reaching the target ordinal, with a
zero boundary value when the target has already been reached. This gives
a statement about possible cofinalities without fixing a choice function.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Order

namespace TopologyByExample.Cardinals.Standard

namespace OrdinalFanOrder

open OmegaOne

/-- The conditions on an enumeration and the corresponding walk function.
For each nonzero μ the enumeration may repeat terms. -/
def Presentation (e : OmegaOne → ℕ → OmegaOne) (f : OmegaOne → OmegaOne → ℕ) : Prop :=
  (∀ n, e ⊥ n = ⊥) ∧
  (∀ μ, ⊥ < μ → range (e μ) = Iio μ) ∧
  (∀ μ a, μ ≤ a → f μ a = 0) ∧
  (∀ μ a, a < μ → ∃ j : ℕ, a ≤ e μ j ∧ (∀ i < j, e μ i < a) ∧
    f μ a = max j (f (e μ j) a))

/-- The pointwise order on thresholds for the specified walk function. -/
abbrev PosetFor (f : OmegaOne → OmegaOne → ℕ) :=
  {g : Column → ℕ // ∀ μ : OmegaOne, {j : Column | j.val < μ ∧ f μ j.val < g j}.Finite}

/-- The enumerations in the definition of the space satisfy the presentation. -/
theorem presentation_enumIio : Presentation enumIio coherentSeq := by
  classical
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro n
    simp [enumIio]
  · intro μ hμ
    exact Subset.antisymm (range_subset_iff.mpr fun n ↦ enumIio_lt ⟨⊥, hμ⟩ n)
      (fun _ h ↦ exists_enumIio_eq h)
  · intro μ a h
    rw [coherentSeq, WellFounded.fix_eq, dite_eq_right h.not_gt]
  · intro μ a ha
    refine ⟨enumIdx μ a, le_enumIio_enumIdx ha, ?_, coherentSeq_of_lt ha⟩
    exact fun _ h ↦ lt_of_not_ge fun he ↦ h.not_ge (enumIdx_le he)

end OrdinalFanOrder

open OrdinalFanOrder OmegaOne

/-- Some enumeration of each countable initial segment gives this cofinality. -/
def AdmitsOrdinalFanCof (κ : Cardinal.{0}) : Prop :=
  ∃ (e : OmegaOne → ℕ → OmegaOne) (f : OmegaOne → OmegaOne → ℕ),
    Presentation e f ∧ Order.cof (PosetFor f) = κ

/-- The particular choices defining the ordinal fan give its threshold cofinality. -/
theorem admits_ordinalFanCof : AdmitsOrdinalFanCof ordinalFanCof :=
  ⟨enumIio, coherentSeq, presentation_enumIio, ordinalFanCof_eq.symm⟩

assert_standard_axioms admits_ordinalFanCof

end TopologyByExample.Cardinals.Standard
