/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.Positive

/-!
# Splitting a pencil at the unit circle

The projection determined by bounded forward solutions splits the
source bundle. Its counterpart on the target intertwines with each
coefficient, by shifting the solution to an impulse by one step.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

variable {G : Type} [Group G] {X : Base G} {E F : Bundle X} {χ : G →* Circle}

namespace Pencil

variable (L : Pencil χ E F)

theorem TA (x : X) (v : E.V) (hv : E.p x v = v) :
    L.response 0 x (L.A.a x v) = v - L.positive.p x v := by
  let u := fun i : ℤ ↦ L.response i x (L.B.a x v)
  have hu : L.Impulse x (L.B.a x v) u := L.of_fixed x _ (L.B.maps x v hv)
  let w := fun i : ℤ ↦ (if i = 0 then v else 0) - u (i + 1)
  have h : L.Impulse x (L.A.a x v) w := by
    obtain ⟨R, hR⟩ := hu.bounded
    refine ⟨fun i ↦ ?_, ⟨‖v‖ + R, fun i ↦ ?_⟩, fun i ↦ ?_⟩
    · simp [w, hu.fixed, apply_ite (E.p x), hv]
    · unfold w
      refine (norm_sub_le _ _).trans (add_le_add ?_ (hR _))
      split <;> simp
    · simp only [w, map_sub, sub_add_sub_comm, hu.equation]
      by_cases hi : i = 0
      · simp [hi]
      · by_cases hj : i + 1 = 0 <;> simp [hi, hj]
  have e := congrFun ((L.of_fixed x _ (L.A.maps x v hv)).unique h) 0
  simpa [w, u, L.pos_apply _ v hv] using e

/-- The corresponding projection on the target. -/
def target (x : X) : F.V →L[ℂ] F.V := (L.B.a x).comp (L.response 1 x)

theorem target_A (x : X) (v : E.V) (hv : E.p x v = v) :
    L.target x (L.A.a x v) = L.A.a x (L.positive.p x v) := by
  have h := (L.of_fixed x _ (L.A.maps x v hv)).equation 0
  simp only [L.TA x v hv, map_sub, zero_add, ↓reduceIte] at h
  exact add_left_cancel (h.trans (sub_add_cancel _ _).symm)

theorem target_B (x : X) (v : E.V) (hv : E.p x v = v) :
    L.target x (L.B.a x v) = L.B.a x (L.positive.p x v) := by
  rw [L.pos_apply x v hv]
  rfl

/-- The complementary summand inside the original bundle. -/
abbrev negative : Bundle X where
  V := E.V
  p x := E.p x - L.positive.p x
  cont := E.cont.sub L.positive.cont
  idem x v := by
    simp only [sub_apply, map_sub, E.idem, L.pos_mem, L.pos_proj, L.positive.idem,
      sub_self, sub_zero]
  equiv g x v := by simp [E.equiv, L.positive.equiv]

theorem neg_mem (x : X) (v : E.V) :
    E.p x (L.negative.p x v) = L.negative.p x v := by
  change E.p x (E.p x v - L.positive.p x v) = _
  rw [map_sub, E.idem, L.pos_mem]
  rfl

theorem pos_neg (x : X) (v : E.V) : L.positive.p x (L.negative.p x v) = 0 := by
  change L.positive.p x (E.p x v - L.positive.p x v) = _
  rw [map_sub, L.pos_proj, L.positive.idem, sub_self]

theorem neg_source {x : X} {v : E.V} (h : L.negative.p x v = v) : E.p x v = v :=
  h ▸ L.neg_mem x v

theorem neg_kernel {x : X} {v : E.V} (h : L.negative.p x v = v) : L.positive.p x v = 0 :=
  h ▸ L.pos_neg x v

open ContinuousLinearMap

/-- The two pieces split the original bundle. -/
def split : Bridge (L.positive.add L.negative) E where
  f := ⟨fun _ ↦ fst ℂ E.V E.V + snd ℂ E.V E.V, continuous_const, by
    intro x v h
    exact (map_add (E.p x) _ _).trans
      (congrArg₂ (· + ·) (L.pos_source (Bundle.left h)) (L.neg_source (Bundle.right h))),
    fun g _ v _ ↦ (map_add (E.V.act g) v.1 v.2).symm⟩
  r := ⟨fun x ↦ (L.positive.p x).prod (L.negative.p x),
    continuous_clm_apply.mpr fun _ ↦ (L.positive.cont.clm_apply continuous_const).prodMk
      (L.negative.cont.clm_apply continuous_const),
    fun x v _ ↦ Prod.ext (L.positive.idem x v) (L.negative.idem x v),
    fun g x v _ ↦ Prod.ext (L.positive.equiv g x v) (L.negative.equiv g x v)⟩
  left := by
    rintro x ⟨v, w⟩ h
    have hv : L.positive.p x v = v := Bundle.left h
    have hw : L.negative.p x w = w := Bundle.right h
    have he : L.positive.p x (v + w) = v := by rw [map_add, hv, L.neg_kernel hw, add_zero]
    refine Prod.ext he (show E.p x (v + w) - L.positive.p x (v + w) = w from ?_)
    rw [map_add, L.pos_source hv, L.neg_source hw, he, add_sub_cancel_left]
  right x v hv := by
    change L.positive.p x v + (E.p x v - L.positive.p x v) = v
    rw [add_sub_cancel, hv]

end Pencil

end TopologyByExample.MaltsevCompact.K
