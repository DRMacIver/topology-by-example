/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Oscillation.Sphere

/-!
# Rotating compact sets into bands of small oscillation

A finite net transfers finite oscillation stability to any prescribed
compact configuration of vectors of equal norm.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.Banach.Oscillation

variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]

/-- Simultaneous stabilization over arbitrary compact configurations. -/
theorem compact_sphere {S : Set H} {r : ℝ} {X : Type*} [MetricSpace X] [CompactSpace X]
    (hi : ¬ FiniteDimensional ℝ H) (hs : ∀ x, x ∈ S ↔ ‖x‖ = r)
    {f : S → X} (hf : UniformContinuous f) {K : Set S} (hK : IsCompact K)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ T : H ≃ₗᵢ[ℝ] H, ∀ x ∈ K, ∀ y ∈ K,
      dist (f ⟨T x, mapsTo_radial hs T x.property⟩)
        (f ⟨T y, mapsTo_radial hs T y.property⟩) < ε := by
  classical
  have hε' : 0 < ε / 3 := by positivity
  obtain ⟨δ, hδ, h⟩ := Metric.uniformContinuous_iff.mp hf _ hε'
  obtain ⟨F, -, hF, hsF⟩ := hK.finite_cover_balls hδ
  obtain ⟨T, hT⟩ := finite_sphere hi hs hf hF.toFinset hε'
  let g (x : S) := f ⟨T x, mapsTo_radial hs T x.property⟩
  have he (x : S) (hx : x ∈ K) : ∃ u ∈ hF.toFinset, dist (g x) (g u) < ε / 3 := by
    obtain ⟨u, hu, hd⟩ := mem_iUnion₂.mp (hsF hx)
    refine ⟨u, hF.mem_toFinset.mpr hu, h ?_⟩
    change dist (T x) (T u) < δ
    rwa [T.isometry.dist_eq]
  refine ⟨T, fun x hx y hy ↦ ?_⟩
  obtain ⟨u, hu, hxu⟩ := he x hx
  obtain ⟨v, hv, hyv⟩ := he y hy
  have huv : dist (g u) (g v) < ε / 3 := hT u hu v hv
  change dist (g x) (g y) < ε
  linarith [dist_triangle (g x) (g u) (g y), dist_triangle_right (g u) (g y) (g v)]

end TopologyByExample.Banach.Oscillation
