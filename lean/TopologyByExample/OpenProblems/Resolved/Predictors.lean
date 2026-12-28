/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
public import TopologyByExample.Axioms.Independence.TopologicalAlternatives
import TopologyByExample.Axioms.CichonDiagram

/-!
# Infinitely often predicting and the uniformity of the meagre ideal

A predictor guesses the next value of a function from its earlier values. For a fixed function,
the predictors that guess it correctly infinitely often form a comeagre set. So a nonmeagre set of
predictors predicts every function, and there is such a set of size `ℵ₁` when `non(ℳ) = ℵ₁`. On the
other hand, fewer than `𝔡` functions are guessed infinitely often by one predictor with finite sets
of values. Under `non(ℳ) = ℵ₁ < cov(ℳ)`, which holds after adding `ℵ₂` Cohen reals to a model
of the continuum hypothesis, the prediction number is less than `𝔡`, and the finite-set evasion
number is different from `non(ℳ)`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Filter
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.Predictors

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
open TopologyByExample.CardinalCharacteristics (meagreUniformityNumber meagreCoveringNumber)

/-- The predictors, coded by functions on the natural numbers through `e`, that guess `f`
infinitely often form a comeagre set. -/
theorem residual_predicts (e : List ℕ ≃ ℕ) (f : ℕ → ℕ) :
    {g : ℕ → ℕ | ∀ N, ∃ n ≥ N, g (e ((List.range n).map f)) = f n} ∈ residual (ℕ → ℕ) := by
  have h : {g : ℕ → ℕ | ∀ N, ∃ n ≥ N, g (e ((List.range n).map f)) = f n} =
      ⋂ N, {g : ℕ → ℕ | ∃ n ≥ N, g (e ((List.range n).map f)) = f n} := by
    ext g
    simp only [mem_ofPred_eq, mem_iInter]
  rw [h, countable_iInter_mem]
  intro N
  have ho : IsOpen {g : ℕ → ℕ | ∃ n ≥ N, g (e ((List.range n).map f)) = f n} := by
    have : {g : ℕ → ℕ | ∃ n ≥ N, g (e ((List.range n).map f)) = f n} =
        ⋃ n, ⋃ (_ : n ≥ N), {g : ℕ → ℕ | g (e ((List.range n).map f)) = f n} := by
      ext g
      simp only [mem_ofPred_eq, mem_iUnion, exists_prop]
    rw [this]
    refine isOpen_iUnion fun n ↦ isOpen_iUnion fun _ ↦ ?_
    have h1 : IsOpen ({f n} : Set ℕ) := isOpen_discrete _
    exact h1.preimage (continuous_apply (A := fun _ : ℕ ↦ ℕ) (e ((List.range n).map f)))
  refine residual_of_dense_open ho fun g ↦ ?_
  rw [mem_closure_iff]
  intro U hU hgU
  obtain ⟨I, u, hu, hIU⟩ := isOpen_pi_iff.mp hU g hgU
  have hinj : Function.Injective fun n ↦ e ((List.range n).map f) := fun n m hnm ↦ by
    have := congrArg List.length (e.injective hnm)
    simpa only [List.length_map, List.length_range] using this
  obtain ⟨n, hnN, hnI⟩ : ∃ n ≥ N, e ((List.range n).map f) ∉ I := by
    by_contra! hc
    refine (Set.Ici_infinite N).not_finite ?_
    exact Set.Finite.of_finite_image (I.finite_toSet.subset (image_subset_iff.mpr hc))
      hinj.injOn
  refine ⟨Function.update g (e ((List.range n).map f)) (f n), hIU fun i hi ↦ ?_, n, hnN,
    Function.update_self ..⟩
  rw [Function.update_of_ne]
  · exact (hu i hi).2
  · rintro rfl
    exact hnI hi

/-- The number of predictors needed to guess every function infinitely often is at most
`non(ℳ)`. -/
theorem exists_predictors : ∃ P : Set (List ℕ → ℕ), #P ≤ meagreUniformityNumber ∧
    ∀ f : ℕ → ℕ, ∃ π ∈ P, ∀ N : ℕ, ∃ n ≥ N, π ((List.range n).map f) = f n := by
  obtain ⟨S, hS, hSc⟩ : meagreUniformityNumber ∈
      {κ | ∃ S : Set (ℕ → ℕ), ¬ IsMeagre S ∧ #S = κ} :=
    csInf_mem ⟨_, univ, not_isMeagre_of_isOpen isOpen_univ univ_nonempty, rfl⟩
  obtain ⟨e⟩ : Nonempty (List ℕ ≃ ℕ) := inferInstance
  refine ⟨(fun g s ↦ g (e s)) '' S, Cardinal.mk_image_le.trans hSc.le, fun f ↦ ?_⟩
  by_contra! hc
  refine hS (mem_of_superset (residual_predicts e f) ?_)
  intro g hg hgS
  obtain ⟨N, hN⟩ := hc _ (mem_image_of_mem _ hgS)
  obtain ⟨n, hn, h⟩ := hg N
  exact hN n hn h

/-- One predictor with finite sets of values guesses each of fewer than `𝔡` functions infinitely
often. -/
theorem exists_finite_predictor {ℱ : Set (ℕ → ℕ)} (h : #ℱ < dominatingNumber) :
    ∃ π : List ℕ → Finset ℕ, ∀ f ∈ ℱ, ∀ N : ℕ, ∃ n ≥ N, f n ∈ π ((List.range n).map f) := by
  have hd : ¬ ∀ g : ℕ → ℕ, ∃ f ∈ ℱ, EventuallyLeNat g f := fun hc ↦
    (csInf_le' ⟨ℱ, rfl, hc⟩ : dominatingNumber ≤ #ℱ).not_gt h
  push Not at hd
  obtain ⟨g, hg⟩ := hd
  refine ⟨fun s ↦ Finset.range (g s.length), fun f hf N ↦ ?_⟩
  by_contra! hc
  refine hg f hf ⟨N, fun n hn ↦ ?_⟩
  have := hc n hn
  rw [Finset.mem_range, List.length_map, List.length_range, not_lt] at this
  exact this

/-- The two definitions of the dominating number agree. -/
theorem dominatingNumber_eq :
    dominatingNumber = CardinalCharacteristics.dominatingNumber := by
  unfold dominatingNumber CardinalCharacteristics.dominatingNumber
  congr 1
  ext κ
  simp only [mem_ofPred_eq, CardinalCharacteristics.IsDominating, EventuallyLeNat,
    Filter.EventuallyLE, eventually_atTop]
  exact exists_congr fun _ ↦ and_comm

/-- The Cohen hypothesis makes `𝔡` larger than `ℵ₁` and `non(ℳ)` equal to `ℵ₁`. -/
theorem cardinals (h : Forcing.CategoryHypotheses true false) :
    meagreUniformityNumber = ℵ₁ ∧ ℵ₁ < dominatingNumber := by
  obtain ⟨-, -, -, -, -, hc, hu⟩ := h
  have hc' : meagreCoveringNumber ≠ ℵ₁ := by simpa using hc
  refine ⟨by simpa using hu, ?_⟩
  rw [dominatingNumber_eq]
  exact (lt_of_le_of_ne CardinalCharacteristics.aleph_one_le_meagreCoveringNumber
    hc'.symm).trans_le CardinalCharacteristics.meagreCoveringNumber_le_dominatingNumber

/-- It is consistent that `non(ℳ) = ℵ₁` while `cov(ℳ)` is not `ℵ₁`. -/
noncomputable def categoryConsistent :
    Forcing.ConsistentWithZFC (Forcing.CategoryHypotheses true false) :=
  Forcing.categoryHypothesesConsistent true false

/-- After adding `ℵ₂` Cohen reals, the prediction number is less than `𝔡`. -/
theorem op3374 (h : Forcing.CategoryHypotheses true false) :
    ¬ PredictionNumberEqualsDominatingNumber := by
  obtain ⟨hu, hd⟩ := cardinals h
  obtain ⟨P, hP, hPf⟩ := exists_predictors
  intro he
  have hle : sInf {κ : Cardinal.{0} | ∃ P : Set (List ℕ → ℕ), #P = κ ∧
      ∀ f : ℕ → ℕ, ∃ π ∈ P, ∀ N : ℕ, ∃ n ≥ N, π ((List.range n).map f) = f n} ≤ #P :=
    csInf_le' ⟨P, rfl, hPf⟩
  exact ((hle.trans (hP.trans_eq hu)).trans_lt hd).ne he

/-- After adding `ℵ₂` Cohen reals, the finite-set evasion number is different from `non(ℳ)`. -/
theorem op3649 (h : Forcing.CategoryHypotheses true false) :
    ¬ FiniteEvasionNumberEqualsNonMeagre := by
  obtain ⟨hu, hd⟩ := cardinals h
  intro he
  have hn : nonMeagre = ℵ₁ := CardinalCharacteristics.meagreUniformityNumberOf_real.trans hu
  have he' : sInf {κ : Cardinal.{0} | ∃ ℱ : Set (ℕ → ℕ), #ℱ = κ ∧
      ∀ π : List ℕ → Finset ℕ, ∃ f ∈ ℱ, ∃ N : ℕ, ∀ n ≥ N, f n ∉ π ((List.range n).map f)} = ℵ₁ :=
    Eq.trans he hn
  have hne : {κ : Cardinal.{0} | ∃ ℱ : Set (ℕ → ℕ), #ℱ = κ ∧
      ∀ π : List ℕ → Finset ℕ, ∃ f ∈ ℱ, ∃ N : ℕ,
        ∀ n ≥ N, f n ∉ π ((List.range n).map f)}.Nonempty := by
    refine ne_empty_iff_nonempty.mp fun h0 ↦ ?_
    rw [h0, Cardinal.sInf_empty] at he'
    exact (Cardinal.aleph_pos 1).ne he'
  obtain ⟨ℱ, hℱ, hev⟩ := csInf_mem hne
  rw [he'] at hℱ
  obtain ⟨π, hπ⟩ := exists_finite_predictor (hℱ.trans_lt hd)
  obtain ⟨f, hf, N, hN⟩ := hev π
  obtain ⟨n, hn, hnf⟩ := hπ f hf N
  exact hN n hn hnf

end TopologyByExample.OpenProblems.Resolved.Predictors
