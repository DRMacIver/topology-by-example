/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.NoSTopology
public import TopologyByExample.Theorems.NoSGame

/-!
# Countable spread under the Proper Forcing Axiom

Todorčević's exclusion of S-spaces is applied to regular pieces.
A zero-dimensional piece is regular, with no separation assumption.
We use Teruyuki Yorioka's account of the forcing argument in his
2012 slides on killing S-spaces with a coherent Suslin tree.

This file was written by Codex (OpenAI GPT-6) working under the direction
of Evgenii Pavlov.
-/

open Set Cardinal
open scoped Ordinal
open TopologyByExample.SetTheory

namespace TopologyByExample.NoS

private theorem omega_free (hPFA : PFA) (U : OmegaOne → Set OmegaOne)
    (hs : ∀ A : Set OmegaOne, ¬A.Countable → ∃ B : Set OmegaOne, B ⊆ A ∧ B.Countable ∧
      ∀ F : Finset OmegaOne, ∃ b ∈ B, ∀ f ∈ F, b ∉ U f)
    (hf : ∀ A : Set OmegaOne, A.Countable → ∀ F : Finset OmegaOne, ∃ x ∉ A,
      ∀ f ∈ F, f ∉ U x) :
    ∃ B : Set OmegaOne, ¬B.Countable ∧ ∀ x ∈ B, ∀ y ∈ B, x < y → x ∉ U y := by
  apply free_set hPFA OmegaOne.countable_Iic _ (fun _ h ↦ OmegaOne.bddAbove_of_countable h)
    U hs hf
  change #((ω₁ : Ordinal.{0}).ToType) ≤ ℵ₁
  rw [Cardinal.mk_toType, Ordinal.card_omega]

variable {X : Type*} [TopologicalSpace X]

/-- Todorčević's theorem on regular spaces of countable spread. -/
public theorem pfa_regular (hPFA : PFA) [RegularSpace X] [CountableSpread X] :
    HereditarilyLindelofSpace X :=
  regular (omega_free hPFA)

/-- No separation axiom is needed for the countable-dimensional version. -/
public theorem pfa_dimensional (hPFA : PFA) [CountableDimensionalSpace X] [CountableSpread X] :
    HereditarilyLindelofSpace X :=
  countable_dimensional (omega_free hPFA)

end TopologyByExample.NoS
