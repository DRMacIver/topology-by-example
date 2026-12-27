/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.MarkedLanding
public import TopologyByExample.Theorems.ComplexDynamics.JuliaGraphs
import TopologyByExample.Theorems.ResidualFibres

/-!
# Generic marked orbits on parameter boundaries

The moving-target argument gives approximating orbits within the
boundary itself. The Julia graph is a countable intersection of open
sets, so generically the mark is a Julia point. A countable basis
then upgrades approximation to density of a single orbit.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology

namespace TopologyByExample

variable {g : ℂ → ℂ} {x : ℂ} {V : Set ℂ}

/-- In the relative topology of a marked boundary, every open
neighbourhood of every Julia point can be visited by nearby marked orbits. -/
theorem mem_closure_quadraticSection_visit (hg : Differentiable ℂ g)
    (b : frontier (quadraticSectionLocus g)) (hx : x ∈ juliaSet b) (hv : V ∈ 𝓝 x) :
    b ∈ closure {a : frontier (quadraticSectionLocus g) |
      ∃ n : ℕ, (quadraticMap a)^[n] (g a) ∈ V} := by
  apply closure_subtype.mpr
  refine mem_closure_iff_nhds.mpr fun U hu ↦ ?_
  obtain ⟨c, hc, -, hr, n, -, hn⟩ := exists_nearby_quadraticShortLanding hg b.property hu
    isOpen_interior ⟨x, hx, mem_interior_iff_mem_nhds.mpr hv⟩ 0
  exact ⟨c, hc, ⟨c, quadraticShortLanding_subset_frontier hg hr⟩, ⟨n, interior_subset hn⟩, rfl⟩

/-- Generically on a marked parameter boundary, the marked point
is itself in the Julia set. -/
theorem residual_quadraticSection_mem_juliaSet (hg : Differentiable ℂ g) :
    ∀ᶠ b : frontier (quadraticSectionLocus g) in residual _, g b ∈ juliaSet b := by
  apply residual_of_dense_Gδ (isGδ_quadraticJuliaGraph.preimage
    (show Continuous fun b : frontier (quadraticSectionLocus g) ↦ (b.val, g b.val) from
      continuous_subtypeVal.prodMk (hg.continuous.comp continuous_subtypeVal)))
  intro b
  apply closure_subtype.mpr
  have hc : b.val ∈ closure (quadraticShortLanding g) := by
    rw [closure_quadraticShortLanding hg]
    exact b.property
  apply closure_mono _ hc
  intro c hc'
  exact ⟨⟨c, quadraticShortLanding_subset_frontier hg hc'⟩,
    mem_juliaSet_of_mem_quadraticShortLanding hc', rfl⟩

/-- Generic marked orbits have precisely the Julia set as their closure. -/
theorem residual_dense_quadraticSection (hg : Differentiable ℂ g) :
    ∀ᶠ b : frontier (quadraticSectionLocus g) in residual _,
      closure (range fun n : ℕ ↦ (quadraticMap b)^[n] (g b)) = juliaSet b := by
  let F (n : ℕ) (b : frontier (quadraticSectionLocus g)) := (quadraticMap b)^[n] (g b)
  have h (n) : Continuous (F n) :=
    (differentiableOn_univ.mp
      (differentiableOn_iterate_quadraticSection hg.differentiableOn n)).continuous.comp
      continuous_subtypeVal
  filter_upwards [eventually_approximation_in_range h,
    residual_quadraticSection_mem_juliaSet hg] with b ha hb
  refine Subset.antisymm (closure_minimal ?_ isClosed_frontier)
    fun x hx ↦ ha x (fun _ hv ↦ mem_closure_quadraticSection_visit hg b hx hv)
  rintro _ ⟨n, rfl⟩
  exact (iterate_quadraticMap_mem_juliaSet_iff n).mpr hb

end TopologyByExample
