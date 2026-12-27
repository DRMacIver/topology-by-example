/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticLifts
public import TopologyByExample.Theorems.ComplexDynamics.QuadraticMisiurewicz
import TauCetiPlane.Analysis.Convex.SimplyConnected

/-!
# Regular sheets over a postcritical point

An inverse branch through a noncritical orbit segment continues across
its target even if other sheets branch there. It suffices that there
are no other postcritical values in a simply connected domain.
For a finite postcritical set this gives one radius for all such
segments ending at a given target.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Metric Function TauCeti

namespace TopologyByExample

variable {c a : ℂ} {U : Set ℂ}

/-- Continue a specified regular inverse of an iterate through the
only possible postcritical value in a simply connected domain. -/
theorem exists_inverse_iterate_of_regular (ho : IsOpen U) (hs : IsSimplyConnected U)
    (ha : a ∈ U) (hU : ∀ z ∈ U, z ∈ quadraticPostcriticalSet c → z = a)
    {n : ℕ} {x : ℂ} (hx : (quadraticMap c)^[n] x = a)
    (h : ∀ j < n, (quadraticMap c)^[j] x ≠ 0) :
    ∃ g : ℂ → ℂ, DifferentiableOn ℂ g U ∧ LeftInvOn ((quadraticMap c)^[n]) g U ∧ g a = x := by
  induction n generalizing x with
  | zero => exact ⟨id, differentiableOn_id, fun _ _ ↦ rfl, hx.symm⟩
  | succ n ih =>
    rw [iterate_succ_apply] at hx
    obtain ⟨g, hg, hi, hga⟩ := ih hx fun j hj ↦ h (j + 1) (Nat.succ_lt_succ hj)
    have hn : 0 ∉ (fun z ↦ g z - c) '' U := by
      rintro ⟨z, hz, he⟩
      have hgc : g z = c := sub_eq_zero.mp he
      have hza := hU z hz ⟨n, (congrArg ((quadraticMap c)^[n]) hgc.symm).trans (hi hz)⟩
      rw [hza, hga] at hgc
      exact h 0 (Nat.succ_pos _) ((preimage_quadraticMap_self c ▸
        (show x ∈ quadraticMap c ⁻¹' {c} from hgc)) : x ∈ ({0} : Set ℂ))
    obtain ⟨k, hk, hsq⟩ := (hs.hasHolomorphicSquareRoots ho).exists_differentiableOn_sq_eq
      (hg.sub_const c) hn
    obtain ⟨f, hf, hfa, he⟩ := exists_quadratic_lift_of_sqrt ha hga hk (fun _ hz ↦ hsq hz)
    refine ⟨f, hf, fun z hz ↦ ?_, hfa⟩
    rw [iterate_succ_apply, he z hz]
    exact hi hz

/-- A disc that works simultaneously for all levels and regular sheets. -/
theorem exists_radius_inverse_iterate (hc : (quadraticPostcriticalSet c).Finite) (a : ℂ) :
    ∃ r > 0, ∀ n : ℕ, ∀ x : ℂ, (quadraticMap c)^[n] x = a →
      (∀ j < n, (quadraticMap c)^[j] x ≠ 0) →
      ∃ g : ℂ → ℂ, DifferentiableOn ℂ g (ball a r) ∧
        LeftInvOn ((quadraticMap c)^[n]) g (ball a r) ∧ g a = x := by
  have h : a ∈ (quadraticPostcriticalSet c \ {a})ᶜ := fun ha ↦ ha.2 rfl
  obtain ⟨r, hr, hs⟩ := Metric.mem_nhds_iff.mp (hc.sdiff.isClosed.isOpen_compl.mem_nhds h)
  refine ⟨r, hr, fun _ _ hx hh ↦ exists_inverse_iterate_of_regular isOpen_ball
    ((convex_ball a r).isSimplyConnected ⟨_, mem_ball_self hr⟩) (mem_ball_self hr)
    (fun _ hz hz' ↦ ?_) hx hh⟩
  exact Classical.byContradiction fun hn ↦ hs hz ⟨hz', hn⟩

end TopologyByExample
