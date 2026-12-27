/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UltranormalClosedSum
public import TopologyByExample.Theorems.WeaklySigmaDiscrete
import Mathlib.Tactic.TypeStar

/-!
# Normal weakly σ-discrete spaces are ultranormal

Every finite initial segment is ultranormal. The closed sum theorem
then supplies the conclusion.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeaklySigmaDiscreteSpace
universe u

variable {X : Type u} [TopologicalSpace X] [NormalSpace X]

private theorem finite_stage (n : ℕ) (D : ℕ → Set X) (hd : ∀ i, IsDiscrete (D i))
    (hc : ∀ i, IsClosed (⋃ j < i, D j)) (he : (⋃ i < n, D i) = univ) :
    UltranormalSpace X := by
  induction n generalizing X with
  | zero =>
    have h : IsEmpty X := ⟨fun x ↦ by
      have hx := he.symm.subset (mem_univ x)
      simp at hx⟩
    exact ultranormal_of_ultrametrizable (h := ultrametrizable_of_discrete)
  | succ n ih =>
    let F := ⋃ i < n, D i
    have hf : IsClosed F := hc n
    have : NormalSpace F := hf.isClosedEmbedding_subtypeVal.normalSpace
    refine UltranormalSpace.of_closed_discrete_compl hf
      (ih (fun i ↦ Subtype.val ⁻¹' D i) (fun i ↦ (hd i).preimage
        continuous_subtypeVal.continuousOn Subtype.val_injective) ?_ ?_) ?_
    · intro i
      simpa only [preimage_iUnion] using (hc i).preimage
        (continuous_subtypeVal (p := (· ∈ F)))
    · rw [← preimage_iUnion₂]
      exact eq_univ_of_forall fun x ↦ x.property
    · rw [biUnion_lt_succ] at he
      exact (hd n).mono fun x hx ↦ (he.symm.subset (mem_univ x)).resolve_left hx

/-- A normal weakly σ-discrete space is ultranormal. -/
theorem ultranormal [WeaklySigmaDiscreteSpace X] : UltranormalSpace X := by
  obtain ⟨D, hd, hc, he⟩ := out (X := X)
  let F (n : ℕ) := ⋃ i < n, D i
  refine UltranormalSpace.of_closed_iUnion F hc (fun n ↦ ?_) ?_
  · have : NormalSpace (F n) := (hc n).isClosedEmbedding_subtypeVal.normalSpace
    refine finite_stage n (fun i ↦ Subtype.val ⁻¹' D i) (fun i ↦ (hd i).preimage
      continuous_subtypeVal.continuousOn Subtype.val_injective) ?_ ?_
    · intro i
      simpa only [preimage_iUnion] using (hc i).preimage
        (continuous_subtypeVal (p := (· ∈ F n)))
    · rw [← preimage_iUnion₂]
      exact eq_univ_of_forall fun x ↦ x.property
  refine eq_univ_of_forall fun x ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (he.symm.subset (mem_univ x))
  exact mem_iUnion.mpr ⟨i + 1, mem_iUnion₂.mpr ⟨i, Nat.lt_succ_self i, hi⟩⟩

end TopologyByExample.WeaklySigmaDiscreteSpace
