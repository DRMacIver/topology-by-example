/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Oscillation.Concentration

/-!
# Finite oscillation stability of Hilbert spheres

Every bounded uniformly continuous real function has arbitrarily small
oscillation on a rotated copy of each prescribed finite configuration.
The rotation may depend on the configuration.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.Banach.Oscillation

open Submodule

variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]
variable {S : Set H} {r : ℝ}

theorem mapsTo_radial (hs : ∀ x, x ∈ S ↔ ‖x‖ = r) (T : H ≃ₗᵢ[ℝ] H) :
    MapsTo T S S := fun x hx ↦ (hs _).mpr ((T.norm_map x).trans ((hs x).mp hx))

/-- Finite oscillation stability for compact metric colorings. -/
theorem finite_sphere {X : Type*} [MetricSpace X] [CompactSpace X]
    (hi : ¬ FiniteDimensional ℝ H) (hs : ∀ x, x ∈ S ↔ ‖x‖ = r)
    {f : S → X} (hf : UniformContinuous f) (F : Finset S) {ε : ℝ} (hε : 0 < ε) :
    ∃ T : H ≃ₗᵢ[ℝ] H, ∀ x ∈ F, ∀ y ∈ F,
      dist (f ⟨T x, mapsTo_radial hs T x.property⟩)
        (f ⟨T y, mapsTo_radial hs T y.property⟩) < ε := by
  classical
  by_cases h : F.Nonempty
  · obtain ⟨x₀, -⟩ := h
    let g := fun T : H ≃ₗᵢ[ℝ] H ↦ f ⟨T x₀, mapsTo_radial hs T x₀.property⟩
    have hg : StrongUniform g := by
      intro η hη
      obtain ⟨δ, hδ, h⟩ := Metric.uniformContinuous_iff.mp hf η hη
      exact ⟨{x₀.val}, δ, hδ, fun u v huv ↦ h (huv _ (Finset.mem_singleton_self _))⟩
    let R (x : S) := (ℝ ∙ (x₀.val - x.val))ᗮ.reflection
    have hR (x : S) : R x x₀ = x :=
      reflection_sub (((hs _).mp x₀.property).trans ((hs _).mp x.property).symm)
    obtain ⟨T, hT⟩ := hg.small_translate hi (F.image R) hε
    refine ⟨T, fun x hx y hy ↦ ?_⟩
    have he (x : S) : g (T * R x) = f ⟨T x, mapsTo_radial hs T x.property⟩ :=
      congrArg f (Subtype.ext (congrArg T (hR x)))
    simpa only [he] using hT _ (Finset.mem_image_of_mem R hx) _ (Finset.mem_image_of_mem R hy)
  · exact ⟨1, fun _ hx ↦ (h ⟨_, hx⟩).elim⟩

/-- A bounded real coloring of a sphere. -/
theorem finite_sphere_real (hi : ¬ FiniteDimensional ℝ H) (hs : ∀ x, x ∈ S ↔ ‖x‖ = r)
    {f : S → ℝ} (hf : UniformContinuous f) (hb : ∃ M, ∀ x, |f x| ≤ M)
    (F : Finset S) {ε : ℝ} (hε : 0 < ε) :
    ∃ T : H ≃ₗᵢ[ℝ] H, ∀ x ∈ F, ∀ y ∈ F,
      |f ⟨T x, mapsTo_radial hs T x.property⟩ -
        f ⟨T y, mapsTo_radial hs T y.property⟩| < ε := by
  obtain ⟨M, hM⟩ := hb
  let g (x : S) : Icc (-M) M := ⟨f x, abs_le.mp (hM x)⟩
  have hg : UniformContinuous g := hf.subtype_mk _
  obtain ⟨T, hT⟩ := finite_sphere hi hs hg F hε
  refine ⟨T, fun x hx y hy ↦ ?_⟩
  rw [← Real.dist_eq]
  exact hT x hx y hy

end TopologyByExample.Banach.Oscillation
