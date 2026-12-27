/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Unitary.LimitKernel
public import TopologyByExample.Theorems.Banach.Unitary.Pointwise

/-!
# Generators tending strongly to the identity, uniformly in the sample

The prescribed inner products tend to one on each kernel vector.
Pass to their linear span and use density and isometry.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter
open scoped ComplexConjugate InnerProductSpace

namespace TopologyByExample.Banach.FreeStage

open FreeGroup hiding map_inv map_mul map_one

universe u v w z

open TopologyByExample.Banach.Unitary TopologicalSpace

variable {G : Type w} [Group G] [MetricSpace G] {n k : ℕ}
  [SeparableSpace G] [IsTopologicalGroup G] [IsIsometricSMul G G]

variable (G)

open scoped Oscillation.Strong

/-- A family is eventually small when the first index is large enough. -/
def families : Filter (ℕ × ℕ) := comap Prod.fst atTop

theorem generators_vector (w : Γ) :
    Tendsto (fun p : ℕ × ℕ ↦ action G (generator p.1 p.2) ((kernel G).vector w))
      families (𝓝 ((kernel G).vector w)) := by
  have ht : Tendsto (@Prod.fst ℕ ℕ) families atTop := tendsto_comap
  refine Metric.tendsto_nhds.mpr fun ε he ↦ ?_
  have he' : 1 - ε ^ 2 / 2 < 1 := sub_lt_self _ (by positivity)
  filter_upwards [ht.eventually (eventually_train w),
    (tendsto_factor.comp ht).eventually (lt_mem_nhds he')] with p hp h
  change 1 - ε ^ 2 / 2 < factor p.1 at h
  rw [dist_comm, dist_eq_norm]
  apply lt_of_pow_lt_pow_left₀ 2 he.le
  rw [norm_sub_sq (𝕜 := ℂ), action_generator G _ _ hp, LinearIsometryEquiv.norm_map,
    norm_kernel]
  change (1 : ℝ) ^ 2 - 2 * factor p.1 + 1 ^ 2 < ε ^ 2
  linarith

/-- Strong convergence of a full family of generators. -/
theorem generators_tendsto :
    Tendsto (fun p : ℕ × ℕ ↦ action G (generator p.1 p.2)) families (𝓝 1) := by
  apply Oscillation.Strong.tendsto_of_dense_span (kernel G).dense_span
  rintro _ ⟨w, rfl⟩
  exact generators_vector G w

/-- Elements small in the strong topology have targets dense on
a neighborhood of the identity. -/
theorem local_density {O : Set ((kernel G).Space ≃ₗᵢ[ℂ] (kernel G).Space)} (ho : O ∈ 𝓝 1) :
    closure (target G '' (action G ⁻¹' O)) ∈ 𝓝 1 := by
  obtain ⟨k, hk⟩ := (eventually_comap.mp ((generators_tendsto G).eventually
    (show ∀ᶠ g in 𝓝 1, g ∈ O from ho))).exists
  apply mem_of_superset ((region_open G k).mem_nhds (region_one G k))
  apply (generator_dense G k).trans
  apply closure_mono
  rintro _ ⟨i, rfl⟩
  exact ⟨generator k i, hk (k, i) rfl, rfl⟩

end TopologyByExample.Banach.FreeStage
