/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.MeasureTheory.Measure.Regular
public import Mathlib.MeasureTheory.OuterMeasure.BorelCantelli

/-!
# Uniform measure bounds on compact families of fibers

An open, increasing sequence in a product of compact metrizable spaces can cover almost
every point of each vertical fiber. Compactness of the base makes the approximation uniform.
Using a summable error in successive rows then gives a conull set of eventual coverage in
every vertical fiber.

This file was written by Codex (OpenAI’s GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Filter MeasureTheory Topology
open scoped ENNReal
namespace TopologyByExample.OpenProblems.Solutions.TbeOp1772

variable {B F : Type*} [TopologicalSpace B] [CompactSpace B] [TopologicalSpace F]
  [T2Space F] [MeasurableSpace F] [OpensMeasurableSpace F]
  (μ : Measure F) [IsFiniteMeasure μ] [Measure.InnerRegularCompactLTTop μ]

/-- A countable increasing family of open sets which covers almost every point of
every vertical fiber contains one term covering all but a uniformly small measure in each fiber. -/
theorem uniform_stage (U : ℕ → Set (B × F)) (ho : ∀ n, IsOpen (U n)) (hm : Monotone U)
    (h : ∀ x, ∀ᵐ y ∂μ, ∃ n, (x, y) ∈ U n) {ε : ℝ≥0∞} (he : ε ≠ 0) :
    ∃ m, ∀ x, μ {y | (x, y) ∉ U m} < ε := by
  let good (m : ℕ) : Set B := {x | ∃ K : Set F, IsCompact K ∧ μ Kᶜ < ε ∧
    ∀ y ∈ K, (x, y) ∈ U m}
  have hopen (m : ℕ) : IsOpen (good m) := by
    apply isOpen_iff_mem_nhds.mpr
    rintro x ⟨K, hK, hμ, hsub⟩
    obtain ⟨V, W, hVo, _, hx, hW, hVW⟩ :=
      generalized_tube_lemma (isCompact_singleton (x := x)) hK (ho m)
        (by rintro ⟨a, b⟩ ⟨ha, hb⟩; obtain rfl : a = x := ha; exact hsub b hb)
    exact Filter.mem_of_superset (hVo.mem_nhds (hx (mem_singleton x)))
      (fun a ha ↦ ⟨K, hK, hμ, fun b hb ↦ hVW ⟨ha, hW hb⟩⟩)
  have hmono : Monotone good := fun i j hij x ⟨K, hK, hμ, hsub⟩ ↦
    ⟨K, hK, hμ, fun y hy ↦ hm hij (hsub y hy)⟩
  have allgood : (univ : Set B) ⊆ ⋃ m, good m := by
    intro x _
    let S (m : ℕ) : Set F := (fun y ↦ (x, y)) ⁻¹' U m
    have hS (m : ℕ) : IsOpen (S m) := (ho m).preimage (continuous_const.prodMk continuous_id)
    have hc : ⋃ m, S m =ᵐ[μ] univ := by
      filter_upwards [h x] with y hy
      exact ⟨fun _ ↦ trivial, fun _ ↦ mem_iUnion.mpr hy⟩
    obtain ⟨K, hKsub, hK, hμ⟩ := (isOpen_iUnion hS).measurableSet.exists_isCompact_sdiff_lt
      (measure_ne_top μ _) he
    have hdiff : (⋃ m, S m) \ K =ᵐ[μ] Kᶜ := by
      filter_upwards [hc] with y hy
      change (y ∈ (⋃ m, S m) ∧ y ∉ K) ↔ (y ∉ K)
      have : y ∈ ⋃ m, S m := hy.mpr trivial
      simp [this]
    obtain ⟨m, hmK⟩ := hK.elim_directed_cover S hS hKsub
      (Monotone.directed_le (fun _ _ hij ↦ preimage_mono (hm hij)))
    exact mem_iUnion.mpr ⟨m, K, hK, (measure_congr hdiff) ▸ hμ, fun _ hy ↦ hmK hy⟩
  obtain ⟨m, hcov⟩ := isCompact_univ.elim_directed_cover good hopen allgood hmono.directed_le
  refine ⟨m, fun x ↦ ?_⟩
  obtain ⟨K, _, hμ, hK⟩ := hcov (mem_univ x)
  have hsub : {y | (x, y) ∉ U m} ⊆ Kᶜ := fun y hy hyK ↦ hy (hK y hyK)
  exact (measure_mono hsub).trans_lt hμ

/-- One finite bound per row suffices eventually on a conull subset of each fiber. -/
theorem uniform_diagonal (U : ℕ → ℕ → Set (B × F))
    (ho : ∀ n m, IsOpen (U n m)) (hm : ∀ n, Monotone (U n))
    (h : ∀ n x, ∀ᵐ y ∂μ, ∃ m, (x, y) ∈ U n m) :
    ∃ g : ℕ → ℕ, ∀ x, ∀ᵐ y ∂μ, ∀ᶠ n in atTop, (x, y) ∈ U n (g n) := by
  obtain ⟨δ, hpos, hsum⟩ :=
    ENNReal.exists_pos_sum_of_countable' (show (∞ : ℝ≥0∞) ≠ 0 by simp) ℕ
  choose g hg using fun n ↦ uniform_stage μ (U n) (ho n) (hm n) (h n) (hpos n).ne'
  refine ⟨g, fun x ↦ ?_⟩
  have hfin := (tsum_le_tsum (fun n ↦ (hg n x).le)).trans_lt hsum
  simpa using ae_eventually_notMem (μ := μ) (s := fun n ↦ {y | (x, y) ∉ U n (g n)}) hfin.ne

end TopologyByExample.OpenProblems.Solutions.TbeOp1772
