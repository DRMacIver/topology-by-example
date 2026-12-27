/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.MarkedSections
public import TopologyByExample.Theorems.ComplexDynamics.JuliaGraphs
import TopologyByExample.Theorems.ComplexDynamics.QuadraticPeriodicParameters
import TopologyByExample.Theorems.ComplexDynamics.PlaneSchottky

/-!
# Interior approximation for marked orbits

At a boundary parameter a marked orbit cannot omit two targets
nearby. If there is an open region of bounded pairs over the
parameter, we can take both targets from that region. The orbit
then stays bounded on a whole neighbourhood of the coincidence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

variable {g : ℂ → ℂ} {c w : ℂ}

/-- Entry into the interior of the total filled Julia graph persists. -/
theorem mem_interior_quadraticSectionLocus_of_iterate (hg : Continuous g)
    (n : ℕ) (h : (c, (quadraticMap c)^[n] (g c)) ∈ interior quadraticFilledJuliaGraph) :
    c ∈ interior (quadraticSectionLocus g) := by
  have ht : Continuous (fun b : ℂ ↦ (b, (quadraticMap b)^[n] (g b))) :=
    continuous_id.prodMk (continuous_iterate_quadraticMap continuous_id hg n)
  apply mem_interior_iff_mem_nhds.mpr
  filter_upwards [ht.continuousAt.preimage_mem_nhds (isOpen_interior.mem_nhds h)]
    with b hb
  have hmem : (b, (quadraticMap b)^[n] (g b)) ∈ quadraticFilledJuliaGraph := interior_subset hb
  exact (iterate_mem_boundedOrbitSet_iff (f := quadraticMap b) (x := g b) n).mp hmem

/-- If the filled graph has interior above a parameter, the marked
locus there is contained in the closure of its interior. -/
theorem mem_closure_interior_quadraticSectionLocus_of_graph (hg : Differentiable ℂ g)
    (hc : c ∈ quadraticSectionLocus g) (hw : (c, w) ∈ interior quadraticFilledJuliaGraph) :
    c ∈ closure (interior (quadraticSectionLocus g)) := by
  by_cases hi : c ∈ interior (quadraticSectionLocus g)
  · exact subset_closure hi
  let V := (fun a : ℂ ↦ (c, a)) ⁻¹' interior quadraticFilledJuliaGraph
  have hv : IsOpen V := isOpen_interior.preimage (continuous_const.prodMk continuous_id)
  obtain ⟨v, ⟨-, hv⟩, hn⟩ := preperfect_iff_nhds.mp hv.preperfect w hw univ univ_mem
  have hN (a : ℂ) (ha : a ∈ V) :
      ∀ᶠ b : ℂ in 𝓝 c, (b, a) ∈ interior quadraticFilledJuliaGraph :=
    (continuous_id.prodMk continuous_const).continuousAt.preimage_mem_nhds
      (isOpen_interior.mem_nhds ha)
  refine mem_closure_of_frontier_boundedLocus
    (F := fun n : ℕ ↦ fun b ↦ (quadraticMap b)^[n] (g b)) plane_schottky
    ((hN w hw).and (hN v hv))
    (differentiableOn_iterate_quadraticSection hg.differentiableOn)
    (differentiableOn_const w) (differentiableOn_const v) (fun _ _ ↦ hn)
    (fun b hb i he ↦ mem_interior_quadraticSectionLocus_of_iterate hg.continuous i ?_)
    hc ⟨subset_closure hc, hi⟩
  rcases he with he | he
  · rw [he]
    exact hb.1
  rw [he]
  exact hb.2

end TopologyByExample
