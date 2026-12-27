/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.MarkedFrontier
import TopologyByExample.Theorems.ComplexDynamics.QuadraticJulia
import TopologyByExample.Theorems.FiniteOrbits
import TopologyByExample.Theorems.ComplexDynamics.RealJuliaFixedPoints

/-!
# Short repelling returns on a marked boundary

The full frontier of the parameter locus of any entire marking
is the perfect closure of a countable set. The mark eventually
lands on a repelling fixed point or a repelling two-cycle at every
parameter in this countable set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology

namespace TopologyByExample

/-- Parameters where a marked orbit reaches a repelling cycle
of period dividing two. -/
def quadraticShortLanding (g : ℂ → ℂ) : Set ℂ :=
  {c | ∃ n, IsPeriodicPt (quadraticMap c) 2 ((quadraticMap c)^[n] (g c)) ∧
    1 < ‖deriv ((quadraticMap c)^[2]) ((quadraticMap c)^[n] (g c))‖}

variable {c : ℂ} {g : ℂ → ℂ} {V U : Set ℂ}

/-- Short repelling returns give marked Julia points. -/
theorem mem_juliaSet_of_mem_quadraticShortLanding (hc : c ∈ quadraticShortLanding g) :
    g c ∈ juliaSet c := by
  obtain ⟨n, ht, hd⟩ := hc
  exact (iterate_quadraticMap_mem_juliaSet_iff n).mp
    (mem_juliaSet_of_repelling_periodic two_pos ht hd)

/-- The short landing set is countable for any entire marking. -/
theorem countable_quadraticShortLanding (hg : Differentiable ℂ g) :
    (quadraticShortLanding g).Countable := by
  refine (countable_finite_orbits_quadraticSection hg).mono ?_
  rintro b ⟨n, ht, -⟩
  exact finite_range_iterate_of_periodic two_pos ht

/-- Every short repelling landing parameter is a boundary parameter. -/
theorem quadraticShortLanding_subset_frontier (hg : Differentiable ℂ g) :
    quadraticShortLanding g ⊆ frontier (quadraticSectionLocus g) := by
  rintro b ⟨n, ht, hd⟩
  exact mem_frontier_quadraticSectionLocus_of_repelling hg two_pos ht hd

/-- Every boundary point is a limit of distinct short landing
parameters, even with a late visit to a specified Julia neighbourhood. -/
theorem exists_nearby_quadraticShortLanding (hg : Differentiable ℂ g)
    (hc : c ∈ frontier (quadraticSectionLocus g)) (hu : U ∈ 𝓝 c)
    (hv : IsOpen V) (hj : (juliaSet c ∩ V).Nonempty) (N : ℕ) :
    ∃ b ∈ U, b ≠ c ∧ b ∈ quadraticShortLanding g ∧
      ∃ j ≥ N, (quadraticMap b)^[j] (g b) ∈ V := by
  obtain ⟨b, hb, hn, -, hV, h⟩ := exists_late_quadraticSection_visit hu hg.differentiableOn
    ((isClosed_quadraticSectionLocus hg.continuous).frontier_subset hc) hc hv hj N
  exact ⟨b, hb, hn, h, hV⟩

/-- The short landing parameters accumulate at every marked frontier point. -/
theorem exists_nearby_quadraticShortLanding_ne (hg : Differentiable ℂ g)
    (hc : c ∈ frontier (quadraticSectionLocus g)) (hu : U ∈ 𝓝 c) :
    ∃ b ∈ U, b ∈ quadraticShortLanding g ∧ b ≠ c := by
  obtain ⟨b, hb, hn, hr, -⟩ := exists_nearby_quadraticShortLanding hg hc hu isOpen_univ
    ((nontrivial_juliaSet c).nonempty.mono (subset_inter Subset.rfl (subset_univ _))) 0
  exact ⟨b, hb, hr, hn⟩

/-- No frontier of an entire marking has an isolated point. -/
theorem perfect_frontier_quadraticSectionLocus (hg : Differentiable ℂ g) :
    Perfect (frontier (quadraticSectionLocus g)) := by
  refine ⟨isClosed_frontier, preperfect_iff_nhds.mpr fun b hb V hv ↦ ?_⟩
  obtain ⟨a, ha, hr, hn⟩ := exists_nearby_quadraticShortLanding_ne hg hb hv
  exact ⟨a, ⟨ha, quadraticShortLanding_subset_frontier hg hr⟩, hn⟩

/-- Characterisation of the marked frontier by short repelling landings. -/
theorem closure_quadraticShortLanding (hg : Differentiable ℂ g) :
    closure (quadraticShortLanding g) = frontier (quadraticSectionLocus g) := by
  refine (closure_minimal (quadraticShortLanding_subset_frontier hg) isClosed_frontier).antisymm
    fun b hb ↦ mem_closure_iff_nhds.mpr fun V hv ↦ ?_
  obtain ⟨a, ha, hr, -⟩ := exists_nearby_quadraticShortLanding_ne hg hb hv
  exact ⟨a, ha, hr⟩

end TopologyByExample
