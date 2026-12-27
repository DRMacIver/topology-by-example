/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Mandelbrot.JuliaGraphCharts
public import Mathlib.Topology.Connected.PathConnected
import TopologyByExample.Theorems.ComplexDynamics.RealJuliaPaths
import TopologyByExample.Theorems.ComplexDynamics.QuadraticExamples
import TopologyByExample.Theorems.ComplexDynamics.QuadraticComplements
import TopologyByExample.Theorems.ComplexDynamics.MandelbrotReal
import TopologyByExample.Theorems.MovingPaths
import Mathlib.Analysis.Normed.Module.Connected

/-!
# Connecting all exterior Julia fibres by one interval

Over the exterior each path component projects onto the entire
base. At the real ray we can connect each of these components
to the interval by following a sign code. Only the parameter
minus two needs to be added to the exterior.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Metric Topology

namespace TopologyByExample

/-- The part of the Julia graph over escaping parameters. -/
noncomputable def exteriorJuliaGraph : Set (ℂ × ℂ) :=
  quadraticJuliaGraph ∩ Prod.fst ⁻¹' mandelbrotSetᶜ

/-- Each exterior Julia point can be continued to any exterior
parameter along some path lying over the exterior. -/
theorem exists_joinedIn_exteriorJuliaGraph {a b z : ℂ}
    (ha : a ∉ mandelbrotSet) (hb : b ∉ mandelbrotSet) (hz : z ∈ juliaSet a) :
    ∃ w ∈ juliaSet b, JoinedIn exteriorJuliaGraph (a, z) (b, w) := by
  suffices ∃ w, (b, w) ∈ exteriorJuliaGraph ∧ JoinedIn exteriorJuliaGraph (a, z) (b, w) by
    obtain ⟨w, hw, hp⟩ := this
    exact ⟨w, hw.1, hp⟩
  refine exists_joinedIn_of_locally_movesFibres isConnected_compl_mandelbrotSet.isPreconnected
    ?_ ha hb ⟨hz, ha⟩
  intro p hp
  obtain ⟨r, hr, _, H, _, h, _⟩ := exists_movesFibres_of_notMem_frontier
    (fun hf ↦ hp (isCompact_mandelbrotSet.isClosed.frontier_subset hf))
  obtain ⟨s, hs, hu⟩ := isOpen_iff.mp isCompact_mandelbrotSet.isClosed.isOpen_compl p hp
  have ht := lt_min hr hs
  refine ⟨ball p (min r s), mem_nhdsWithin_of_mem_nhds (ball_mem_nhds _ ht),
    isPathConnected_ball ht, juliaSet p, H, ?_⟩
  refine (h.mono (ball_subset_ball (min_le_left r s))).congr ?_
  intro d hd w
  exact and_iff_left (hu (ball_subset_ball (min_le_right r s) hd))

/-- Adjoining just the interval fibre to the graph over the
exterior makes the resulting space path connected. -/
theorem isPathConnected_juliaGraph_insert_neg_two :
    IsPathConnected (quadraticJuliaGraph ∩ Prod.fst ⁻¹' insert (-2) mandelbrotSetᶜ) := by
  let R := quadraticJuliaGraph ∩ Prod.fst ⁻¹' insert (-2) mandelbrotSetᶜ
  have hi (w : ℂ) (hw : w ∈ juliaSet (-2)) : (-2, w) ∈ R := ⟨hw, mem_insert _ _⟩
  refine ⟨(-2, 0), hi _ (by simp [juliaSet_neg_two]), ?_⟩
  rintro ⟨b, z⟩ ⟨hz, hb⟩
  change z ∈ juliaSet b at hz
  change b ∈ insert (-2) mandelbrotSetᶜ at hb
  rcases hb with rfl | hb
  · exact joinedIn_juliaSet_neg_two hi hz
  have ha : ((-3 : ℝ) : ℂ) ∉ mandelbrotSet := by rw [ofReal_mem_mandelbrotSet_iff]; norm_num
  obtain ⟨w, hw, hp⟩ := exists_joinedIn_exteriorJuliaGraph hb ha hz
  have he : exteriorJuliaGraph ⊆ R := fun _ h ↦ ⟨h.1, Or.inr h.2⟩
  refine (joinedIn_juliaGraph_of_le_neg_two (by norm_num : (-3 : ℝ) ≤ -2) ?_ hw).trans
    (hp.symm.mono he)
  intro a h y hy
  refine ⟨hy, ?_⟩
  rcases h.2.eq_or_lt with rfl | hlt
  · exact Or.inl (by simp)
  · exact Or.inr fun hmem ↦ hlt.not_ge (ofReal_mem_mandelbrotSet_iff.mp hmem).1

end TopologyByExample
