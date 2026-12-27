/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WeakProductRepresentatives
public import Mathlib.Topology.Homotopy.Contractible
public import Mathlib.Topology.Algebra.Group.Basic

/-!
# Normalising the contraction at a prescribed value

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

namespace Switch

variable {I G : Type} [Group G] [TopologicalSpace G] {L : Set I}

variable {p : G} (H : (ContinuousMap.id G).Homotopy (ContinuousMap.const G p))

/-- Adjust the contraction to fix a prescribed value and preserve the activity bit. -/
def adjust (a : G) (t : unitInterval) (z : Factor G) : Factor G :=
  slot (active z) (H (t, value z) * (H (t, a))⁻¹ * a)

theorem adjust_fixed (a : G) (t : unitInterval) (m : Bool) :
    adjust H a t (slot m a) = slot m a := by
  cases m
  · rfl
  change slot true (H (t, a) * (H (t, a))⁻¹ * a) = _
  rw [mul_inv_cancel, one_mul]

theorem adjust_initial (a : G) (z : Factor G) : adjust H a 0 z = z := by
  simp [adjust, mul_assoc, recover]

theorem adjust_final (a : G) (z : Factor G) : adjust H a 1 z = slot (active z) a := by
  simp [adjust]

theorem continuous_adjust [IsTopologicalGroup G] (a : G) :
    Continuous (Function.uncurry (adjust H a)) := by
  have hs : Continuous (Function.uncurry (slot (G := G))) :=
    continuous_prod_of_discrete_left.mpr slot_continuous
  have h₁ := H.continuous.comp (continuous_fst.prodMk
    (value_continuous.comp (continuous_snd (X := unitInterval) (Y := Factor G))))
  have h₂ : Continuous (fun z : unitInterval × Factor G ↦ H (z.1, a)) :=
    H.continuous.comp (continuous_fst.prodMk continuous_const)
  exact hs.comp ((active_continuous.comp continuous_snd).prodMk
    ((h₁.mul h₂.inv).mul continuous_const))

/-- Simultaneously contract every active slot towards the value read from the chosen tuple. -/
def deform (x : Mixed G L) (z : unitInterval × Mixed G L) : Mixed G L :=
  ⟨fun i ↦ adjust H (value (x.val i)) z.1 (z.2.val i),
    ((supp_finite x).union (supp_finite z.2)).subset (by
      intro i hi
      by_contra hn
      obtain ⟨h₁, h₂⟩ := not_or.mp hn
      apply hi
      change adjust H (value (x.val i)) z.1 (z.2.val i) = base G L i
      rw [show x.val i = base G L i from not_not.mp h₁, value_base,
        show z.2.val i = base G L i from not_not.mp h₂]
      exact adjust_fixed H _ _ _)⟩

theorem continuous_deform [IsTopologicalGroup G] (x : Mixed G L) : Continuous (deform H x) := by
  apply Continuous.subtype_mk
  exact continuous_pi fun i ↦ (continuous_adjust H (value (x.val i))).comp
    (continuous_fst.prodMk ((continuous_coord i).comp continuous_snd))

theorem status_deform (x : Mixed G L) (z : unitInterval × Mixed G L) :
    status (deform H x z) = status z.2 :=
  Subtype.ext (funext fun i ↦ active_slot (active (z.2.val i)) _)

theorem deform_initial (x y : Mixed G L) : deform H x (0, y) = y :=
  Subtype.ext (funext fun i ↦ adjust_initial H _ (y.val i))

theorem deform_final (x y : Mixed G L) : deform H x (1, y) = represent x (status y) :=
  Subtype.ext (funext fun i ↦ adjust_final H _ (y.val i))

theorem deform_fixed (x : Mixed G L) (m : Status L) (t : unitInterval) :
    deform H x (t, represent x m) = represent x m :=
  Subtype.ext (funext fun i ↦ adjust_fixed H _ t (m.val i))

end Switch

end TopologyByExample.WeakProduct
