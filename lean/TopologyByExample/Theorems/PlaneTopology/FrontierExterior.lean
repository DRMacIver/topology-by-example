/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.FrontierExtension
public import TopologyByExample.Theorems.PlaneTopology.FrontierShort
public import TopologyByExample.Theorems.PlaneTopology.FrontierTrace
import Mathlib.LinearAlgebra.Complex.FiniteDimensional
import Mathlib.Analysis.LocallyConvex.WithSeminorms
import Mathlib.Analysis.Normed.Module.Convex

/-!
# Carathéodory extension from the exterior disc

A conformal parametrisation of the exterior of a locally connected compact
set, fixing infinity, has a continuous extension mapping the unit circle onto
the frontier. Uniform convergence on radial approach is equivalent to local
connectedness of the compactum. No assumption on its interior is needed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Bornology Filter Metric Set TauCeti Topology

namespace TopologyByExample

variable {K : Set ℂ} {φ : ℂ → ℂ}

/-- The exterior form of Carathéodory's continuity theorem. A conformal
map fixing infinity extends continuously to the circle if the compactum
it omits is locally connected. The circle maps onto its entire frontier. -/
theorem exists_continuousOn_exterior_eqOn_of_locallyConnectedSpace
    (hK : IsCompact K) [LocallyConnectedSpace K]
    (hd : DifferentiableOn ℂ φ {z | 1 < ‖z‖}) (hi : InjOn φ {z | 1 < ‖z‖})
    (him : φ '' {z | 1 < ‖z‖} = Kᶜ)
    (ht : Tendsto φ (cobounded ℂ) (cobounded ℂ)) :
    ∃ F : ℂ → ℂ, ContinuousOn F {z | 1 ≤ ‖z‖} ∧ EqOn F φ {z | 1 < ‖z‖} ∧
      F '' sphere 0 1 = frontier K := by
  have ho : IsOpen {z : ℂ | 1 < ‖z‖} := isOpen_lt continuous_const continuous_norm
  have hf : IsCompact (frontier (φ '' {z | 1 < ‖z‖})) := by
    rw [him, frontier_compl]
    exact hK.of_isClosed_subset isClosed_frontier hK.isClosed.frontier_subset
  have : LocallyConnectedSpace ↥((φ '' {z | 1 < ‖z‖})ᶜ) := by
    rw [him, compl_compl]
    infer_instance
  have hext := exists_continuousOn_closure_eqOn_of_small_crosscuts ho
    isPreconnected_complex_exterior hd.continuousOn hi
    (fun _ hs hv ↦ isOpen_image_of_differentiableOn_of_injOn hv (hd.mono hs) (hi.mono hs)) hf
  have he : ∃ F : ℂ → ℂ, ContinuousOn F {z | 1 ≤ ‖z‖} ∧ EqOn F φ {z | 1 < ‖z‖} := by
    rw [← closure_setOf_one_lt_norm]
    apply hext
    rw [frontier_setOf_one_lt_norm, setOf_one_lt_norm_eq_compl_closedBall]
    rw [setOf_one_lt_norm_eq_compl_closedBall] at hd hi
    exact fun _ hζ _ hε _ hR ↦ exists_small_image_exterior_crosscut hd hi ht hζ hε hR
  obtain ⟨F, hF, heq⟩ := he
  exact ⟨F, hF, heq, by
    rw [image_sphere_eq_frontier_image_of_continuousOn_exterior hd hi ht hF heq, him,
      frontier_compl]⟩

/-- A compactum omitted by an exterior conformal map fixing infinity
is locally connected exactly when the external rays land uniformly. -/
theorem locallyConnectedSpace_iff_tendstoUniformlyOn_radial_exterior
    (hK : IsCompact K)
    (hd : DifferentiableOn ℂ φ {z | 1 < ‖z‖}) (hi : InjOn φ {z | 1 < ‖z‖})
    (him : φ '' {z | 1 < ‖z‖} = Kᶜ)
    (ht : Tendsto φ (cobounded ℂ) (cobounded ℂ)) :
    LocallyConnectedSpace K ↔
      ∃ g : ℂ → ℂ, TendstoUniformlyOn (fun r : ℝ ↦ fun z ↦ φ (r • z)) g
        (𝓝[>] 1) (sphere 0 1) := by
  constructor
  · intro h
    obtain ⟨F, hc, he, -⟩ :=
      exists_continuousOn_exterior_eqOn_of_locallyConnectedSpace hK hd hi him ht
    exact ⟨F, (tendstoUniformlyOn_radial_iff_exists_continuousOn_exterior
      hd.continuousOn).mpr ⟨F, hc, he, fun _ _ ↦ rfl⟩⟩
  · rintro ⟨g, hg⟩
    obtain ⟨F, hc, he, -⟩ :=
      (tendstoUniformlyOn_radial_iff_exists_continuousOn_exterior hd.continuousOn).mp hg
    have h := locallyConnectedSpace_frontier_image_of_continuousOn_exterior hd hi ht hc he
    rw [him, frontier_compl] at h
    exact locallyConnectedSpace_of_frontier hK.isClosed

/-- Uniform landing with the extension itself as limit and with the full
boundary as its image. -/
theorem exists_uniform_landing_of_locallyConnectedSpace
    (hK : IsCompact K) [LocallyConnectedSpace K]
    (hd : DifferentiableOn ℂ φ {z | 1 < ‖z‖}) (hi : InjOn φ {z | 1 < ‖z‖})
    (him : φ '' {z | 1 < ‖z‖} = Kᶜ)
    (ht : Tendsto φ (cobounded ℂ) (cobounded ℂ)) :
    ∃ F : ℂ → ℂ, ContinuousOn F {z | 1 ≤ ‖z‖} ∧ EqOn F φ {z | 1 < ‖z‖} ∧
      F '' sphere 0 1 = frontier K ∧
      TendstoUniformlyOn (fun r : ℝ ↦ fun z ↦ φ (r • z)) F (𝓝[>] 1) (sphere 0 1) := by
  obtain ⟨F, hc, he, hs⟩ :=
    exists_continuousOn_exterior_eqOn_of_locallyConnectedSpace hK hd hi him ht
  exact ⟨F, hc, he, hs, (tendstoUniformlyOn_radial_iff_exists_continuousOn_exterior
    hd.continuousOn).mpr ⟨F, hc, he, fun _ _ ↦ rfl⟩⟩

end TopologyByExample
