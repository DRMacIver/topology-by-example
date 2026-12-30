/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch57To70

/-!
# TBE-OP-3777: multiplicative `τ`-normal functors and power functors

We refute the catalogue statement `LvivMultiplicativeTauNormalFunctorIsPower`. The counterexample
is the identity functor with `τ = ℵ₁`: it satisfies every hypothesis, since there is no
`τ`-normal functor for a cardinal `τ ≤ ℵ₀`, so minimality of `ℵ₁` is automatic. It is not a
power `X ↦ X^I` with `#I = ℵ₁`, as the two-point space shows.

This file was written by Claude Sonnet 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Function Topology TopologicalSpace
open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Opit2Ch57To70
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.TbeOp3777

/-- The identity functor is `τ`-normal for every uncountable `τ`. -/
theorem isTauNormal_id (τ : Cardinal.{0}) (hτ : ℵ₀ < τ) :
    IsTauNormalCompFunctor τ (fun X _ => X) (fun _ inst => inst) (fun f => f) := by
  refine ⟨hτ, fun X _ hX hX' => ⟨hX, hX'⟩, fun X Y _ _ _ _ _ _ f hf => hf,
    fun X _ _ _ => rfl, fun X Y Z _ _ _ _ _ _ _ _ _ f g _ _ => rfl,
    fun X Y _ _ _ _ _ _ f hf => hf, fun X Y _ _ _ _ _ _ f _ hf => hf, ?_,
    fun X _ _ _ => ⟨fun h => h, fun h => h, fun h => h⟩, ?_, ?_, ?_⟩
  · intro X _ _ _
    let := metrizableSpaceMetric X
    refine le_trans ?_ hτ.le
    exact (csInf_le' (s := {κ : Cardinal.{0} | ∃ B : Set (Set X), IsTopologicalBasis B ∧ #B = κ})
      ⟨countableBasis X, isBasis_countableBasis X, rfl⟩).trans
      (countable_countableBasis X).le_aleph0
  · intro X _ _ _ ι A _
    simp only [Subtype.range_coe_subtype, ofPred_mem_eq]
  · intro X Y _ _ _ _ _ _ f A _ _
    simp only [Subtype.range_coe_subtype, ofPred_mem_eq]
  · intro I _ _ X _ _ p _ _ _
    exact ⟨IsEmbedding.subtypeVal, Subtype.range_coe_subtype⟩

/-- The catalogue statement of TBE-OP-3777 is false. -/
theorem disproved : ¬ LvivMultiplicativeTauNormalFunctorIsPower := by
  intro H
  have hτ : ℵ₀ < Order.succ (ℵ₀ : Cardinal.{0}) := Order.lt_succ ℵ₀
  obtain ⟨I, hI, η, -⟩ := H (Order.succ ℵ₀) (fun X _ => X) (fun _ inst => inst) (fun f => f)
    (isTauNormal_id _ hτ)
    (fun κ hκ h => (Order.lt_succ_iff.mp hκ).not_gt h.1)
    (fun X Y _ _ _ _ _ _ => bijective_id)
  have e : Bool ≃ (I → Bool) := (η Bool inferInstance inferInstance).toEquiv
  have h2 : #(I → Bool) = 2 ^ #I := by simp
  have h3 : #(I → Bool) = 2 := by
    rw [← Cardinal.mk_congr e]
    exact Cardinal.mk_bool
  have h4 : ℵ₀ < (2 : Cardinal.{0}) := by
    rw [← h3, h2, hI]
    exact hτ.trans (Cardinal.cantor _)
  exact h4.not_gt (Cardinal.natCast_lt_aleph0 (n := 2))

end TopologyByExample.OpenProblems.Resolved.TbeOp3777
