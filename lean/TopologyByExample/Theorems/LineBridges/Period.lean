/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LineBridges.Acts

/-!
# The group of periods of the offsets

Translation by a period extends to a homeomorphism, and all
homeomorphisms arise this way. The resulting action is free
on the entire enlarged space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LineBridges

namespace Pattern

variable {I : Type} (P : Pattern I)

/-- The periods of a set of offsets. -/
def Period (A : Set ℝ) (t : ℝ) : Prop := ∀ x, x ∈ A ↔ t + x ∈ A

variable [Nonempty I]

theorem inverse (e : P.Space ≃ₜ P.Space) : P.amount e.symm = -P.amount e := by
  have h := P.compose e e.symm
  rw [show e.trans e.symm = Homeomorph.refl _ from by ext; simp, P.zero] at h
  exact eq_neg_of_add_eq_zero_left h.symm

theorem period (e : P.Space ≃ₜ P.Space) : Period (range P.offset) (P.amount e) := by
  intro x
  constructor
  · rintro ⟨i, rfl⟩
    obtain ⟨j, hj, _⟩ := P.offset_image e i
    exact ⟨j, hj⟩
  rintro ⟨i, hi⟩
  obtain ⟨j, hj, _⟩ := P.offset_image e.symm i
  rw [P.inverse, hi, neg_add_cancel_left] at hj
  exact ⟨j, hj⟩

theorem realizes {t : ℝ} (ht : Period (range P.offset) t) :
    t ∈ range P.amount := by
  choose u hu using fun i ↦ (ht _).mp (mem_range_self (f := P.offset) i)
  have hs : Surjective u := by
    intro i
    obtain ⟨j, hj⟩ := (ht (-t + P.offset i)).mpr (by
      rw [add_neg_cancel_left]
      exact mem_range_self i)
    refine ⟨j, P.injective ?_⟩
    rw [hu, hj, add_neg_cancel_left]
  have hv : Surjective (P.move t u) := by
    rintro (y | ⟨i, n⟩)
    · exact ⟨P.rows.base (-t + y), congrArg P.rows.base (add_neg_cancel_left t y)⟩
    obtain ⟨j, rfl⟩ := hs i
    exact ⟨P.rows.joint (j, n), rfl⟩
  have ho := P.move_open hu
  let e := (Equiv.ofBijective (P.move t u) ⟨ho.injective, hv⟩).toHomeomorphOfContinuousOpen
    ho.continuous ho.isOpenMap
  refine ⟨e, ?_⟩
  have he := P.acts e 0
  change P.rows.base (t + 0) = _ at he
  exact add_right_cancel (P.rows.base_injective he.symm)

/-- The translation displacements form exactly the group of periods of the offsets. -/
theorem periods : range P.amount = {t | Period (range P.offset) t} :=
  Set.ext fun _ ↦ ⟨by rintro ⟨e, rfl⟩; exact P.period e, P.realizes⟩

theorem commutative : AbelianHomeomorphismGroup P.Space :=
  ⟨fun e g ↦ P.amount_injective (by rw [P.compose, P.compose, add_comm])⟩

/-- The action on the enlarged line is free. -/
theorem free (e : P.Space ≃ₜ P.Space) (z : P.Space) (he : e z = z) :
    e = Homeomorph.refl P.Space := by
  obtain ⟨u, hu, he'⟩ := P.encoded e
  refine P.amount_injective ?_
  rw [P.zero]
  by_contra hn
  rw [he'] at he
  exact P.no_fixed_point hu hn _ he

end Pattern

end TopologyByExample.LineBridges
