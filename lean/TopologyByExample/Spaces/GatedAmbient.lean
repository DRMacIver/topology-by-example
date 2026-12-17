/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GatedLimit
import TopologyByExample.Theorems.CompactAbelian.DeterminedIffMetrizable
import TopologyByExample.Theorems.CompactAbelian.L2ConvolutionCompact
import TopologyByExample.Theorems.CompactAbelian.PeterWeyl
import TopologyByExample.Theorems.CompactAbelian.SeparableQuotient
import TopologyByExample.Theorems.CompactAbelian.SeparableQuotientOnto
import TopologyByExample.Theorems.SparseTwin007
import TopologyByExample.Theorems.SparseTwin008
import TopologyByExample.Theorems.SparseTwin009
import TopologyByExample.Theorems.SparseTwin010
import TopologyByExample.Theorems.SparseTwin012
import TopologyByExample.Theorems.SparseTwin013
import TopologyByExample.Theorems.SparseTwin049
import TopologyByExample.Theorems.LeafBundle021
import TopologyByExample.Theorems.OrdinalCardinalities

/-!
# Coordinates of the ambient cube

There are only continuum many coordinates over all the countable stages.
The ambient product is therefore separable, and evaluation embeds it in
a single block. Already the initial block has cardinality two to the continuum.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.Gated.Iteration

private theorem small_omega : #OmegaOne ≤ 𝔠 :=
  OrdinalCardinalities.omegaOne.trans_le aleph_one_le_continuum

private theorem separable {X Y : Type} [TopologicalSpace Y] [SeparableSpace Y]
    [Nonempty Y] (h : #X ≤ 𝔠) : SeparableSpace (X → Y) := by
  obtain ⟨e⟩ : Nonempty (X ↪ ℕ → Bool) := (Cardinal.le_def _ _).mp (by
    rw [← power_def, mk_bool, mk_nat, two_power_aleph0]; exact h)
  exact OpenProblems.Solutions.CompactAbelian.separableSpace_pi_of_injective e e.injective

instance separable_A : SeparableSpace A := by
  have : SeparableSpace Block := separable mk_real.le
  have : SeparableSpace (OmegaOne → Block) := separable small_omega
  exact inferInstanceAs (SeparableSpace (Block × (OmegaOne → Block)))

/-- All coordinates of the iteration can be indexed by reals. -/
theorem exists_sep : ∃ sep : ℝ → C(A, I), Function.Injective (fun x ↦ fun i ↦ sep i x) := by
  have h : #(ℝ ⊕ (OmegaOne × ℝ)) ≤ #ℝ := by
    simp only [mk_sum, mk_prod, lift_id, mk_real]
    exact (add_le_add le_rfl ((mul_le_mul' small_omega le_rfl).trans_eq
      continuum_mul_self)).trans_eq continuum_add_self
  obtain ⟨e⟩ := (Cardinal.le_def _ _).mp h
  let f : (ℝ ⊕ (OmegaOne × ℝ)) → C(A, I)
    | .inl i => ⟨fun x ↦ x.1 i, by fun_prop⟩
    | .inr (a,i) => ⟨fun x ↦ x.2 a i, by fun_prop⟩
  refine ⟨fun i ↦ f (Function.invFun e i), ?_⟩
  intro x y he
  have eq (i) : f i x = f i y := by
    simpa only [Function.leftInverse_invFun e.injective i] using congrFun he (e i)
  exact Prod.ext (funext fun i ↦ eq (.inl i)) (funext fun a ↦ funext fun i ↦ eq (.inr (a,i)))

theorem mk_block : #Block = 2 ^ 𝔠 := by
  rw [← power_def, mk_unitInterval, mk_real]
  calc
    𝔠 ^ 𝔠 = (2 ^ ℵ₀) ^ 𝔠 := by rw [two_power_aleph0]
    _ = 2 ^ 𝔠 := by rw [← power_mul, aleph0_mul_continuum]

theorem le_mk_block : 2 ^ 𝔠 ≤ #Block := mk_block.ge

theorem mk_A_le : #A ≤ 2 ^ 𝔠 := by
  obtain ⟨_, hi⟩ := exists_sep
  exact (mk_le_of_injective hi).trans_eq mk_block

end TopologyByExample.Gated.Iteration
