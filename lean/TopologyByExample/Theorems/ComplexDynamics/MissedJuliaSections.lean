/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.HolomorphicJuliaSections
public import TopologyByExample.Theorems.ComplexDynamics.HolomorphicCycles
import TopologyByExample.Theorems.ComplexDynamics.JuliaBackwardTopology
import TopologyByExample.Theorems.FiniteOrbits
import TopologyByExample.Theorems.ComponentAccumulation

/-!
# Moving targets avoiding a marked orbit

At each parameter we can choose two different preperiodic
holomorphic sections over any given open part of the Julia set,
neither met by a prescribed orbit at that parameter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Function Set Filter Topology

namespace TopologyByExample

variable {c : ℂ} {V : Set ℂ}

/-- The finite orbits in any open part of a Julia set admit
two kinds of avoidance. We can avoid a finite exceptional set
and the entire forward orbit of a marked point at the same time. -/
theorem exists_julia_section_avoiding_orbit (z : ℂ) (hv : IsOpen V)
    (hn : (juliaSet c ∩ V).Nonempty) {S : Set ℂ} (hs : S.Finite) :
    ∃ U ∈ 𝓝 c, ∃ (s : ℂ → ℂ) (n : ℕ), DifferentiableOn ℂ s U ∧ s c ∉ S ∧
      s c ∉ range (fun j : ℕ ↦ (quadraticMap c)^[j] z) ∧
      ∀ b ∈ U, s b ∈ juliaSet b ∩ V ∧
        IsPeriodicPt (quadraticMap b) 2 ((quadraticMap b)^[n] (s b)) ∧
        1 < ‖deriv ((quadraticMap b)^[2]) ((quadraticMap b)^[n] (s b))‖ := by
  obtain ⟨x, hx, hxv⟩ := hn
  have hi := infinite_inter_of_mem_derivedSet
    ((perfect_juliaSet c).preperfect x hx) (hv.mem_nhds hxv)
  let O := range (fun j : ℕ ↦ (quadraticMap c)^[j] z)
  obtain ⟨D, hd, hsd, ho⟩ : ∃ D : Set ℂ, D.Finite ∧ S ⊆ D ∧ (O.Finite → O ⊆ D) := by
    by_cases h : O.Finite
    · exact ⟨S ∪ O, hs.union h, subset_union_left, fun _ ↦ subset_union_right⟩
    exact ⟨S, hs, Subset.rfl, fun hf ↦ (h hf).elim⟩
  have hne : (juliaSet c ∩ (V ∩ Dᶜ)).Nonempty := by
    by_contra h
    exact hi (hd.subset fun y hy ↦ Classical.byContradiction fun hy' ↦
      h ⟨y, hy.1, hy.2, hy'⟩)
  obtain ⟨U, hu, s, n, he, h⟩ :=
    exists_holomorphic_julia_section (hv.inter hd.isClosed.isOpen_compl) hne
  have h₀ := h c (mem_of_mem_nhds hu)
  have hsc : s c ∉ D := h₀.1.2.2
  refine ⟨interior U, interior_mem_nhds.mpr hu, s, n, he.mono interior_subset,
    fun h' ↦ hsc (hsd h'), ?_, fun b hb ↦ ?_⟩
  case refine_2 =>
    obtain ⟨⟨hj, hv', -⟩, ht⟩ := h b (interior_subset hb)
    refine ⟨⟨hj, hv'⟩, ht, one_lt_norm_deriv_of_holomorphic_periodic_julia
      (mem_interior_iff_mem_nhds.mp hb) (differentiableOn_iterate_quadraticSection he n)
      two_pos (fun d hd ↦ ?_)⟩
    exact ⟨(iterate_quadraticMap_mem_juliaSet_iff n).mpr (h d hd).1.1, (h d hd).2⟩
  rintro ⟨j, hj⟩
  apply hsc
  refine ho ?_ ⟨j, hj⟩
  refine finite_range_iterate_of_periodic (m := n + j) (p := 2) two_pos ?_
  change (quadraticMap c)^[j] z = s c at hj
  rw [iterate_add_apply, hj]
  exact h₀.2

/-- Two holomorphic targets in a prescribed open set, distinct
on a common neighbourhood, with both values at the centre
missed by the full marked orbit there. -/
theorem exists_pair_julia_sections_avoiding_orbit (z : ℂ) (hv : IsOpen V)
    (hn : (juliaSet c ∩ V).Nonempty) :
    ∃ U ∈ 𝓝 c, ∃ a b : ℂ → ℂ, DifferentiableOn ℂ a U ∧ DifferentiableOn ℂ b U ∧
      (∀ d ∈ U, b d ≠ a d) ∧
      (∀ j : ℕ, (quadraticMap c)^[j] z ≠ a c ∧ (quadraticMap c)^[j] z ≠ b c) ∧
      ∀ d ∈ U, ∀ y ∈ ({a d, b d} : Set ℂ), y ∈ juliaSet d ∩ V ∧
        ∃ n, IsPeriodicPt (quadraticMap d) 2 ((quadraticMap d)^[n] y) ∧
          1 < ‖deriv ((quadraticMap d)^[2]) ((quadraticMap d)^[n] y)‖ := by
  obtain ⟨U, hu, a, k, ha, -, hma, hea⟩ :=
    exists_julia_section_avoiding_orbit z hv hn finite_empty
  obtain ⟨W, hw, b, l, hb, hne, hmb, heb⟩ :=
    exists_julia_section_avoiding_orbit z hv hn (finite_singleton (a c))
  have hdiff := ((hb.continuousOn.continuousAt hw).ne_iff_eventually_ne
    (ha.continuousOn.continuousAt hu)).mp (show b c ≠ a c from hne)
  refine ⟨_, inter_mem (inter_mem hu hw) hdiff, a, b,
    ha.mono (fun _ h ↦ h.1.1), hb.mono (fun _ h ↦ h.1.2), fun _ h ↦ h.2,
    fun j ↦ ⟨fun e ↦ hma ⟨j, e⟩, fun e ↦ hmb ⟨j, e⟩⟩, ?_⟩
  rintro d hd y (rfl | h)
  · exact ⟨(hea d hd.1.1).1, k, (hea d hd.1.1).2⟩
  obtain rfl : y = b d := h
  exact ⟨(heb d hd.1.2).1, l, (heb d hd.1.2).2⟩

end TopologyByExample
