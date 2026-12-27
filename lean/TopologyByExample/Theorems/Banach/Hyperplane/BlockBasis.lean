/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Hyperplane.BlockDomain
public import Mathlib.Analysis.SpecificLimits.Basic

/-!
# A basis for the refined product

In addition to a finite initial part of the code and an open set
of parameters, only finitely many upper bounds at missing labels
are needed. Conditions at labels already in the code can be
absorbed into the ordinary product neighborhood.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric TopologicalSpace

namespace TopologyByExample.Banach.Hyperplane.Domain

variable {I K : Type*} {A : Assignment I} [TopologicalSpace K] {w : Bounds K}

/-- Upper bounds with a common threshold indexed by k. -/
def restrictLabels (k : ℕ) (F : Finset I) : Set (Domain A w) :=
  {x | ∀ i ∈ F, w.read x.code x.param i < 1 / ((k : ℝ) + 1)}

theorem isOpen_restrictLabels (k : ℕ) (F : Finset I) :
    IsOpen (restrictLabels (A := A) (w := w) k F) := by
  simp only [restrictLabels, ofPred_forall]
  exact isOpen_biInter_finset fun i _ ↦ isOpen_lt (continuous_read i) continuous_const

/-- Absorb all restrictions at present labels into a product
neighborhood in the original topology. -/
theorem exists_restriction {x : Domain A w} {O : Set (Domain A w)}
    (ho : IsOpen O) (hx : x ∈ O) :
    ∃ (k : ℕ) (F : Finset I), x ∈ restrictLabels k F ∧
      ∃ W ∈ 𝓝 (x.code, x.param), ∀ y ∈ restrictLabels (A := A) (w := w) k F,
        (y.code, y.param) ∈ W → y ∈ O := by
  classical
  obtain ⟨U, hu, rfl⟩ := isOpen_induced_iff.mp ho
  obtain ⟨W, V, hw, hV, hxw, hxv, hs⟩ := isOpen_prod_iff.mp hu _ _ hx
  obtain ⟨F, v, hv, hcov⟩ := isOpen_pi_iff.mp hV _ hxv
  let G := F.filter (fun i ↦ i ∈ range (labels x.code))
  let H := F.filter (fun i ↦ i ∉ range (labels x.code))
  have hc : ∀ᶠ p : Codes A × K in 𝓝 (x.code, x.param), ∀ i ∈ G, w.read p.1 p.2 i ∈ v i := by
    refine G.finite_toSet.eventually_all.mpr fun i hi ↦ ?_
    obtain ⟨hi, he⟩ := Finset.mem_filter.mp hi
    exact (Bounds.continuousAt_read he x.param)
      ((hv i hi).1.mem_nhds (hv i hi).2)
  have he : ∀ᶠ k : ℕ in atTop, ∀ i ∈ H, ball (0 : ℝ) (1 / ((k : ℝ) + 1)) ⊆ v i := by
    refine H.finite_toSet.eventually_all.mpr fun i hi ↦ ?_
    obtain ⟨hi, hm⟩ := Finset.mem_filter.mp hi
    have hz : 0 ∈ v i := by
      rw [← w.read_of_missing x.code x.param hm]
      exact (hv i hi).2
    obtain ⟨ε, hp, h⟩ := Metric.isOpen_iff.mp (hv i hi).1 0 hz
    filter_upwards [(tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).eventually_lt_const hp]
      with k hk
    exact (ball_subset_ball hk.le).trans h
  obtain ⟨k, hk⟩ := he.exists
  refine ⟨k, H, ?_, _, inter_mem (hw.mem_nhds hxw) hc, ?_⟩
  · intro i hi
    rw [w.read_of_missing _ _ (Finset.mem_filter.mp hi).2]
    positivity
  · intro y hy h
    refine hs ⟨h.1, hcov fun i hi ↦ ?_⟩
    by_cases hm : i ∈ range (labels x.code)
    · exact h.2 i (Finset.mem_filter.mpr ⟨hi, hm⟩)
    have hiH : i ∈ H := Finset.mem_filter.mpr ⟨hi, hm⟩
    refine hk i hiH (mem_ball.mpr ?_)
    change dist (w.read y.code y.param i) 0 < _
    rw [Real.dist_eq, sub_zero, abs_of_nonneg (w.read_nonneg _ _ _)]
    exact hy i hiH

/-- Basic neighborhoods use a cylinder, a parameter set and
an upper bound on finitely many labels. -/
def basic {n : ℕ} (s : Fin n → Entry I) (V : Set K) (k : ℕ) (F : Finset I) :
    Set (Domain A w) :=
  {x | initial n x.code = s} ∩ param ⁻¹' V ∩ restrictLabels k F

theorem isOpen_basic {n : ℕ} (s : Fin n → Entry I) {V : Set K}
    (hv : IsOpen V) (k : ℕ) (F : Finset I) :
    IsOpen (basic (A := A) (w := w) s V k F) :=
  (((isOpen_initial s).preimage continuous_base.fst).inter
    (hv.preimage continuous_param)).inter (isOpen_restrictLabels _ _)

theorem exists_basic {x : Domain A w} {O : Set (Domain A w)} (ho : IsOpen O) (hx : x ∈ O)
    {V : ℕ → Set K} (hv : IsTopologicalBasis (range V)) :
    ∃ n i k F, x ∈ basic (initial n x.code) (V i) k F ∧
      basic (initial n x.code) (V i) k F ⊆ O := by
  obtain ⟨k, F, hxF, W, hw, hs⟩ := exists_restriction ho hx
  obtain ⟨P, Q, hp, hP, hq, hQ, hsub⟩ := mem_nhds_prod_iff'.mp hw
  obtain ⟨n, hn⟩ := exists_initial_mem (hp.mem_nhds hP)
  obtain ⟨_, ⟨i, rfl⟩, hxi, hi⟩ := hv.exists_subset_of_mem_open hQ hq
  exact ⟨n, i, k, F, ⟨⟨rfl, hxi⟩, hxF⟩, fun y hy ↦
    hs y hy.2 (hsub ⟨hn _ hy.1.1, hi hy.1.2⟩)⟩

end TopologyByExample.Banach.Hyperplane.Domain
