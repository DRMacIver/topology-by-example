/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import Mathlib.Analysis.Convex.Contractible

/-!
# A metrizable, simply connected, meagre space (TBE-OP-10863)

The eventually-zero real sequences, as a subspace of the countable product `ℕ → ℝ`, form a
metrizable space. The subspace is convex, hence contractible and simply connected. It is the
union of the sets `F n` of sequences vanishing from index `n` on; each `F n` is closed, and it has
empty interior because moving a point of `F n` slightly in the `n`th coordinate leaves `F n`. So
the whole space is meagre, which proves `Curated100Frontier10863`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10863

/-- The eventually-zero real sequences. -/
def finSupp : Set (ℕ → ℝ) := {f | ∃ N, ∀ k ≥ N, f k = 0}

theorem convex_finSupp : Convex ℝ finSupp := by
  rintro f ⟨M, hM⟩ g ⟨N, hN⟩ a b - - -
  refine ⟨max M N, fun k hk ↦ ?_⟩
  simp [hM k (le_of_max_le_left hk), hN k (le_of_max_le_right hk)]

theorem zero_mem_finSupp : (0 : ℕ → ℝ) ∈ finSupp := ⟨0, fun _ _ ↦ rfl⟩

/-- The space of eventually-zero real sequences, with the product topology. -/
abbrev Space := ↥finSupp

/-- Sequences in the space vanishing from index `n` on. -/
def layer (n : ℕ) : Set Space := {x | ∀ k ≥ n, (x : ℕ → ℝ) k = 0}

theorem isClosed_layer (n : ℕ) : IsClosed (layer n) := by
  have : layer n = ⋂ k ∈ Ici n, (fun x : Space ↦ (x : ℕ → ℝ) k) ⁻¹' {0} := by
    ext x; simp [layer]
  rw [this]
  exact isClosed_biInter fun k _ ↦
    isClosed_singleton.preimage ((continuous_apply k).comp continuous_subtypeVal)

theorem interior_layer (n : ℕ) : interior (layer n) = ∅ := by
  refine eq_empty_iff_forall_notMem.mpr fun x hx ↦ ?_
  have hxn : (x : ℕ → ℝ) n = 0 := interior_subset hx n le_rfl
  let e : ℕ → ℝ := Pi.single n 1
  have hmem : ∀ t : ℝ, (x : ℕ → ℝ) + t • e ∈ finSupp := fun t ↦ by
    obtain ⟨N, hN⟩ := x.property
    refine ⟨max N (n + 1), fun k hk ↦ ?_⟩
    simp [e, show k ≠ n by omega, hN k (le_of_max_le_left hk)]
  let y : ℝ → Space := fun t ↦ ⟨(x : ℕ → ℝ) + t • e, hmem t⟩
  have hy : Continuous y := by
    refine Continuous.subtype_mk ?_ _
    fun_prop
  have hy0 : y 0 = x := by ext; simp [y]
  have hU : y ⁻¹' interior (layer n) ∈ 𝓝 (0 : ℝ) :=
    hy.continuousAt.preimage_mem_nhds (by rw [hy0]; exact isOpen_interior.mem_nhds hx)
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.mp hU
  have h1 : ε / 2 ∈ Metric.ball (0 : ℝ) ε := by
    rw [Metric.mem_ball, dist_zero_right, Real.norm_eq_abs, abs_of_pos (half_pos hε)]
    linarith
  have h2 := interior_subset (hball h1) n le_rfl
  simp [y, e, hxn] at h2
  linarith

theorem isMeagre_univ : IsMeagre (univ : Set Space) := by
  have : (univ : Set Space) = ⋃ n, layer n := by
    refine (eq_univ_of_forall fun x ↦ ?_).symm
    obtain ⟨N, hN⟩ := x.property
    exact mem_iUnion.mpr ⟨N, hN⟩
  rw [this]
  exact isMeagre_iUnion fun n ↦
    ((isClosed_layer n).isNowhereDense_iff.mpr (interior_layer n)).isMeagre

/-- `Curated100Frontier10863` holds: the eventually-zero real sequences are metrizable, simply
connected and meagre. -/
theorem curated100Frontier10863 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10863 := by
  have : ContractibleSpace Space := convex_finSupp.contractibleSpace ⟨0, zero_mem_finSupp⟩
  exact ⟨Space, inferInstance, inferInstance, inferInstance, fun h ↦ h isMeagre_univ⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10863
