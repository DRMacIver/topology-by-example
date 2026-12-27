/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Mandelbrot.JuliaStability
public import TopologyByExample.Theorems.ComplexDynamics.JuliaGraphs
import Mathlib.LinearAlgebra.Complex.FiniteDimensional

/-!
# A local product for the Julia graph

Away from the Mandelbrot boundary, one common matching radius
works throughout a closed parameter disc. The resulting product
homeomorphism fixes the central fibre, conjugates the dynamics
and can be chosen arbitrarily close to the identity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Filter Function Set Metric Topology

namespace TopologyByExample

variable {c : ℂ}

/-- The Julia graph over a parameter set, with the parameter first. -/
def juliaGraphOver (D : Set ℂ) : Set (ℂ × ℂ) :=
  {p | p.1 ∈ D ∧ p.2 ∈ juliaSet p.1}

/-- Restriction of the graph to a set of parameters. -/
theorem juliaGraphOver_eq (D : Set ℂ) :
    juliaGraphOver D = quadraticJuliaGraph ∩ Prod.fst ⁻¹' D :=
  inter_comm (Prod.fst ⁻¹' D) quadraticJuliaGraph

/-- A parameter-preserving product structure over a closed disc
about every expanding parameter. It preserves the central fibre
pointwise and conjugates the fibre dynamics simultaneously. -/
theorem exists_homeomorph_juliaGraphOver (hc : c ∉ frontier mandelbrotSet)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ r > 0, closedBall c r ⊆ (frontier mandelbrotSet)ᶜ ∧
      ∃ e : (closedBall c r × juliaSet c) ≃ₜ juliaGraphOver (closedBall c r),
        ∀ b x, (e (b, x)).val.1 = b.val ∧
          (b.val = c → (e (b, x)).val.2 = x.val) ∧
          (e (b, juliaMap c x)).val.2 = quadraticMap b.val (e (b, x)).val.2 ∧
          dist x.val (e (b, x)).val.2 < ε := by
  obtain ⟨δ, hd, hm⟩ := (isExpandingQuadratic_iff_notMem_frontier.mpr hc).exists_eventually_matching
    (continuousAt_juliaSets_of_notMem_frontier hc).1 hε
  have hn : (frontier mandelbrotSet)ᶜ ∈ 𝓝 c := isClosed_frontier.isOpen_compl.mem_nhds hc
  obtain ⟨r, hr, hs⟩ := nhds_basis_closedBall.mem_iff.mp (inter_mem hn hm)
  have ht : closedBall c r ⊆ (frontier mandelbrotSet)ᶜ := hs.trans inter_subset_left
  have hK : ContinuousOn quadraticJuliaCompact (closedBall c r) :=
    fun b hb ↦ (continuousAt_juliaSets_of_notMem_frontier (ht hb)).1.continuousWithinAt
  obtain ⟨e, he⟩ := exists_homeomorph_graph_of_uniqueOrbitMatching (a := c) (δ := δ)
    (isCompact_closedBall _ _) continuous_uncurry_quadraticMap hK (fun _ hb ↦ (hs hb).2)
  have hy (b : closedBall c r) (x : juliaSet c) :
      (e (b, x)).val.2 ∈ juliaSet b.val ∧
      CloseOrbits (quadraticMap c) (quadraticMap b.val) δ x.val (e (b, x)).val.2 := by
    rw [← (he (b, x)).1]
    exact ⟨(e (b, x)).property.2, (he (b, x)).2⟩
  refine ⟨r, hr, ht, e, ?_⟩
  intro b x
  have hb : UniqueOrbitMatching (quadraticMap c) (quadraticMap b.val)
      (juliaSet c) (juliaSet b.val) δ := (hs b.property).2
  refine ⟨(he (b, x)).1, ?_, ?_, ((hy b x).2 0).trans_lt hd.2⟩
  · intro hbc
    refine (hb.1 _ x.property).unique (hy b x) ?_
    rw [hbc]
    exact ⟨x.property, fun n ↦ (dist_self _).trans_le hd.1.le⟩
  · exact hb.map_eq (mapsTo_quadraticMap_juliaSet c) (mapsTo_quadraticMap_juliaSet b.val)
      x.property (hy b x).1 (hy b (juliaMap c x)).1 (hy b x).2 (hy b (juliaMap c x)).2

end TopologyByExample
