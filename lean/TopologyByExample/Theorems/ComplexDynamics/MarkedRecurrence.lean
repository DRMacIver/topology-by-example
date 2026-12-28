/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.MarkedGeneric
public import TopologyByExample.Theorems.PerfectOrbitClosure
import TopologyByExample.Theorems.ComplexDynamics.JuliaBackwardTopology
import TopologyByExample.Theorems.FiniteOrbits

/-!
# Recurrence of a generic marked orbit

Density in the perfect Julia set guarantees dense tails, recurrence,
and no repetitions. We also identify the topology of the countable
approximating landing set at any nonempty marked boundary.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Function Set Filter Topology

namespace TopologyByExample

variable {g : ℂ → ℂ} {c z : ℂ}

/-- For nonempty marked boundary, the parameters landing on
short repelling cycles form a copy of the rationals. -/
theorem homeomorph_rat_quadraticShortLanding (hg : Differentiable ℂ g)
    (hn : (frontier (quadraticSectionLocus g)).Nonempty) :
    Nonempty (quadraticShortLanding g ≃ₜ ℚ) := by
  rw [← closure_quadraticShortLanding hg, closure_nonempty_iff] at hn
  exact nonempty_homeomorph_rat_of_perfect_closure hn (countable_quadraticShortLanding hg)
    (by rw [closure_quadraticShortLanding hg]; exact perfect_frontier_quadraticSectionLocus hg)

/-- No dense Julia orbit repeats. -/
theorem injective_quadraticOrbit_of_dense
    (h : closure (range fun n : ℕ ↦ (quadraticMap c)^[n] z) = juliaSet c) :
    Injective (fun n : ℕ ↦ (quadraticMap c)^[n] z) := by
  by_contra hn
  have hs := finite_range_iterate_iff.mpr hn
  have hz : z ∈ juliaSet c := h ▸ subset_closure (mem_range_self 0)
  have hi := infinite_inter_of_mem_derivedSet ((perfect_juliaSet c).preperfect z hz)
    (univ_mem : univ ∈ 𝓝 z)
  rw [inter_univ, ← h, hs.isClosed.closure_eq] at hi
  exact hi hs

/-- The Julia set is generically the omega limit of the marked
point on the frontier of its boundedness locus. -/
theorem residual_omegaLimit_quadraticSection (hg : Differentiable ℂ g) :
    ∀ᶠ b : frontier (quadraticSectionLocus g) in residual _,
      omegaLimit atTop (fun n : ℕ ↦ (quadraticMap b)^[n]) {g b} = juliaSet b := by
  filter_upwards [residual_dense_quadraticSection hg] with b h
  exact omegaLimit_eq_of_perfect_closure (perfect_juliaSet b) h

/-- Generically the marked point returns arbitrarily close to
itself at arbitrarily late times but never repeats. -/
theorem residual_recurrent_injective_quadraticSection (hg : Differentiable ℂ g) :
    ∀ᶠ b : frontier (quadraticSectionLocus g) in residual _,
      Injective (fun n : ℕ ↦ (quadraticMap b)^[n] (g b)) ∧
        MapClusterPt (g b) atTop (fun n : ℕ ↦ (quadraticMap b)^[n] (g b)) := by
  filter_upwards [residual_dense_quadraticSection hg, residual_omegaLimit_quadraticSection hg,
    residual_quadraticSection_mem_juliaSet hg] with b h ho hj
  exact ⟨injective_quadraticOrbit_of_dense h, (mem_omegaLimit_singleton_iff_mapClusterPt
    atTop (fun n : ℕ ↦ (quadraticMap b)^[n]) (g b) (g b)).mp (ho.symm ▸ hj)⟩

end TopologyByExample
