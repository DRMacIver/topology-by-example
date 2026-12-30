/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LineBridges.Period

/-!
# One-sided and two-sided symmetries of the line of bridges

A least offset enforces rigidity, while a forward translation may
still induce a continuous fixed-point-free map. A subgroup of
offsets gives exactly the translations by members of that subgroup.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LineBridges

namespace Pattern

variable {I : Type} (P : Pattern I)

/-- A least offset excludes all nontrivial periods. -/
theorem rigid_of_least (i : I) (hi : ∀ j, P.offset i ≤ P.offset j) :
    RigidSpace P.Space := by
  have : Nonempty I := ⟨i⟩
  have h (e : P.Space ≃ₜ P.Space) : 0 ≤ P.amount e := by
    obtain ⟨j, hj, _⟩ := P.offset_image e i
    exact le_of_add_le_add_right ((zero_add _).trans_le ((hi j).trans_eq hj))
  constructor
  intro e
  apply P.amount_injective
  have h' := h e.symm
  rw [P.inverse, neg_nonneg] at h'
  rw [P.zero]
  exact le_antisymm h' (h e)

/-- A forward translation suffices for a fixed-point-free continuous map. -/
theorem not_fixed {t : ℝ} {u : I → I} (hu : ∀ i, P.offset (u i) = t + P.offset i)
    (ht : t ≠ 0) : ¬ FixedPointProperty P.Space := by
  intro h
  obtain ⟨z, hz⟩ := h.out _ (P.move_open hu).continuous
  exact P.no_fixed_point hu ht z hz

variable [Nonempty I]

theorem trivial_stabilizers :
    ¬ (∀ x : P.Space, ∃ e : P.Space ≃ₜ P.Space, e x = x ∧ e ≠ Homeomorph.refl P.Space) := by
  intro h
  obtain ⟨e, he, hn⟩ := h (P.rows.base 0)
  exact hn (P.free e _ he)

theorem moves_all {t : ℝ} (ht : Period (range P.offset) t) (hn : t ≠ 0) :
    ∃ e : P.Space ≃ₜ P.Space, ∀ x, e x ≠ x := by
  obtain ⟨e, he⟩ := P.realizes ht
  refine ⟨e, fun x hx ↦ hn ?_⟩
  rw [← he, P.free e x hx, P.zero]

/-- For a nonempty additive subgroup as set of offsets the periods
are precisely the offsets themselves. -/
theorem subgroup (H : AddSubgroup ℝ) (h : range P.offset = H) : range P.amount = H := by
  rw [P.periods, h]
  ext t
  change Period (H : Set ℝ) t ↔ t ∈ H
  constructor
  · intro hp
    simpa only [SetLike.mem_coe, add_zero] using (hp 0).mp H.zero_mem
  intro ht x
  exact ⟨H.add_mem ht, fun hx ↦ by
    simpa only [SetLike.mem_coe, neg_add_cancel_left] using H.add_mem (H.neg_mem ht) hx⟩

end Pattern

end TopologyByExample.LineBridges
