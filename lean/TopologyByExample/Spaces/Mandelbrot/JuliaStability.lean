/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.JuliaConjugacy
public import TopologyByExample.Spaces.Mandelbrot.JuliaContinuity
import TopologyByExample.Theorems.ComplexDynamics.QuadraticCantor

/-!
# The Mandelbrot boundary as the bifurcation locus

Off the boundary the dynamics on the Julia sets are locally
constant up to topological conjugacy. On a connected parameter
set disjoint from the boundary all these systems are conjugate.
At boundary parameters even the homeomorphism type of the Julia
set is unstable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Filter Function Set Topology

namespace TopologyByExample

variable {c d : ℂ}

/-- Uniformly small conjugacies exist off the boundary. -/
theorem eventually_exists_conjugacy_juliaMap (hc : c ∉ frontier mandelbrotSet)
    {ε : ℝ} (hε : 0 < ε) :
    ∀ᶠ b in 𝓝 c, ∃ e : juliaSet c ≃ₜ juliaSet b, Semiconj e (juliaMap c) (juliaMap b) ∧
      ∀ x, ∀ n : ℕ, dist ((quadraticMap c)^[n] x.val) ((quadraticMap b)^[n] (e x).val) < ε :=
  (isExpandingQuadratic_iff_notMem_frontier.mpr hc).eventually_exists_conjugacy
    (continuousAt_juliaSets_of_notMem_frontier hc).1 hε

/-- Stability of the underlying homeomorphism type characterises
the complement of the Mandelbrot boundary. -/
theorem eventually_homeomorph_juliaSet_iff :
    (∀ᶠ b in 𝓝 c, Nonempty (juliaSet c ≃ₜ juliaSet b)) ↔ c ∉ frontier mandelbrotSet := by
  constructor
  · intro h hc
    have hm := isCompact_mandelbrotSet.isClosed.frontier_subset hc
    have := isConnected_iff_connectedSpace.mp (isConnected_juliaSet_of_mem hm)
    apply hc.2
    apply mem_interior_iff_mem_nhds.mpr
    filter_upwards [h] with b hb
    obtain ⟨e⟩ := hb
    exact isConnected_juliaSet_iff.mp (isConnected_iff_connectedSpace.mpr
      (e.surjective.connectedSpace e.continuous))
  · intro h
    filter_upwards [eventually_exists_conjugacy_juliaMap h zero_lt_one] with b hb
    exact ⟨hb.choose⟩

/-- The bifurcation locus for the topological dynamics on the Julia
sets is exactly the Mandelbrot boundary. -/
theorem eventually_topologicallyConjugate_juliaMap_iff :
    (∀ᶠ b in 𝓝 c, TopologicallyConjugate (juliaMap c) (juliaMap b)) ↔
      c ∉ frontier mandelbrotSet := by
  constructor
  · intro h
    apply eventually_homeomorph_juliaSet_iff.mp
    exact h.mono fun _ hb ↦ hb.nonempty_homeomorph
  · intro h
    filter_upwards [eventually_exists_conjugacy_juliaMap h zero_lt_one] with b hb
    obtain ⟨e, he, -⟩ := hb
    exact ⟨e, he⟩

/-- Any two parameters in a connected set missing the boundary
have conjugate Julia dynamics. -/
theorem topologicallyConjugate_juliaMap_of_isPreconnected {A : Set ℂ}
    (ha : IsPreconnected A) (hs : A ⊆ (frontier mandelbrotSet)ᶜ)
    (hc : c ∈ A) (hd : d ∈ A) : TopologicallyConjugate (juliaMap c) (juliaMap d) :=
  TopologicallyConjugate.of_isPreconnected (F := juliaMap) ha
    (fun _ h ↦ (eventually_topologicallyConjugate_juliaMap_iff.mpr (hs h)).filter_mono
      nhdsWithin_le_nhds) hc hd

/-- Every component of the interior has a single topological
conjugacy class of Julia dynamics. -/
theorem topologicallyConjugate_juliaMap_of_mem_component (hc : c ∈ interior mandelbrotSet)
    (hd : d ∈ connectedComponentIn (interior mandelbrotSet) c) :
    TopologicallyConjugate (juliaMap c) (juliaMap d) :=
  topologicallyConjugate_juliaMap_of_isPreconnected isPreconnected_connectedComponentIn
    (fun _ h h' ↦ h'.2 (connectedComponentIn_subset _ _ h)) (mem_connectedComponentIn hc) hd

end TopologyByExample
