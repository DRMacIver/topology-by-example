/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SingularHomologyMayerVietoris

/-!
# Metric control of singular subdivision

Subdivision of the standard simplex shrinks the mesh geometrically.
Uniform continuity transfers the estimate to each singular simplex of a finite chain.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Convexity

namespace TopologyByExample.CWComplexes.Lefschetz

variable {X : Type*} [MetricSpace X] {n : ℕ}

private theorem small_single (s : C(StdSimplex ℝ (Fin (n + 1)), X)) {ε : ℝ} (hε : 0 < ε) :
    ∃ N : ℕ, ∀ k ≥ N, ∀ t ∈ (((sdSingular ℚ X n) ^ k) (Finsupp.single s 1)).support,
      (∀ x y, dist (t x) (t y) < ε) ∧ Set.range t ⊆ Set.range s := by
  classical
  let emb : StdSimplex ℝ (Fin (n + 1)) → (Fin (n + 1) → ℝ) := fun x j ↦ x.weights j
  have hemb : Topology.IsEmbedding emb :=
    StdSimplex.isEmbedding_toFun_comp_weights ℝ (Fin (n + 1))
  let e := hemb.toHomeomorph
  have : CompactSpace (Set.range emb) := isCompact_iff_compactSpace.mp
    (isCompact_range hemb.continuous)
  obtain ⟨δ, hδ, hdist⟩ := Metric.uniformContinuous_iff.mp
    (CompactSpace.uniformContinuous_of_continuous (s.continuous.comp e.symm.continuous)) ε hε
  have hs (a b : StdSimplex ℝ (Fin (n + 1))) (hab : simplexDist a b < δ) :
      dist (s a) (s b) < ε := by
    simpa only [Function.comp_apply, e.symm_apply_apply] using
      hdist (a := e a) (b := e b) hab
  have hratio : (n : ℝ) / (n + 1) < 1 := by
    rw [div_lt_one (by positivity)]
    linarith
  have hpos : 0 ≤ (n : ℝ) / (n + 1) := by positivity
  obtain ⟨N, hN⟩ := Filter.eventually_atTop.1
    ((tendsto_pow_atTop_nhds_zero_of_lt_one hpos hratio).eventually (gt_mem_nhds hδ))
  refine ⟨N, fun k hk t ht ↦ ?_⟩
  rw [sdSingular_pow_single] at ht
  obtain ⟨g, hg, rfl⟩ := Finset.mem_image.mp (Finsupp.mapDomain_support ht)
  obtain ⟨u, hu, rfl⟩ := Finset.mem_image.mp (Finsupp.mapDomain_support hg)
  have hstd : HasMesh (StdSimplex.single : Fin (n + 1) → StdSimplex ℝ (Fin (n + 1))) 1 := by
    intro i j
    rw [simplexDist_le_iff zero_le_one]
    intro l
    simp only [StdSimplex.single, Finsupp.single_apply]
    split_ifs <;> norm_num
  have hmesh := sdAff_pow_support_mesh ℚ n n k StdSimplex.single u hu 1 zero_le_one hstd
  rw [mul_one] at hmesh
  refine ⟨fun x y ↦ hs (affineSimplex u x) (affineSimplex u y) ?_, ?_⟩
  · exact (simplexDist_affineSimplex_le (pow_nonneg hpos k) hmesh x y).trans_lt (hN k hk)
  · rintro _ ⟨x, rfl⟩
    exact ⟨affineSimplex u x, rfl⟩

/-- Every sufficiently deep subdivision of a chain is supported on simplices of diameter
less than `ε`, each contained in the image of some simplex of the original chain. -/
theorem subdivision_small (c : ConcreteChain ℚ X n) {ε : ℝ} (hε : 0 < ε) :
    ∃ N : ℕ, ∀ k ≥ N, ∀ t ∈ (((sdSingular ℚ X n) ^ k) c).support,
      (∀ x y, dist (t x) (t y) < ε) ∧ ∃ s ∈ c.support, Set.range t ⊆ Set.range s := by
  classical
  choose K hK using fun s : C(StdSimplex ℝ (Fin (n + 1)), X) ↦ small_single s hε
  refine ⟨c.support.sup K, fun k hk t ht ↦ ?_⟩
  have hexp : c = ∑ s ∈ c.support, c s • Finsupp.single s (1 : ℚ) := by
    conv_lhs => rw [← Finsupp.sum_single c]
    rw [Finsupp.sum]
    exact Finset.sum_congr rfl fun s _ ↦ by simp
  rw [hexp, map_sum, Finsupp.mem_support_iff, Finsupp.coe_finsetSum, Finset.sum_apply] at ht
  obtain ⟨s, hs, hst⟩ := Finset.exists_ne_zero_of_sum_ne_zero ht
  rw [map_smul] at hst
  obtain ⟨hd, hr⟩ := hK s k ((Finset.le_sup hs).trans hk) t
    (Finsupp.support_smul (Finsupp.mem_support_iff.mpr hst))
  exact ⟨hd, s, hs, hr⟩

end TopologyByExample.CWComplexes.Lefschetz
