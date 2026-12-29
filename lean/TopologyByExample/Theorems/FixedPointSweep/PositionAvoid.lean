/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSweep.Position

/-!
# Preserving earlier disjointness during translation

It suffices to check a finite list of closed target rectangles over
one compact time interval. All the sweeps are constant beyond the
two ends, so the avoidance requirements extend to all times.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.FixedPointIndex.Sweep

variable {m : ℕ} {δ : ℝ} {P Q : Tiling m} {R S : Route m δ}
  {A B C D : Panel m} {x y : V m} {z w : E m}

theorem Route.clip_time (R : Route m δ) (z : E m) :
    (R.e (z.1, clip z.2)).1 = (R.e z).1 := by
  obtain ⟨a, ha, hl, hr⟩ := R.ends
  obtain ⟨x, t⟩ := z
  change (R.e (x, clip t)).1 = (R.e (x, t)).1
  rcases le_or_gt t 0 with h | h
  · rw [hl x t (h.trans ha.le), show clip t = 0 from
      max_eq_left ((min_le_right _ _).trans h)]
  rcases le_or_gt t 1 with h' | h'
  · rw [clip_eq ⟨h.le, h'⟩]
  rw [hr x t ((sub_le_self 1 ha.le).trans h'.le)]
  rw [clip, min_eq_left h'.le, max_eq_right zero_le_one]

theorem preserve_pair (h : ∀ z, ¬Hit R P A B z) :
    ∀ᶠ v : V m in 𝓝 0, ∀ z : E m, z.1 ∈ P.dual A →
      shift v (R.e z).1 ∉ B.target := by
  have he : ∀ᶠ v : V m in 𝓝 0, ∀ z ∈ P.dual A ×ˢ Icc (0 : ℝ) 1,
      shift v (R.e z).1 ∉ B.target := by
    apply ((P.dual_compact A).prod isCompact_Icc).eventually_forall_of_forall_eventually
    intro z hz
    have hx : (R.e z).1 ∉ B.target := fun h' ↦ h _ (hit_iff.mpr ⟨hz.1, h'⟩)
    have hc : Continuous (fun p : V m × E m ↦ shift p.1 (R.e p.2).1) := by fun_prop
    exact hc.continuousAt.eventually (B.compact_target.isClosed.isOpen_compl.eventually_mem
      (show shift 0 (R.e z).1 ∉ B.target by rwa [shift_zero]))
  filter_upwards [he] with v hv
  intro z hz
  rw [← R.clip_time z]
  exact hv _ ⟨hz, clip_mem _⟩

theorem position_avoid (hm : 0 < m) (Q : Tiling m) {L : Set (Panel m × Panel m)}
    (hl : L.Finite) (h : Avoid R P L) :
    ∃ S : Route m δ, Positioned S P Q ∧ Avoid S P L := by
  let W := {v : V m | ∀ d ∈ L, ∀ z : E m, z.1 ∈ P.dual d.1 →
    shift v (R.e z).1 ∉ d.2.target}
  have hw : W ∈ 𝓝 0 :=
    (eventually_all_finite hl).mpr fun d hd ↦ preserve_pair (h d hd)
  obtain ⟨S, hp, v, hv, he⟩ := position_near R P Q hm hw
  refine ⟨S, hp, fun d hd z hz ↦ ?_⟩
  apply hv d hd (S.e.symm z) hz.1
  rw [← he, Homeomorph.apply_symm_apply]
  exact hz.2

end TopologyByExample.FixedPointIndex.Sweep
