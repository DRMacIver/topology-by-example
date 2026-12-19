/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SingularHomologySubdivision
import Mathlib.Tactic.TypeStar

/-!
# Small subdivisions for open covers of a chain

Each simplex in an iterated subdivision factors through an original simplex.
Pulling an open cover back to the standard simplex gives a Lebesgue number
without imposing any metric or covering requirement on the ambient space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Convexity Filter Set

namespace TopologyByExample

universe u

variable {E : Type u} [TopologicalSpace E]

private theorem subdivision_factor {n : ℕ} (z : ConcreteChain ℤ E n) (k : ℕ)
    {s : C(StdSimplex ℝ (Fin (n + 1)), E)} (hs : s ∈ (((sdSingular ℤ E n) ^ k) z).support) :
    ∃ t ∈ z.support, ∃ a : C(StdSimplex ℝ (Fin (n + 1)), StdSimplex ℝ (Fin (n + 1))),
      s = t.comp a ∧ ∀ x y, simplexDist (a x) (a y) ≤ ((n : ℝ) / (n + 1)) ^ k := by
  classical
  have expand : z = ∑ t ∈ z.support, z t • Finsupp.single t (1 : ℤ) := by
    conv_lhs => rw [← Finsupp.sum_single z]
    rw [Finsupp.sum]
    exact Finset.sum_congr rfl fun _ _ ↦ by simp
  rw [expand, map_sum, Finsupp.mem_support_iff, Finsupp.coe_finsetSum, Finset.sum_apply] at hs
  obtain ⟨t, ht, hst⟩ := Finset.exists_ne_zero_of_sum_ne_zero hs
  rw [map_smul] at hst
  have hmem := Finsupp.support_smul (Finsupp.mem_support_iff.mpr hst)
  rw [sdSingular_pow_single] at hmem
  obtain ⟨g, hg, rfl⟩ := Finset.mem_image.mp (Finsupp.mapDomain_support hmem)
  obtain ⟨w, hw, rfl⟩ := Finset.mem_image.mp (Finsupp.mapDomain_support hg)
  have hstd : HasMesh (StdSimplex.single : Fin (n + 1) → StdSimplex ℝ (Fin (n + 1))) 1 := by
    intro i j
    rw [simplexDist_le_iff zero_le_one]
    intro l
    simp only [StdSimplex.single, Finsupp.single_apply]
    split_ifs <;> norm_num
  have hmesh := sdAff_pow_support_mesh ℤ n n k StdSimplex.single w hw 1 zero_le_one hstd
  rw [mul_one] at hmesh
  exact ⟨t, ht, affineSimplex w, rfl, simplexDist_affineSimplex_le (by positivity) hmesh⟩

/-- Each simplex in an iterated subdivision has image contained in the image
of a simplex in the original support. -/
theorem subdivision_range_subset {n : ℕ} (z : ConcreteChain ℤ E n) (k : ℕ) :
    ∀ s ∈ (((sdSingular ℤ E n) ^ k) z).support, ∃ t ∈ z.support, range s ⊆ range t := by
  intro s hs
  obtain ⟨t, ht, a, rfl, -⟩ := subdivision_factor z k hs
  refine ⟨t, ht, ?_⟩
  rintro _ ⟨x, rfl⟩
  exact ⟨a x, rfl⟩

private theorem simplex_lebesgue {n : ℕ} {ι : Type*} (U : ι → Set E) (ho : ∀ i, IsOpen (U i))
    (s : C(StdSimplex ℝ (Fin (n + 1)), E)) (hc : ∀ x, ∃ i, s x ∈ U i) :
    ∃ δ > (0 : ℝ), ∀ x, ∃ i, ∀ y, simplexDist y x < δ → s y ∈ U i := by
  let e : StdSimplex ℝ (Fin (n + 1)) → (Fin (n + 1) → ℝ) := fun x j ↦ x.weights j
  have he : Topology.IsEmbedding e :=
    StdSimplex.isEmbedding_toFun_comp_weights ℝ (Fin (n + 1))
  choose V hv heq using fun i ↦ he.isOpen_iff.mp ((ho i).preimage s.continuous)
  have hcov : range e ⊆ ⋃ i, V i := by
    rintro _ ⟨x, rfl⟩
    obtain ⟨i, hi⟩ := hc x
    refine mem_iUnion.mpr ⟨i, ?_⟩
    change x ∈ e ⁻¹' V i
    rwa [heq i]
  obtain ⟨δ, hd, hball⟩ := lebesgue_number_lemma_of_metric (isCompact_range he.continuous) hv hcov
  refine ⟨δ, hd, fun x ↦ ?_⟩
  obtain ⟨i, hi⟩ := hball (e x) (mem_range_self x)
  refine ⟨i, fun y hy ↦ ?_⟩
  change y ∈ s ⁻¹' U i
  rw [← heq i]
  exact hi (Metric.mem_ball.mpr hy)

/-- For an open family covering the images of the simplices in the support,
every sufficiently deep subdivision is supported on simplices whose images
each lie in one member of the family. -/
theorem eventually_small_subdivision {ι : Type*} (U : ι → Set E) (ho : ∀ i, IsOpen (U i)) {n : ℕ}
    (z : ConcreteChain ℤ E n) (hc : ∀ s ∈ z.support, ∀ x, ∃ i, s x ∈ U i) :
    ∀ᶠ k : ℕ in atTop, ∀ s ∈ (((sdSingular ℤ E n) ^ k) z).support, ∃ i, range s ⊆ U i := by
  have hpos : 0 ≤ (n : ℝ) / (n + 1) := by positivity
  have hlt : (n : ℝ) / (n + 1) < 1 := (div_lt_one (by positivity)).mpr (by linarith)
  have hsmall : ∀ᶠ k : ℕ in atTop, ∀ t ∈ z.support, ∀ x, ∃ i, ∀ y,
      simplexDist y x ≤ ((n : ℝ) / (n + 1)) ^ k → t y ∈ U i := by
    refine (eventually_all_finset z.support).mpr fun t ht ↦ ?_
    obtain ⟨δ, hd, hball⟩ := simplex_lebesgue U ho t (hc t ht)
    filter_upwards [(tendsto_pow_atTop_nhds_zero_of_lt_one hpos hlt).eventually
      (gt_mem_nhds hd)] with k hk x
    obtain ⟨i, hi⟩ := hball x
    exact ⟨i, fun y hy ↦ hi y (hy.trans_lt hk)⟩
  filter_upwards [hsmall] with k hk s hs
  obtain ⟨t, ht, a, rfl, ha⟩ := subdivision_factor z k hs
  obtain ⟨i, hi⟩ := hk t ht (a (.single 0))
  refine ⟨i, ?_⟩
  rintro _ ⟨x, rfl⟩
  exact hi (a x) (ha x _)

end TopologyByExample
