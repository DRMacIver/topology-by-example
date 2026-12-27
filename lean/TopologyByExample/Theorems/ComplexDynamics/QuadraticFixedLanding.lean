/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticFiniteOrbits
import TopologyByExample.Theorems.FiniteOrbits
import TauCetiPlane.Analysis.Convex.SimplyConnected
import TauCetiPlane.Analysis.Complex.Conformal.SquareRoots

/-!
# Critical orbits landing at a fixed point

When a nonzero critical orbit reaches a fixed point, it cannot
return to the critical point. Away from the cusp, a choice of
fixed point can be continued holomorphically. It and its negative
give two targets localising this kind of orbit.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology Metric TauCeti

namespace TopologyByExample

/-- Parameters other than the centre zero for which the critical orbit
eventually reaches a fixed point. -/
def quadraticFixedLanding : Set ℂ :=
  {c | c ≠ 0 ∧ ∃ n : ℕ, IsFixedPt (quadraticMap c) ((quadraticMap c)^[n] 0)}

/-- A nonzero parameter for which the critical point reaches a fixed
point is strictly preperiodic. -/
theorem quadraticFixedLanding_subset_misiurewicz :
    quadraticFixedLanding ⊆ quadraticMisiurewiczSet := by
  rintro c ⟨hc, n, hn⟩
  refine ⟨finite_quadraticPostcriticalSet_iff.mpr (not_injective_iterate_iff.mpr
    ⟨n, 1, one_pos, hn⟩), fun h ↦ ?_⟩
  obtain ⟨p, hp, h⟩ := mem_quadraticCentres_iff.mpr h
  have h₁ : quadraticMap c 0 = 0 := (h.apply.iterate n).eq_of_apply_eq_same (h.iterate n) hp
    ((iterate_succ_apply (quadraticMap c) n 0).symm.trans
      ((iterate_succ_apply' (quadraticMap c) n 0).trans hn.eq))
  exact hc (by simpa [quadraticMap, MLC.f] using h₁)

variable {c z : ℂ}

/-- Hitting either of two opposite targets suffices. -/
theorem mem_quadraticFixedLanding_of_hit (hc : c ≠ 0) (hz : IsFixedPt (quadraticMap c) z)
    {n : ℕ} (h : (quadraticMap c)^[n] 0 = z ∨ (quadraticMap c)^[n] 0 = -z) :
    c ∈ quadraticFixedLanding := by
  have he : (quadraticMap c)^[n + 1] 0 = z := by
    rw [iterate_succ_apply']
    rcases h with h | h
    · rwa [h]
    · rw [h]
      simpa only [quadraticMap, MLC.f, neg_sq] using hz.eq
  exact ⟨hc, n + 1, he.symm ▸ hz⟩

/-- Away from the cusp and the origin we can locally choose a holomorphic
fixed point and its distinct negative. -/
theorem exists_quadratic_fixed_targets (hc : c ≠ 0) (hc' : c ≠ 1 / 4) :
    ∃ U ∈ 𝓝 c, ∃ a : ℂ → ℂ, DifferentiableOn ℂ a U ∧
      ∀ b ∈ U, b ≠ 0 ∧ IsFixedPt (quadraticMap b) (a b) ∧ -a b ≠ a b := by
  have hu : ({0}ᶜ ∩ {1 / 4}ᶜ : Set ℂ) ∈ 𝓝 c :=
    (isOpen_compl_singleton.inter isOpen_compl_singleton).mem_nhds ⟨hc, hc'⟩
  obtain ⟨r, hr, hs⟩ := Metric.mem_nhds_iff.mp hu
  have hsc := (convex_ball c r).isSimplyConnected ⟨_, mem_ball_self hr⟩
  have h0 : 0 ∉ (fun b : ℂ ↦ 1 / 4 - b) '' ball c r := by
    rintro ⟨b, hb, he⟩
    exact (hs hb).2 (sub_eq_zero.mp he).symm
  obtain ⟨g, hg, he⟩ := (hsc.hasHolomorphicSquareRoots isOpen_ball).exists_differentiableOn_sq_eq
    ((differentiable_const _).sub differentiable_id).differentiableOn h0
  refine ⟨ball c r, ball_mem_nhds _ hr, fun b ↦ g b + 1 / 2, hg.add_const _, fun b hb ↦ ?_⟩
  have hf : quadraticMap b (g b + 1 / 2) = g b + 1 / 2 := by
    have hsq : g b ^ 2 = 1 / 4 - b := he hb
    simp only [quadraticMap, MLC.f]
    linear_combination hsq
  refine ⟨(hs hb).1, hf, fun h ↦ ?_⟩
  rw [show g b + 1 / 2 = 0 from CharZero.neg_eq_self_iff.mp h] at hf
  exact (hs hb).1 (by simpa [quadraticMap, MLC.f] using hf)

end TopologyByExample
