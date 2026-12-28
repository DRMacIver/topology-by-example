/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.Response

/-!
# Bounded forward solutions and the positive bundle

The component of a vector admitting bounded forward evolution is found
by an impulse. For a forward solution starting at v, set all terms up to
time zero equal to zero and start the solution at time one. This solves
the two-sided equation for impulse Bv and proves the projection identity.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

variable {G : Type} [Group G] {X : Base G} {E F : Bundle X} {χ : G →* Circle}

namespace Pencil

variable (L : Pencil χ E F)

/-- Bounded solutions of the homogeneous recurrence for nonnegative times. -/
structure Forward (x : X) (u : ℕ → E.V) : Prop where
  fixed : ∀ i, E.p x (u i) = u i
  bounded : ∃ R : ℝ, ∀ i, ‖u i‖ ≤ R
  equation : ∀ i : ℕ, L.A.a x (u i) + L.B.a x (u (i + 1)) = 0

theorem tail_forward (x : X) (y : F.V) :
    L.Forward x (fun i ↦ L.response (i + 1) x y) := by
  obtain ⟨R, hR⟩ := (L.impulse x y).bounded
  refine ⟨fun i ↦ L.response_fixed _ _ _, ⟨R, fun _ ↦ hR _⟩, fun i ↦ ?_⟩
  simp only [Nat.cast_add, Nat.cast_one, (L.impulse x y).equation]
  split
  · omega
  · rfl

theorem forward_tail {x : X} {u : ℕ → E.V} (hu : L.Forward x u) (j : ℕ) :
    L.response (j + 1) x (L.B.a x (u 0)) = u j := by
  let v := fun i : ℤ ↦ if 0 < i then u (i - 1).toNat else 0
  have e : L.Impulse x (L.B.a x (u 0)) v := by
    obtain ⟨R, hR⟩ := hu.bounded
    refine ⟨fun i ↦ ?_, ⟨R, fun i ↦ ?_⟩, fun i ↦ ?_⟩
    · unfold v
      split
      · exact hu.fixed _
      · exact map_zero _
    · unfold v
      split
      · exact hR _
      · exact norm_zero.le.trans ((norm_nonneg _).trans (hR 0))
    · rcases lt_trichotomy i 0 with hi | rfl | hi
      · simp [v, not_lt.mpr hi.le, show ¬0 < i + 1 from by omega, hi.ne]
      · simp [v]
      · simp only [v, hi, show 0 < i + 1 from by omega, hi.ne', ↓reduceIte]
        rw [show (i + 1 - 1).toNat = (i - 1).toNat + 1 from by omega]
        exact hu.equation _
  have h := L.of_fixed x _ (L.B.maps x _ (hu.fixed 0))
  simpa [v, show 0 < (j : ℤ) + 1 from by omega] using congrFun (h.unique e) (j + 1)

theorem forward_response {x : X} {u : ℕ → E.V} (hu : L.Forward x u) :
    L.response 1 x (L.B.a x (u 0)) = u 0 := by
  simpa using L.forward_tail hu 0

theorem SBS (x : X) (y : F.V) :
    L.response 1 x (L.B.a x (L.response 1 x y)) = L.response 1 x y := by
  simpa using L.forward_response (L.tail_forward x y)

/-- Projection to the initial values of bounded forward solutions. -/
abbrev positive : Bundle X where
  V := E.V
  p x := (L.response 1 x).comp ((L.B.a x).comp (E.p x))
  cont := (L.continuous_response 1).clm_comp (L.B.cont.clm_comp E.cont)
  idem x v := by
    simp only [ContinuousLinearMap.comp_apply, L.response_fixed, L.SBS]
  equiv g x v := by
    simp only [ContinuousLinearMap.comp_apply, E.equiv]
    apply (show Injective fun w : E.V ↦ (χ g : ℂ) • w from
      LeftInverse.injective (g := fun w ↦ (χ g : ℂ)⁻¹ • w)
        (fun _ ↦ inv_smul_smul₀ (χ g).coe_ne_zero _))
    dsimp only
    rw [← map_smul, L.B_equiv _ _ _ (E.idem x v), L.response_equiv, zpow_one]

theorem pos_mem (x : X) (v : E.V) :
    E.p x (L.positive.p x v) = L.positive.p x v := L.response_fixed _ _ _

theorem pos_proj (x : X) (v : E.V) :
    L.positive.p x (E.p x v) = L.positive.p x v := by
  simp only [positive, ContinuousLinearMap.comp_apply, E.idem]

theorem pos_apply (x : X) (v : E.V) (hv : E.p x v = v) :
    L.positive.p x v = L.response 1 x (L.B.a x v) := by
  simp only [positive, ContinuousLinearMap.comp_apply, hv]

theorem pos_fixed (x : X) (v : E.V) :
    L.positive.p x v = v ↔ ∃ u, L.Forward x u ∧ u 0 = v := by
  constructor
  · intro h
    exact ⟨_, L.tail_forward x (L.B.a x (E.p x v)), by simpa using h⟩
  · rintro ⟨u, hu, rfl⟩
    exact (L.pos_apply x _ (hu.fixed 0)).trans (L.forward_response hu)

theorem pos_source {x : X} {v : E.V} (h : L.positive.p x v = v) : E.p x v = v :=
  h ▸ L.pos_mem x v

end Pencil

end TopologyByExample.MaltsevCompact.K
