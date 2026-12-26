/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples03
import TopologyByExample.OpenProblems.Resolved.Staircase
import all TopologyByExample.Theorems.PolishSpacesCore
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.SparseTwin042
import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Spaces.CofiniteRowsOmegaOne

/-!
# A zero-dimensional staircase over the Hilbert cube

There are uncountably many disjoint dense sets of real numbers, namely cosets of the rational
numbers. They give a function `r` from the unit interval to the countable ordinals such that each
set `{t | r t ≤ a}` is zero-dimensional. Let `ρ z` be the supremum of the values `r (z n)` for a
point `z` of the Hilbert cube. The staircase of `ρ` is zero-dimensional and strongly collectionwise
normal, but not weakly infinite-dimensional, because the Hilbert cube is not. The construction is
modelled on Dowker's normal space of small inductive dimension zero and positive covering dimension.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.DowkerCube

/-- The rational numbers as a subgroup of the real numbers. -/
private noncomputable def Q : AddSubgroup ℝ := (Rat.castHom ℝ).toAddMonoidHom.range

private theorem countable_Q : Countable Q :=
  (countable_range (Rat.cast : ℚ → ℝ)).to_subtype

private theorem uncountable_quotient : Uncountable (ℝ ⧸ Q) := by
  by_contra h
  rw [not_uncountable_iff] at h
  have := countable_Q
  have : Countable ((ℝ ⧸ Q) × Q) := inferInstance
  exact not_countable (α := ℝ)
    (AddSubgroup.addGroupEquivQuotientProdAddSubgroup.countable_iff.2 this)

private theorem exists_embedding : ∃ f : OmegaOne → ℝ ⧸ Q, Function.Injective f := by
  have h1 : ℵ₁ ≤ #(ℝ ⧸ Q) := by
    rw [← succ_aleph0, Order.succ_le_iff]
    exact aleph0_lt_mk_iff.2 uncountable_quotient
  have h2 : #OmegaOne ≤ #(ℝ ⧸ Q) :=
    CofiniteRowsOmegaOne.mk_omegaOne.le.trans h1
  obtain ⟨f⟩ := h2
  exact ⟨f, f.injective⟩

private theorem dense_coset (q : ℝ ⧸ Q) : Dense {t : ℝ | (t : ℝ ⧸ Q) = q} := by
  obtain ⟨s, rfl⟩ := QuotientAddGroup.mk_surjective q
  have h : DenseRange fun x : ℚ ↦ s + (x : ℝ) :=
    (Homeomorph.addLeft s).surjective.denseRange.comp Rat.denseRange_cast
      (Homeomorph.addLeft s).continuous
  refine h.mono ?_
  rintro _ ⟨x, rfl⟩
  refine (QuotientAddGroup.eq.2 ?_).symm
  rw [neg_add_cancel_left]
  exact ⟨x, rfl⟩

/-- A function from the reals to the countable ordinals whose upper level sets are dense. -/
private theorem exists_rank : ∃ r : ℝ → OmegaOne, ∀ a, Dense {t | a < r t} := by
  classical
  obtain ⟨f, hf⟩ := exists_embedding
  refine ⟨fun t ↦ if h : ∃ b, f b = (t : ℝ ⧸ Q) then Order.succ h.choose else ⊥, fun a ↦ ?_⟩
  refine (dense_coset (f a)).mono fun t ht ↦ ?_
  have h : ∃ b, f b = (t : ℝ ⧸ Q) := ⟨a, Eq.symm ht⟩
  have h1 : h.choose = a := hf (h.choose_spec.trans ht)
  change a < dite _ _ _
  rw [dite_eq_left h, h1]
  exact Order.lt_succ a

/-- **TBE-OP-11452**: some countable-dimensional strongly collectionwise normal space is not weakly
infinite-dimensional. -/
theorem op11452 : FrontierMined.RankedTriple0786 := by
  obtain ⟨r, hr⟩ := exists_rank
  have hz (a : OmegaOne) : ZeroDimensionalSpace {t : ℝ // r t ≤ a} := by
    refine PolishSpaces.zeroDimensional_of_embedding_real_dense_compl IsEmbedding.subtypeVal ?_
    exact (hr a).mono fun t ht ⟨x, hx⟩ ↦ not_lt.2 x.property (hx ▸ ht)
  let : MetricSpace (ℕ → unitInterval) := metrizableSpaceMetric _
  let ρ : (ℕ → unitInterval) → OmegaOne := fun z ↦ ⨆ n, r (z n)
  have hρ (z : ℕ → unitInterval) (a : OmegaOne) (h : ρ z ≤ a) (n : ℕ) : r (z n) ≤ a :=
    (le_ciSup (OmegaOne.bddAbove_of_countable (countable_range _)) n).trans h
  have hz' (a : OmegaOne) : ZeroDimensionalSpace {z // ρ z ≤ a} := by
    have := hz a
    have h1 : ZeroDimensionalSpace (ℕ → {t : ℝ // r t ≤ a}) :=
      Solutions.ClopenTranslationSwap.zeroDimensionalSpace_pi
    let g : {z // ρ z ≤ a} → ℕ → {t : ℝ // r t ≤ a} :=
      fun z n ↦ ⟨z.val n, hρ z.val a z.property n⟩
    have hg : Continuous g := continuous_pi fun n ↦ Continuous.subtype_mk
      (continuous_subtypeVal.comp ((continuous_apply n).comp continuous_subtypeVal)) _
    have h2 : IsInducing fun x : ℕ → unitInterval ↦ fun n ↦ (x n : ℝ) :=
      IsInducing.piMap fun _ ↦ .subtypeVal
    have h3 : IsInducing fun z : {z // ρ z ≤ a} ↦ fun n ↦ (z.val n : ℝ) :=
      h2.comp ⟨rfl⟩
    have h4 : Continuous fun x : ℕ → {t : ℝ // r t ≤ a} ↦ fun n ↦ (x n).val :=
      continuous_pi fun n ↦ continuous_subtypeVal.comp (continuous_apply n)
    exact zeroDimensionalSpace_of_isInducing (IsInducing.of_comp hg h4 h3)
  have h0 : ZeroDimensionalSpace (Staircase.Stairs ρ) := Staircase.zeroDimensionalSpace hz'
  refine ⟨Staircase.Stairs ρ, inferInstance, ⟨fun _ ↦ univ, iUnion_const _, fun _ ↦ ?_⟩,
    Staircase.stronglyCollectionwiseNormalSpace, fun h ↦ ?_⟩
  · exact zeroDimensionalSpace_of_isInducing (f := Subtype.val) .subtypeVal
  · exact PolishSpaces.not_weaklyInfiniteDimensionalSpace_hilbertCube
      (Staircase.weaklyInfiniteDimensionalSpace (ρ := ρ))

end TopologyByExample.OpenProblems.Resolved.DowkerCube
