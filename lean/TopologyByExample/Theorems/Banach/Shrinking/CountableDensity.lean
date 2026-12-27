/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.MetricDensity
public import TopologyByExample.Theorems.Banach.Sequence.C0
import TopologyByExample.Theorems.Banach.Shrinking.Density
import TopologyByExample.Cardinals.Operators

/-!
# Density of sequence spaces

A dense set of vectors, inserted separately into each coordinate,
generates a dense linear span in every finite-exponent sum. Thus
the density of the sum is bounded by the maximum of the index
cardinality and the density of the coefficient space. In particular
the countable c₀ sum has the same density as its coefficient space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Cardinal Topology
open scoped ZeroAtInfty ENNReal lp

namespace TopologyByExample.Banach

open Cardinals BanachCK

universe u v

variable (E : Type u) [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- Upper density bound for arbitrary finite-exponent sums. -/
theorem density_lp_le (ι : Type v) {p : ℝ≥0∞} [Fact (1 ≤ p)] (hp : p ≠ ∞) :
    density ℓ^p(ι, E) ≤ max (lift.{u} #ι) (lift.{v} (density E)) := by
  classical
  obtain ⟨D, hd, hc⟩ := exists_dense_mk_le_density E
  let L (i : ι) : E →L[ℝ] ℓ^p(ι, E) := lp.singleContinuousLinearMap ℝ (fun _ ↦ E) p i
  let g (a : ι × D) := L a.1 a.2
  let S := Submodule.span ℝ (range g)
  have hm (i : ι) (x : E) : L i x ∈ S.topologicalClosure := by
    have hs : D ⊆ L i ⁻¹' (S.topologicalClosure : Set ℓ^p(ι, E)) := fun y hy ↦
      S.le_topologicalClosure (Submodule.subset_span (show L i y ∈ range g from
        ⟨(i, ⟨y, hy⟩), rfl⟩))
    exact closure_minimal hs (S.isClosed_topologicalClosure.preimage (L i).continuous) (hd x)
  have hs : Dense (S : Set ℓ^p(ι, E)) := by
    intro x
    apply S.isClosed_topologicalClosure.mem_of_tendsto (lp.hasSum_single hp x)
    exact Filter.Eventually.of_forall fun t ↦ Submodule.sum_mem _ fun i _ ↦ hm i (x i)
  let κ := max (lift.{u} #ι) (lift.{v} (density E))
  have hκ : ℵ₀ ≤ κ := (show ℵ₀ ≤ lift.{v} (density E) by
    simpa using lift_le.{v}.mpr (aleph0_le_density E)).trans (le_max_right _ _)
  refine (density_le_of_dense_span hs).trans (max_le hκ (mk_range_le.trans ?_))
  rw [mk_prod]
  exact (mul_le_mul' (le_max_left _ _) ((lift_le.mpr hc).trans (le_max_right _ _))).trans_eq
    (mul_eq_self hκ)

/-- Countable c₀ sums preserve density. -/
theorem density_c0_nat : density C₀(ℕ, E) = density E := by
  let e : ℓ¹(ℕ, E) ≃ₜ C₀(ℕ, E) := massHomeomorph
  have h := density_lp_le E ℕ ENNReal.one_ne_top
  rw [mk_nat, lift_aleph0, lift_uzero, max_eq_right (aleph0_le_density E),
    density_homeomorph e] at h
  refine le_antisymm h ?_
  have he := weight_homeomorph (C0.shiftEquiv (𝕜 := ℝ) (E := E)).toHomeomorph
  rw [weight_prod, weight_eq_density, weight_eq_density] at he
  exact (le_max_left _ _).trans_eq he

end TopologyByExample.Banach
