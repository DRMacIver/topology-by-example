/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompleteProperties
public import TopologyByExample.Theorems.CozeroComplements
import TopologyByExample.Theorems.SparseTwin013

/-!
# A closed embedding for Lindelöf Čech-complete spaces

A Lindelöf set inside an open set has a cozero neighbourhood there.
Apply this to a countable family of open sets defining a Čech-complete
subspace in a compactification. The reciprocals of the corresponding
functions turn the embedding into a closed embedding.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology unitInterval

namespace TopologyByExample

universe u

variable {K Z : Type*} [TopologicalSpace K] [TopologicalSpace Z]

/-- A Lindelöf subset of a completely regular space has a cozero
neighbourhood inside every prescribed open neighbourhood. -/
theorem exists_cozero_of_lindelof [CompletelyRegularSpace K] {S U : Set K}
    (hs : IsLindelof S) (hu : IsOpen U) (h : S ⊆ U) :
    ∃ V : Set K, IsCozero V ∧ S ⊆ V ∧ V ⊆ U := by
  have aux (x : S) : ∃ V : Set K, IsCozero V ∧ x.val ∈ V ∧ V ⊆ U := by
    obtain ⟨f, hf, h₀, h₁⟩ := CompletelyRegularSpace.completely_regular x.val _ hu.isClosed_compl
      (not_not.mpr (h x.property))
    let g (y : K) := (f y : ℝ) - 1
    refine ⟨(g ⁻¹' {0})ᶜ, ⟨g, (continuous_subtypeVal.comp hf).sub continuous_const,
      (compl_compl _).symm⟩, ?_, fun y hy ↦ ?_⟩
    · simp [g, h₀]
    by_contra hn
    exact hy (show g y = 0 by simp [g, h₁ hn])
  choose V hv hx hsub using aux
  obtain ⟨c, hc, hc'⟩ := hs.elim_countable_subcover V (fun x ↦ (hv x).isOpen)
    (fun x h ↦ mem_iUnion.mpr ⟨⟨x, h⟩, hx _⟩)
  refine ⟨⋃₀ (V '' c), isCozero_sUnion (hc.image _) ?_, ?_, ?_⟩
  · rintro _ ⟨y, _, rfl⟩
    exact hv y
  · rwa [sUnion_image]
  · exact sUnion_subset fun _ ⟨y, _, he⟩ ↦ he ▸ hsub y

namespace CechCompleteSpace

/-- A subspace cut out by countably many cozero conditions can be
made closed by adjoining countably many real coordinates. -/
theorem closedEmbedding_of_cozero_inter {e : Z → K} (he : IsEmbedding e)
    {U : ℕ → Set K} (hu : ∀ n, IsCozero (U n)) (heq : range e = ⋂ n, U n) :
    ∃ f : Z → (ℕ → ℝ) × K, IsClosedEmbedding f := by
  have aux (n : ℕ) : ∃ h : C(K, ℝ), (∀ z, h (e z) ≠ 0) ∧ ∀ k, h k ≠ 0 → k ∈ U n := by
    obtain ⟨h, hc, hh⟩ := hu n
    have hx (k : K) : h k ≠ 0 ↔ k ∈ U n := by
      change k ∉ h ⁻¹' {0} ↔ _
      rw [hh, notMem_compl_iff]
    exact ⟨⟨h, hc⟩, fun z ↦ (hx _).mpr (mem_iInter.mp (heq.subset (mem_range_self z)) n),
      fun k ↦ (hx k).mp⟩
  choose h hn hs using aux
  let f (z : Z) := (fun n ↦ (h n (e z))⁻¹, e z)
  have hc : Continuous f := (continuous_pi fun n ↦
    ((h n).continuous.comp he.continuous).inv₀ (hn n)).prodMk he.continuous
  refine ⟨f, IsEmbedding.of_comp hc continuous_snd he, ?_⟩
  let T (n : ℕ) := {p : (ℕ → ℝ) × K | p.1 n * h n p.2 = 1}
  have ht (n) : IsClosed (T n) :=
    isClosed_eq (((continuous_apply n).comp continuous_fst).mul
      ((h n).continuous.comp continuous_snd)) continuous_const
  suffices range f = ⋂ n, T n by rw [this]; exact isClosed_iInter ht
  ext p
  constructor
  · rintro ⟨z, rfl⟩
    exact mem_iInter.mpr fun n ↦ inv_mul_cancel₀ (hn n z)
  · intro hp
    have eq (n) : p.1 n * h n p.2 = 1 := mem_iInter.mp hp n
    obtain ⟨z, hz⟩ : p.2 ∈ range e := heq.symm ▸ mem_iInter.mpr fun n ↦
      hs n _ (right_ne_zero_of_mul_eq_one (eq n))
    exact ⟨z, Prod.ext (funext fun n ↦ by
      change (h n (e z))⁻¹ = p.1 n
      rw [hz]
      exact (eq_inv_of_mul_eq_one_left (eq n)).symm) hz⟩

/-- A Lindelöf Gδ subspace of a completely regular space can be made
closed by adjoining countably many real coordinates. -/
theorem closedEmbedding_of_isGδ [CompletelyRegularSpace K] [LindelofSpace Z]
    {e : Z → K} (he : IsEmbedding e) (hg : IsGδ (range e)) :
    ∃ f : Z → (ℕ → ℝ) × K, IsClosedEmbedding f := by
  obtain ⟨U, hu, heq⟩ := hg.eq_iInter_nat
  choose V hv h₁ h₂ using fun n ↦ exists_cozero_of_lindelof
    (isLindelof_range he.continuous) (hu n) (heq.subset.trans (iInter_subset U n))
  exact closedEmbedding_of_cozero_inter he hv
    (subset_antisymm (subset_iInter h₁) ((iInter_mono h₂).trans heq.symm.subset))

open StoneCechConstruction in
/-- A Lindelöf Čech-complete space is closed in the product of
a countable real power and a compact cube. -/
theorem exists_closedEmbedding (Z : Type u) [TopologicalSpace Z]
    [CechCompleteSpace Z] [LindelofSpace Z] :
    ∃ f : Z → (ℕ → ℝ) × (C(Z, I) → I), IsClosedEmbedding f := by
  have := t35 (X := Z)
  have he := isDenseEmbedding_unit Z
  obtain ⟨g, hg⟩ := closedEmbedding_of_isGδ he.isEmbedding (isGδ_range he)
  have hi : IsClosedEmbedding (Subtype.val : EvaluationClosure Z → Cube Z) :=
    isClosed_closure.isClosedEmbedding_subtypeVal
  exact ⟨_, (IsClosedEmbedding.id.prodMap hi).comp hg⟩

end CechCompleteSpace

end TopologyByExample
