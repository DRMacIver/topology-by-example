/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Algebra.IsUniformGroup.Defs
public import Mathlib.Topology.Metrizable.Uniformity
import Mathlib.Tactic.Linarith

/-!
# Compatible right invariant metrics

A first-countable Hausdorff group admits a compatible right invariant
metric. Take a metric for the right uniformity, truncate at one, and
take the supremum over its right translates.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace
open scoped Uniformity

namespace TopologyByExample.Banach

/-- The right invariant metric form of the **Birkhoff–Kakutani theorem**,
with the metric bounded above by one. -/
theorem exists_rightInvariantMetric (G : Type*) [Group G] [τ : TopologicalSpace G]
    [IsTopologicalGroup G] [T0Space G] [FirstCountableTopology G] :
    ∃ m : MetricSpace G, m.toUniformSpace.toTopologicalSpace = τ ∧
      (letI := m
       (∀ x y : G, dist x y ≤ 1) ∧ ∀ x y z : G, dist (x * z) (y * z) = dist x y) := by
  let : UniformSpace G := IsTopologicalGroup.rightUniformSpace G
  have : (𝓤 G).IsCountablyGenerated := by
    rw [uniformity_eq_comap_nhds_one']
    infer_instance
  let := UniformSpace.metricSpace G
  let d (x y : G) := ⨆ z : G, min (dist (x * z) (y * z)) 1
  have hb (x y : G) : BddAbove (range (fun z : G ↦ min (dist (x * z) (y * z)) 1)) :=
    ⟨1, forall_mem_range.mpr fun _ ↦ min_le_right _ _⟩
  have hle (x y z : G) : min (dist (x * z) (y * z)) 1 ≤ d x y := le_ciSup (hb x y) z
  have hlow (x y : G) : min (dist x y) 1 ≤ d x y := by simpa using hle x y 1
  have hp (x y : G) : 0 ≤ d x y := (le_min dist_nonneg zero_le_one).trans (hlow x y)
  have hu (x y : G) : d x y ≤ 1 := ciSup_le fun _ ↦ min_le_right _ _
  have hr (x y a : G) : d (x * a) (y * a) = d x y := by
    apply le_antisymm
    · exact ciSup_le fun z ↦ by simpa only [mul_assoc] using hle x y (a * z)
    · refine ciSup_le fun z ↦ ?_
      simpa only [mul_assoc, mul_inv_cancel_left] using hle (x * a) (y * a) (a⁻¹ * z)
  have h₀ (x : G) : d x x = 0 := by simp [d]
  have hs (x y : G) : d x y = d y x := by simp only [d, dist_comm]
  have ht (x y z : G) : d x z ≤ d x y + d y z := by
    refine ciSup_le fun a ↦ ?_
    by_cases h₁ : 1 ≤ d x y
    · exact (min_le_right _ _).trans (h₁.trans (le_add_of_nonneg_right (hp _ _)))
    by_cases h₂ : 1 ≤ d y z
    · exact (min_le_right _ _).trans (h₂.trans (le_add_of_nonneg_left (hp _ _)))
    exact (min_le_left _ _).trans ((dist_triangle _ (y * a) _).trans
      (add_le_add ((min_le_iff.mp (hle x y a)).resolve_right h₁)
        ((min_le_iff.mp (hle y z a)).resolve_right h₂)))
  have hn (s : Set G) : IsOpen s ↔ ∀ x ∈ s, ∃ ε > 0, ∀ y, d x y < ε → y ∈ s := by
    constructor
    · intro ho x hx
      obtain ⟨ε, hε, hsub⟩ := Metric.isOpen_iff.mp ho x hx
      refine ⟨min ε 1, lt_min hε zero_lt_one, fun y hy ↦ hsub ?_⟩
      have hl := (hlow _ _).trans_lt hy
      exact Metric.mem_ball'.mpr ((min_lt_iff.mp hl).resolve_right
        (not_lt.mpr (min_le_right _ _)) |>.trans_le (min_le_left _ _))
    · intro ho
      refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
      obtain ⟨ε, hε, hsub⟩ := ho x hx
      have he := Metric.dist_mem_uniformity (α := G) (half_pos hε)
      rw [uniformity_eq_comap_nhds_one'] at he
      obtain ⟨U, hU, he⟩ := mem_comap.mp he
      have hc : Continuous fun y ↦ y * x⁻¹ := continuous_id.mul continuous_const
      have hh : ∀ᶠ y in 𝓝 x, y * x⁻¹ ∈ U := hc.continuousAt.preimage_mem_nhds (by simpa using hU)
      refine mem_of_superset hh fun y hy ↦ hsub y (lt_of_le_of_lt ?_ (half_lt_self hε))
      refine ciSup_le fun a ↦ (min_le_left _ _).trans (le_of_lt ?_)
      exact he (a := (x * a, y * a)) (by simpa [mul_inv_rev, mul_assoc] using hy)
  have hz (x y : G) (h : d x y = 0) : x = y := by
    have hl := (hlow x y).trans h.le
    exact dist_le_zero.mp ((min_le_iff.mp hl).resolve_right (not_le.mpr zero_lt_one))
  exact ⟨MetricSpace.ofDistTopology d h₀ hs ht hn hz, rfl, hu, hr⟩

end TopologyByExample.Banach
