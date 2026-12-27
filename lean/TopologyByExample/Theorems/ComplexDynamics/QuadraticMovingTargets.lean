/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticFixedLanding
public import TopologyByExample.Theorems.ComplexDynamics.QuadraticMovingPreimages
import TopologyByExample.Theorems.ComplexDynamics.HolomorphicBackward
import TopologyByExample.Theorems.ComplexDynamics.PlaneSchottky
import TopologyByExample.Theorems.ComplexDynamics.QuadraticBackwardOrbits
import TopologyByExample.Theorems.ComplexDynamics.QuadraticLifts

/-!
# Holomorphic targets visiting prescribed parts of the dynamical plane

Near a nonzero parameter whose critical orbit does not land on a
fixed point, all finite preimages of a fixed point avoid the critical
point. With the cusp excluded we can thus choose two opposite
holomorphic targets whose next iterate belongs to a prescribed
neighbourhood of a Julia point and whose later iterates are fixed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology

namespace TopologyByExample

variable {c w : ℂ} {n : ℕ}

/-- If the critical orbit does not land on a fixed point, neither
can any orbit passing through the critical point. -/
theorem iterate_ne_zero_of_eventually_fixed (hc : c ≠ 0) (hn : c ∉ quadraticFixedLanding)
    (hw : IsFixedPt (quadraticMap c) ((quadraticMap c)^[n] w))
    (i : ℕ) (hi : i ≤ n) : (quadraticMap c)^[i] w ≠ 0 := by
  intro he
  apply hn
  refine ⟨hc, n - i, ?_⟩
  rw [← he, ← iterate_add_apply, Nat.sub_add_cancel hi]
  exact hw

/-- The targets can be chosen to land in an arbitrary neighbourhood
of an arbitrary Julia point after one step. Every parameter in the
chosen neighbourhood at which the critical orbit hits either target
has a strictly preperiodic critical orbit ending at a fixed point. -/
theorem exists_quadratic_fixed_targets_near (hc : c ≠ 0) (hq : c ≠ 1 / 4)
    (hn : c ∉ quadraticFixedLanding) {x : ℂ} (hx : x ∈ juliaSet c)
    {W : Set ℂ} (hw : W ∈ 𝓝 x) :
    ∃ U ∈ 𝓝 c, ∃ h : ℂ → ℂ, DifferentiableOn ℂ h U ∧ ∀ b ∈ U, -h b ≠ h b ∧
      ∀ i : ℕ, (quadraticMap b)^[i] 0 = h b ∨ (quadraticMap b)^[i] 0 = -h b →
        b ∈ quadraticFixedLanding ∧ (quadraticMap b)^[i + 1] 0 ∈ W := by
  obtain ⟨A, ha, g, hg, hfix⟩ := exists_quadratic_fixed_targets hc hq
  have hback : x ∈ closure (backwardSaturation (quadraticMap c) {g c}) :=
    frontier_subset_closure_backwardSaturation plane_schottky (differentiable_quadraticMap c)
      (isCompact_filledJuliaSet c).isClosed
      (nontrivial_backwardSaturation_singleton_iff.mpr (Or.inl hc)) hx
  obtain ⟨D, hD, ho, hxd⟩ := mem_nhds_iff.mp hw
  obtain ⟨y, hy, hy'⟩ := mem_closure_iff.mp hback D ho hxd
  obtain ⟨n, hny⟩ := mem_backwardSaturation.mp hy'
  obtain ⟨z, hz⟩ := surjective_quadraticMap c y
  have he : (quadraticMap c)^[n + 1] z = g c := by rw [iterate_succ_apply, hz]; exact hny
  have hne := iterate_ne_zero_of_eventually_fixed hc hn
    (he.symm ▸ (hfix c (mem_of_mem_nhds ha)).2.1 :
      IsFixedPt (quadraticMap c) ((quadraticMap c)^[n + 1] z))
  obtain ⟨V, hv, hs, h, hd, h₀, h₁⟩ := exists_moving_quadratic_preimage_iterate
    (p := id) ha differentiableOn_id hg (fun i hi ↦ hne i hi.le) he
  have hcont : ContinuousAt (fun b ↦ quadraticMap b (h b)) c :=
    ((hd.continuousOn.continuousAt hv).pow 2).add continuousAt_id
  have hW : W ∈ 𝓝 (quadraticMap c (h c)) := by
    rw [h₀, hz]
    exact mem_of_superset (ho.mem_nhds hy) hD
  have hmem : h c ≠ 0 := by rw [h₀]; exact hne 0 (Nat.zero_le _)
  have hu := (hd.continuousOn.continuousAt hv).preimage_mem_nhds
    (isOpen_compl_singleton.mem_nhds hmem)
  refine ⟨_, inter_mem hv (inter_mem hu (hcont.preimage_mem_nhds hW)), h,
    hd.mono inter_subset_left, ?_⟩
  intro b hb
  refine ⟨fun he ↦ hb.2.1 (CharZero.neg_eq_self_iff.mp he), ?_⟩
  intro i hi
  have heq : (quadraticMap b)^[i + 1] 0 = quadraticMap b (h b) := by
    rw [iterate_succ_apply']
    rcases hi with hi | hi
    · rw [hi]
    · rw [hi]
      exact congrArg (· + b) (neg_sq _)
  refine ⟨⟨(hfix b (hs hb.1)).1, n + (i + 1), ?_⟩, heq.symm ▸ hb.2.2⟩
  have ht : (quadraticMap b)^[n.succ] (h b) = g b := h₁ b hb.1
  rw [iterate_add_apply, heq, ← iterate_succ_apply, ht]
  exact (hfix b (hs hb.1)).2.1

end TopologyByExample
