/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.RegularJuliaTargets
public import TopologyByExample.Theorems.ComplexDynamics.JuliaSections
import TopologyByExample.Theorems.ComplexDynamics.JuliaBackwardDensity
import TopologyByExample.Theorems.ComplexDynamics.QuadraticMovingPreimages
import TopologyByExample.Theorems.ComplexDynamics.QuadraticLifts
import TopologyByExample.Theorems.OrbitPredecessors

/-!
# Holomorphic sections dense in each Julia set

Start with the negative of a moving periodic Julia point.
It is nonperiodic and has two distinct predecessors. At least
one of them is missed by the critical orbit. Every branch of
its backward orbit then gives a local holomorphic section, even
at parameters of bifurcation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology Function

namespace TopologyByExample

variable {c z : ℂ}

/-- The negative of a nonzero periodic point cannot itself be
periodic, since the map is injective on periodic points. -/
theorem neg_notMem_periodicPts_quadraticMap {p : ℕ} (hp : 0 < p)
    (hz : IsPeriodicPt (quadraticMap c) p z) (hne : -z ≠ z) :
    -z ∉ periodicPts (quadraticMap c) := by
  rintro ⟨n, hn, h⟩
  exact hne (h.eq_of_apply_eq hz hn hp (congrArg (· + c) (neg_sq z)))

/-- Each parameter admits a holomorphic Julia section missed by
the critical orbit at the given parameter. Two iterates of the
section land on a cycle of period at most two. -/
theorem exists_moving_julia_target_missed (c : ℂ) :
    ∃ U ∈ 𝓝 c, ∃ h : ℂ → ℂ, DifferentiableOn ℂ h U ∧
      h c ∉ range (fun i : ℕ ↦ (quadraticMap c)^[i] 0) ∧
      ∀ b ∈ U, h b ∈ juliaSet b ∧
        IsPeriodicPt (quadraticMap b) 2 ((quadraticMap b)^[2] (h b)) := by
  obtain ⟨p, hp, W, hw, g, hg, hr, hn, he⟩ := exists_regular_periodic_julia_target c
  have hpos : 0 < p := by rcases hp with rfl | rfl <;> decide
  have hnp := neg_notMem_periodicPts_quadraticMap hpos (he c (mem_of_mem_nhds hw)).1 hn
  have hpre : ((quadraticMap c) ⁻¹' {-g c}).Nontrivial := by
    obtain ⟨x, hx⟩ := surjective_quadraticMap c (-g c)
    refine ⟨-x, (congrArg (· + c) (neg_sq x)).trans hx, x, hx, fun h ↦ hr ?_⟩
    rw [CharZero.neg_eq_self_iff.mp h] at hx
    simpa [quadraticMap, MLC.f] using hx.symm
  obtain ⟨w, hw', hmiss⟩ := exists_preimage_notMem_orbit 0 hnp hpre
  have hne : w ≠ 0 := fun h ↦ hmiss ⟨0, h.symm⟩
  obtain ⟨V, hv, hs, h, hh, h₀, heq⟩ :=
    exists_moving_quadratic_preimage (p := id) hw differentiableOn_id hg.neg hne hw'
  refine ⟨V, hv, h, hh, h₀.symm ▸ hmiss, fun b hb ↦ ?_⟩
  have hi : (quadraticMap b)^[2] (h b) = quadraticMap b (g b) := by
    change quadraticMap b (quadraticMap b (h b)) = _
    rw [show quadraticMap b (h b) = -g b from heq _ hb]
    exact congrArg (· + b) (neg_sq _)
  obtain ⟨hper, hj⟩ := he _ (hs hb)
  constructor
  · rw [← iterate_quadraticMap_mem_juliaSet_iff 2, hi, quadraticMap_mem_juliaSet_iff]
    exact hj
  · rw [hi]
    apply IsPeriodicPt.apply
    rcases hp with rfl | rfl
    · exact hper.trans_dvd (one_dvd _)
    · exact hper

/-- Branches of arbitrary depth through a target missed by the
critical orbit are regular. -/
theorem iterate_ne_zero_of_missed_target {t : ℂ} {n : ℕ}
    (hm : t ∉ range (fun i : ℕ ↦ (quadraticMap c)^[i] 0))
    (he : (quadraticMap c)^[n] z = t) (i : ℕ) (hi : i ≤ n) :
    (quadraticMap c)^[i] z ≠ 0 := by
  intro h
  refine hm ⟨n - i, ?_⟩
  change (quadraticMap c)^[n - i] 0 = t
  rw [← h, ← iterate_add_apply, Nat.sub_add_cancel hi, he]

/-- Every open part of every quadratic Julia set contains a point
admitting a holomorphic continuation over a parameter neighbourhood
inside the Julia graph. The whole section is eventually periodic
of period dividing two, with a common bound on the preperiod. -/
theorem exists_holomorphic_julia_section {V : Set ℂ} (hv : IsOpen V)
    (hn : (juliaSet c ∩ V).Nonempty) :
    ∃ U ∈ 𝓝 c, ∃ (s : ℂ → ℂ) (n : ℕ), DifferentiableOn ℂ s U ∧ ∀ b ∈ U,
      s b ∈ juliaSet b ∩ V ∧ IsPeriodicPt (quadraticMap b) 2 ((quadraticMap b)^[n] (s b)) := by
  obtain ⟨W, hw, h, hh, hm, he⟩ := exists_moving_julia_target_missed c
  obtain ⟨y, hy, hy'⟩ := hn
  rw [← closure_backwardSaturation_eq_juliaSet (he c (mem_of_mem_nhds hw)).1] at hy
  obtain ⟨x, hx, hx'⟩ := mem_closure_iff.mp hy V hv hy'
  obtain ⟨n, hnx⟩ := mem_backwardSaturation.mp hx'
  have hn' : (quadraticMap c)^[n] x = h c := hnx
  obtain ⟨A, ha, hs, s, hd, h₀, heq⟩ :=
    exists_moving_quadratic_preimage_iterate (p := id) hw differentiableOn_id hh
      (fun i hi ↦ iterate_ne_zero_of_missed_target hm hn' i hi.le) hn'
  have hv' := (hd.continuousOn.continuousAt ha).preimage_mem_nhds
    (hv.mem_nhds (show s c ∈ V from h₀.symm ▸ hx))
  refine ⟨_, inter_mem ha hv', s, 2 + n, hd.mono inter_subset_left, fun b hb ↦ ?_⟩
  have he' : (quadraticMap b)^[n] (s b) = h b := heq _ hb.1
  rw [iterate_add_apply, he']
  refine ⟨⟨?_, hb.2⟩, (he _ (hs hb.1)).2⟩
  rw [← iterate_quadraticMap_mem_juliaSet_iff n, he']
  exact (he _ (hs hb.1)).1

end TopologyByExample
