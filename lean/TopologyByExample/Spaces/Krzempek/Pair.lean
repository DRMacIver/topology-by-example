/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Krzempek.Signal
import Mathlib.Tactic.Ring

/-!
# Two-point signal fibres

Fix the thread and change the displayed block to its twin at an interior
row point. Over the ends exchange the ends and reflect the entire thread.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.Krzempek

open unitInterval

/-- The two distinct points form an entire signal fibre. -/
def IsPair (z w : Space) : Prop := w ≠ z ∧ ∀ u, signal u = signal z ↔ u = z ∨ u = w

theorem IsPair.symm {z w : Space} (h : IsPair z w) : IsPair w z := by
  have he := (h.2 w).mpr (.inr rfl)
  exact ⟨h.1.symm, fun u ↦ by rw [he, h.2, or_comm]⟩

theorem pair_ends {z w : Space} (hl : base z = left) (hr : base w = right)
    (ht : ∀ i, thread i w = σ (thread i z)) : IsPair z w := by
  have hz := weight_eq_zero.mpr (.inl hl)
  have hw := weight_eq_zero.mpr (.inr hr)
  have he : signal w = signal z := by
    apply (signal_end hz hw).mpr
    funext i
    rw [signed_left hl, signed_right hr, ht, coe_symm_eq]
    ring
  refine ⟨fun h ↦ left_ne_right (hl.symm.trans ((congrArg base h.symm).trans hr)), ?_⟩
  intro u
  constructor
  · intro h
    rcases weight_eq_zero.mp ((signal_weight h).trans hz) with h' | h'
    · exact .inl (signal_end_injective h hz (h'.trans hl.symm))
    · exact .inr (signal_end_injective (h.trans he.symm) hw (h'.trans hr.symm))
  · rintro (rfl | rfl)
    · rfl
    · exact he

theorem pair_interior {x : Row} (hl : x ≠ left) (hr : x ≠ right) (c : Code) :
    ∃ w, IsPair (pack (x, c)) w := by
  obtain ⟨y, hy, hp⟩ := exists_partner hl hr
  have he := (hp y).mpr (.inr rfl)
  have h : weight (pack (x, c)) ≠ 0 := mt weight_eq_zero.mp (not_or.mpr ⟨hl, hr⟩)
  have ht (i : ℕ) : thread i (pack (y, c)) = thread i (pack (x, c)) := by
    rw [thread_pack, thread_pack, parameter_eq he]
  refine ⟨pack (y, c), fun hw ↦ hy (congrArg base hw), fun u ↦ ?_⟩
  rw [signal_interior h, base_pack, hp]
  constructor
  · rintro ⟨hb, hu⟩
    exact hb.imp (fun hx ↦ space_ext hx hu) (fun hy' ↦ space_ext hy'
      (fun i ↦ (hu i).trans (ht i).symm))
  · rintro (rfl | rfl)
    · exact ⟨.inl rfl, fun _ ↦ rfl⟩
    · exact ⟨.inr rfl, ht⟩

theorem exists_pair (z : Space) : ∃ w, IsPair z w := by
  obtain ⟨⟨x, c⟩, rfl⟩ := pack_surjective z
  by_cases hl : x = left
  · subst x
    refine ⟨pack (right, Fin.rev ∘ c), pair_ends rfl rfl fun i ↦ ?_⟩
    rw [thread_pack, thread_pack, parameter_left, parameter_right, ← run_mirror, symm_zero]
  by_cases hr : x = right
  · subst x
    refine ⟨pack (left, Fin.rev ∘ c), (pair_ends rfl rfl fun i ↦ ?_).symm⟩
    rw [thread_pack, thread_pack, parameter_left, parameter_right, ← symm_one, run_mirror,
      symm_symm]
  exact pair_interior hl hr c

end TopologyByExample.Krzempek
