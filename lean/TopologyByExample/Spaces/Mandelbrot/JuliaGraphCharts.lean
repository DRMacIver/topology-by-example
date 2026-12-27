/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Mandelbrot.JuliaPlaneMotion
public import TopologyByExample.Spaces.Mandelbrot.JuliaGraphFrontier
public import TopologyByExample.Theorems.MovingSubspaces
import TopologyByExample.Theorems.ComplexDynamics.QuadraticCantor

/-!
# Simultaneous product charts in the parameter and dynamical planes

At each stable parameter there are compatible product charts
for the Julia graph, the graph of all bounded orbits, and its
frontier. They use the same ambient coordinate change.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Metric Topology

namespace TopologyByExample

variable {c : ℂ}

/-- A common product structure for the three graphs on an open disc.
The charts agree wherever they are simultaneously defined. -/
theorem exists_movesFibres_of_notMem_frontier (hc : c ∉ frontier mandelbrotSet) :
    ∃ r > 0, ball c r ⊆ (frontier mandelbrotSet)ᶜ ∧ ∃ H,
      IsPlaneMotion (ball c r) c H ∧
      MovesFibres quadraticJuliaGraph (ball c r) (juliaSet c) H ∧
      MovesFibres quadraticFilledJuliaGraph (ball c r) (filledJuliaSet c) H ∧
      MovesFibres (frontier quadraticFilledJuliaGraph) (ball c r) (juliaSet c) H := by
  obtain ⟨r, hr, hu, H, hh, h⟩ := exists_planeMotion_juliaSet hc one_pos
  have hj : MovesFibres quadraticJuliaGraph (ball c r) (juliaSet c) H := by
    refine ⟨hh.continuousOn, hh.continuousOn_symm, ?_⟩
    intro b hb z
    change H b z ∈ juliaSet b ↔ _
    rw [← (h b hb).1.image, (H b).injective.mem_set_image]
  refine ⟨r, hr, hu, H, hh, hj, ⟨hh.continuousOn, hh.continuousOn_symm, ?_⟩, hj.congr ?_⟩
  · intro b hb z
    change H b z ∈ filledJuliaSet b ↔ _
    rw [← (h b hb).2.1, (H b).injective.mem_set_image]
  · intro b hb z
    exact mem_frontier_quadraticFilledJuliaGraph_iff.trans
      (or_iff_left (fun h ↦ hu hb h.1))

/-- A chart for the graph of all bounded orbits. It is the identity
on the central fibre and takes the product of the base with the central
Julia set onto the Julia graph. -/
theorem exists_homeomorph_quadraticFilledJuliaGraph (hc : c ∉ frontier mandelbrotSet) :
    ∃ r > 0, ∃ e : (ball c r × filledJuliaSet c) ≃ₜ
        (Prod.fst ⁻¹' ball c r ∩ quadraticFilledJuliaGraph : Set (ℂ × ℂ)),
      ∀ b z, (e (b, z)).val.1 = b.val ∧
        (b.val = c → (e (b, z)).val.2 = z.val) ∧
        ((e (b, z)).val ∈ quadraticJuliaGraph ↔ z.val ∈ juliaSet c) := by
  obtain ⟨r, hr, -, H, hh, hj, hk, -⟩ := exists_movesFibres_of_notMem_frontier hc
  refine ⟨r, hr, hk.homeomorph, ?_⟩
  intro b z
  refine ⟨rfl, ?_, hj.mem _ b.property z.val⟩
  intro he
  change H b.val z.val = z.val
  rw [he, hh.base]

/-- Outside the Mandelbrot set any graph lying between the two Julia
graphs has exactly the same fibres. -/
theorem intermediate_graph_fibre_of_notMem {G : Set (ℂ × ℂ)}
    (hj : quadraticJuliaGraph ⊆ G) (hk : G ⊆ quadraticFilledJuliaGraph)
    (hc : c ∉ mandelbrotSet) (z : ℂ) :
    (c, z) ∈ G ↔ (c, z) ∈ quadraticJuliaGraph := by
  refine ⟨fun h ↦ ?_, fun h ↦ hj h⟩
  change z ∈ juliaSet c
  rw [juliaSet_eq_filledJuliaSet_of_notMem hc]
  exact hk h

end TopologyByExample
