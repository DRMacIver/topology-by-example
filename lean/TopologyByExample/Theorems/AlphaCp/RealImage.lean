/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCp.Reflection
public import TopologyByExample.Theorems.AlphaCp.Dimension
public import TopologyByExample.Theorems.AlphaCp.Images
import TopologyByExample.Theorems.PolishSpacesExamples
import TopologyByExample.Theorems.DimensionPairs
import all TopologyByExample.Theorems.AlphaReflection
import Mathlib.Topology.Baire.CompleteMetrizable
import Mathlib.Tactic.NormNum

/-!
# One real image captures the whole profile

If the domain is strongly zero-dimensional, take a Cantor image
reflecting all Boolean tests and embed that image into the line.
Otherwise one real image containing an interval fails even the
weakest test. The same image thus reflects QN and wQN simultaneously.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Topology

namespace TopologyByExample

open Alpha SelectionPrinciples PointwiseFunctionSpace

variable {X : Type*} [TopologicalSpace X]

namespace PointwiseFunctionSpace

/-- A subspace of Cantor space always passes the dimension test. -/
theorem strong_cantor_subspace (T : Set (ℕ → Bool)) : StronglyZeroDimensionalSpace T := by
  have : UltrametrizableSpace (ℕ → Bool) := ultrametrizable_nat_power
  have : UltrametrizableSpace T := UltrametrizableSpace.of_embedding IsEmbedding.subtypeVal
  have : UltranormalSpace T := ultranormal_of_ultrametrizable
  exact strong_of_ultranormal

/-- For each of the five properties, its Boolean version on X
amounts to its real version on every Cantor image of X. -/
theorem bool_iff_cantor (k : Kind) :
    Space k (PointwiseFunctionSpace X Bool) ↔
      ∀ f : X → ℕ → Bool, Continuous f → Space k (PointwiseFunctionSpace (range f) ℝ) := by
  rw [alpha_iff_images]
  exact forall_congr' fun f ↦ imp_congr_right fun _ ↦
    ((real_iff_bool k).trans (and_iff_right (strong_cantor_subspace _))).symm

private theorem failed_test (h : ¬StronglyZeroDimensionalSpace X) :
    ∃ f : X → ℝ, Continuous f ∧ ¬Space .four (PointwiseFunctionSpace (range f) ℝ) := by
  obtain ⟨f, hf, hs⟩ : ∃ f : X → ℝ, Continuous f ∧ Icc 0 5 ⊆ range f := by
    by_contra! hn
    exact h (StronglyZeroDimensionalSpace.of_interval_omission hn)
  refine ⟨f, hf, fun ha ↦ ?_⟩
  obtain ⟨hx, hb⟩ := (real_iff_bool _).mp ha
  have hw : wQN (range f) := wqn_iff_bool.mpr ⟨hx, two_bool_of_four⟩
  have : CountablePiWeight ℝ := CountablePiWeight.of_second
  have hm := hw.meagre_image (f := (Subtype.val : range f → ℝ)) continuous_subtypeVal
  rw [Subtype.range_val] at hm
  exact not_isMeagre_of_isOpen isOpen_Ioo (nonempty_Ioo.mpr (show (0 : ℝ) < 5 by norm_num))
    (hm.mono (Ioo_subset_Icc_self.trans hs))

/-- A single real-valued continuous function realizes all five answers
on its range, regardless of the size or separation of X. -/
theorem real_reflection (X : Type*) [TopologicalSpace X] :
    ∃ f : X → ℝ, Continuous f ∧
      ∀ k, Space k (PointwiseFunctionSpace (range f) ℝ) ↔ Space k (PointwiseFunctionSpace X ℝ) := by
  by_cases hx : StronglyZeroDimensionalSpace X
  · obtain ⟨T, q, hq, -, he, -⟩ := alpha_reflection (X := X) (Y := Bool) countable_empty
    obtain ⟨j, hj⟩ := PolishSpaces.cantorSet_embeddableInRealLine.out
    let u : T → ℝ := j ∘ Subtype.val
    have hu : IsEmbedding u := hj.comp IsEmbedding.subtypeVal
    have hp : Continuous (u ∘ q) := hu.continuous.comp q.continuous
    refine ⟨u ∘ q, hp, fun k ↦ ⟨fun h ↦ (real_iff_bool k).mpr ⟨hx, (he k).mp ?_⟩,
      fun _ ↦ alpha_image hp.rangeFactorization rangeFactorization_surjective⟩⟩
    have hr : range (u ∘ q) = range u := by rw [range_comp, hq.range_eq, image_univ]
    rw [hr] at h
    have : Space k (PointwiseFunctionSpace T ℝ) :=
      alpha_image hu.toHomeomorph.symm.continuous hu.toHomeomorph.symm.surjective
    exact alpha_bool (Y := ℝ)
  obtain ⟨f, hf, hn⟩ := failed_test hx
  refine ⟨f, hf, fun k ↦ ⟨fun h ↦ ?_,
    fun _ ↦ alpha_image hf.rangeFactorization rangeFactorization_surjective⟩⟩
  exact (hn (h.weaken (by cases k <;> decide))).elim

end PointwiseFunctionSpace

namespace SelectionPrinciples

/-- The same continuous real image detects both versions of QN. -/
theorem rate_reflection (X : Type*) [TopologicalSpace X] :
    ∃ f : X → ℝ, Continuous f ∧ (QN (range f) ↔ QN X) ∧ (wQN (range f) ↔ wQN X) := by
  obtain ⟨f, hf, he⟩ := real_reflection X
  exact ⟨f, hf, one_iff_qn.symm.trans ((he .one).trans one_iff_qn),
    two_iff_wqn.symm.trans ((he .two).trans two_iff_wqn)⟩

end SelectionPrinciples

end TopologyByExample
