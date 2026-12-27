/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Mandelbrot.JuliaMotion
public import TopologyByExample.Theorems.ComplexDynamics.JuliaAmbientConjugacy
import Mathlib.Topology.Connected.Clopen

/-!
# Ambient quasiconformal stability of quadratic Julia sets

Extend the local conjugacy by Słodkowski's theorem and use
Bers–Royden's bound on its dilatation. Quasiconformal conjugacy
on the Julia set then persists throughout a connected parameter
region disjoint from the Mandelbrot boundary.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Filter Function Metric Set Topology

namespace TopologyByExample

variable {c d : ℂ}

/-- Off the Mandelbrot boundary, a single holomorphic motion of the
whole plane carries both Julia sets and filled Julia sets to the nearby
ones. It conjugates the Julia dynamics and has quantitative distortion
control on the whole plane. -/
theorem exists_planeMotion_juliaSet (hc : c ∉ frontier mandelbrotSet) {ε : ℝ} (hε : 0 < ε) :
    ∃ r > 0, ball c r ⊆ (frontier mandelbrotSet)ᶜ ∧
      ∃ H, IsPlaneMotion (ball c r) c H ∧ ∀ b ∈ ball c r,
        IsAmbientJuliaConjugacy c b (H b) ∧ H b '' filledJuliaSet c = filledJuliaSet b ∧
        IsRingQuasiconformal ((1 + dist b c / r) / (1 - dist b c / r)) (H b) ∧
        ∀ z ∈ juliaSet c, dist z (H b z) < ε := by
  obtain ⟨r, hr, hu, m, hm, hs⟩ := exists_holomorphicMotion_juliaSet hc hε
  obtain ⟨H, hH, he⟩ := hm.exists_planeMotion
  refine ⟨r, hr, hu, H, hH, ?_⟩
  intro b hb
  obtain ⟨hj, hf, hd⟩ := hs b hb
  have ha : IsAmbientJuliaConjugacy c b (H b) := by
    constructor
    · rw [← hj]
      refine Subset.antisymm ?_ ?_
      · rintro _ ⟨z, hz, rfl⟩
        exact ⟨⟨z, hz⟩, (he b hb _).symm⟩
      · rintro _ ⟨z, rfl⟩
        exact ⟨z, z.property, he b hb z⟩
    · intro z hz
      let x : juliaSet c := ⟨z, hz⟩
      exact (he b hb (juliaMap c x)).trans
        ((hf x).trans (congrArg (quadraticMap b) (he b hb x).symm))
  refine ⟨ha, ha.image_filled, hH.isRingQuasiconformal hb, ?_⟩
  intro z hz
  exact (congrArg (dist z) (he b hb ⟨z, hz⟩)).trans_lt (hd ⟨z, hz⟩)

/-- A connected region avoiding the Mandelbrot boundary has one
ambient quasiconformal conjugacy class of Julia dynamics. -/
theorem quasiconformallyConjugateJulia_of_isPreconnected {A : Set ℂ}
    (ha : IsPreconnected A) (hs : A ⊆ (frontier mandelbrotSet)ᶜ)
    (hc : c ∈ A) (hd : d ∈ A) : QuasiconformallyConjugateJulia c d := by
  refine ha.induction₂ QuasiconformallyConjugateJulia ?_
    (fun _ _ _ _ _ _ h₁ h₂ ↦ h₁.trans h₂) (fun _ _ _ _ h ↦ h.symm) hc hd
  intro a h
  obtain ⟨r, hr, -, H, -, hH⟩ := exists_planeMotion_juliaSet (hs h) one_pos
  filter_upwards [mem_nhdsWithin_of_mem_nhds (ball_mem_nhds a hr)] with b hb
  exact ⟨_, H b, (hH b hb).2.2.1, (hH b hb).1⟩

/-- All parameters in one component of the interior have ambiently
quasiconformally conjugate Julia dynamics. -/
theorem quasiconformallyConjugateJulia_of_mem_component (hc : c ∈ interior mandelbrotSet)
    (hd : d ∈ connectedComponentIn (interior mandelbrotSet) c) :
    QuasiconformallyConjugateJulia c d :=
  quasiconformallyConjugateJulia_of_isPreconnected isPreconnected_connectedComponentIn
    (fun _ h h' ↦ h'.2 (connectedComponentIn_subset _ _ h)) (mem_connectedComponentIn hc) hd

/-- The same holds throughout the entire escape locus. -/
theorem quasiconformallyConjugateJulia_of_escape (hc : c ∉ mandelbrotSet)
    (hd : d ∉ mandelbrotSet) : QuasiconformallyConjugateJulia c d :=
  quasiconformallyConjugateJulia_of_isPreconnected isConnected_compl_mandelbrotSet.isPreconnected
    (compl_subset_compl.mpr isCompact_mandelbrotSet.isClosed.frontier_subset) hc hd

end TopologyByExample
