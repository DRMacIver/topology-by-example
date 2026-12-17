/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.CpOmegaOnePlusOne.Metacompact
public import TopologyByExample.Theorems.CpOmegaOnePlusOne.NotLindelof
import Mathlib.Tactic.TypeStar

/-!
# The `{0, 1}`-valued functions on `[0, ω₁]`

For any space `X`, composing with the inclusion `{0, 1} → ℝ` is a closed embedding of
`C_p(X, {0, 1})` into `C_p(X)` (`TopologyByExample.CpOrdinal.isClosedEmbedding_boolToReal`).
For `X = [0, ω₁]` the indicators of the initial segments lie in its image, so
`C_p([0, ω₁], {0, 1})` is metacompact but not Lindelöf.

Both function spaces are presented as subtypes of the products `X → Bool` and `X → ℝ`.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.CpOrdinal

/-- The inclusion `{0, 1} → ℝ`, sending `true` to `1` and `false` to `0`. -/
def boolDigit (b : Bool) : ℝ := if b then 1 else 0

/-- The inclusion `{0, 1} → ℝ` is a closed embedding. -/
theorem isClosedEmbedding_boolDigit : IsClosedEmbedding boolDigit :=
  (continuous_of_discreteTopology : Continuous boolDigit).isClosedEmbedding
    (by intro x y; cases x <;> cases y <;> simp [boolDigit])

variable {X : Type*} [TopologicalSpace X]

/-- A continuous `{0, 1}`-valued function, as a continuous real-valued function. -/
def boolToReal (f : {f : X → Bool // Continuous f}) : {f : X → ℝ // Continuous f} :=
  ⟨boolDigit ∘ f.val, isClosedEmbedding_boolDigit.continuous.comp f.property⟩

/-- The image of `boolToReal` consists of the functions with values in `{0, 1}`. -/
theorem range_boolToReal :
    range (boolToReal (X := X)) = {f | ∀ x, f.val x ∈ range boolDigit} := by
  ext f
  constructor
  · rintro ⟨g, rfl⟩ x
    exact mem_range_self _
  · intro hf
    choose g hg using (show ∀ x, ∃ b, boolDigit b = f.val x from hf)
    have he : boolDigit ∘ g = f.val := funext hg
    have hc : Continuous g :=
      isClosedEmbedding_boolDigit.isEmbedding.continuous_iff.mpr (he.symm ▸ f.property)
    exact ⟨⟨g, hc⟩, Subtype.ext he⟩

/-- `C_p(X, {0, 1})` is a closed subspace of `C_p(X)`. -/
theorem isClosedEmbedding_boolToReal : IsClosedEmbedding (boolToReal (X := X)) := by
  have hc : Continuous (boolToReal (X := X)) := by
    apply Continuous.subtype_mk
    exact continuous_pi fun x =>
      isClosedEmbedding_boolDigit.continuous.comp ((continuous_apply x).comp continuous_subtypeVal)
  have he : IsEmbedding (boolToReal (X := X)) :=
    IsEmbedding.of_comp (g := (Subtype.val : {f : X → ℝ // Continuous f} → X → ℝ)) hc
      continuous_subtypeVal
      ((IsEmbedding.piMap (fun _ : X => isClosedEmbedding_boolDigit.isEmbedding)).comp
        IsEmbedding.subtypeVal)
  refine ⟨he, ?_⟩
  rw [range_boolToReal, ofPred_forall]
  exact isClosed_iInter fun x =>
    isClosedEmbedding_boolDigit.isClosed_range.preimage (continuous_eval x)

/-- The indicators of the initial segments of `[0, ω₁]` are `{0, 1}`-valued. -/
theorem range_iicIndicator_subset :
    range iicIndicator ⊆ range (boolToReal (X := OnePoint OmegaOne)) := by
  rw [range_boolToReal]
  rintro _ ⟨i, rfl⟩ x
  obtain ⟨z, rfl⟩ := OmegaOnePlusOne.homeomorphWithTop.symm.surjective x
  rw [iicIndicator_apply]
  by_cases h : z ∈ Iic (i : WithTop OmegaOne)
  · exact ⟨true, by simp [h, boolDigit]⟩
  · exact ⟨false, by simp [h, boolDigit]⟩

/-- `C_p([0, ω₁], {0, 1})` is metacompact. -/
theorem metacompactSpace_cpBool :
    MetacompactSpace {f : OnePoint OmegaOne → Bool // Continuous f} :=
  let := metacompact_cp
  isClosedEmbedding_boolToReal.metacompactSpace

/-- `C_p([0, ω₁], {0, 1})` is not Lindelöf: the indicators of the initial segments form an
uncountable closed discrete subset. -/
theorem not_lindelofSpace_cpBool :
    ¬ LindelofSpace {f : OnePoint OmegaOne → Bool // Continuous f} := by
  intro hl
  have hi : IsLindelof (range iicIndicator) := by
    have hpre :=
      (isClosed_range_iicIndicator.preimage isClosedEmbedding_boolToReal.continuous).isLindelof
    have him := hpre.image isClosedEmbedding_boolToReal.continuous
    rwa [image_preimage_eq_of_subset range_iicIndicator_subset] at him
  obtain ⟨s, hs, hcov⟩ := hi.elim_countable_subcover isolating isOpen_isolating
    (by rintro _ ⟨i, rfl⟩; exact mem_iUnion.mpr ⟨i, iicIndicator_mem_isolating i⟩)
  refine not_countable_univ (hs.mono fun i _ => ?_)
  obtain ⟨j, hj, hij⟩ := mem_iUnion₂.mp (hcov (mem_range_self i))
  rwa [eq_of_iicIndicator_mem_isolating hij]

end TopologyByExample.CpOrdinal
