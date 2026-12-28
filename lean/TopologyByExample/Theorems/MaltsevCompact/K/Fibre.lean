/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.Bridge
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.Analysis.Normed.Ring.Units

/-!
# Pointwise invertibility of equivariant arrows

A fibrewise injection between bundles of the same rank has an inverse
arrow. At each base point compose with its inverse there, extending by the
identity on the kernel. This gives a continuous family of operators near
the identity and a local formula for the inverse.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

variable {G : Type} [Group G] {X : Base G} {E F : Bundle X}

namespace Bundle

/-- The image of the projection at a given point. -/
def fibre (E : Bundle X) (x : X) : Submodule ℂ E.V where
  carrier := {v | E.p x v = v}
  zero_mem' := map_zero _
  add_mem' := by
    intro v w hv hw
    exact (map_add _ _ _).trans (congrArg₂ (· + ·) hv hw)
  smul_mem' := by
    intro c v hv
    exact (map_smul _ _ _).trans (congrArg (c • ·) hv)

/-- Dimension of the fibre. -/
def rank (E : Bundle X) (x : X) := Module.finrank ℂ (E.fibre x)

theorem fixed {x : X} (v : E.fibre x) : E.p x v = v := v.property

/-- Project onto the fibre. -/
def proj (E : Bundle X) (x : X) : E.V →ₗ[ℂ] E.fibre x :=
  (E.p x).toLinearMap.codRestrict _ (E.idem x)

namespace Arrow

/-- The restriction of an arrow to the fibre. -/
def onFibre (a : E.Arrow F) (x : X) : E.fibre x →ₗ[ℂ] F.fibre x :=
  ((a.a x).toLinearMap.comp (E.fibre x).subtype).codRestrict _ (fun v ↦ a.maps x _ (fixed v))

/-- Trivial kernel at each point. -/
def Mono (a : E.Arrow F) : Prop :=
  ∀ x v, E.p x v = v → a.a x v = 0 → v = 0

variable {a : E.Arrow F}

theorem Mono.inj (h : a.Mono) (x : X) : Injective (a.onFibre x) := by
  apply LinearMap.ker_eq_bot.mp
  refine LinearMap.ker_eq_bot'.mpr fun v hv ↦ ?_
  exact Subtype.ext (h x _ (fixed v) (congrArg Subtype.val hv))

theorem Mono.cancel (h : a.Mono) {x : X} {v w : E.V}
    (hv : E.p x v = v) (hw : E.p x w = w) (he : a.a x v = a.a x w) : v = w :=
  sub_eq_zero.mp (h x _ (by rw [map_sub, hv, hw]) (by rw [map_sub, he, sub_self]))

theorem Mono.rank_le (h : a.Mono) (x : X) : E.rank x ≤ F.rank x :=
  LinearMap.finrank_le_finrank_of_injective (h.inj x)

variable (a) (h : a.Mono) (d : ∀ x, E.rank x = F.rank x)

/-- Invert the arrow on the fibre, extending by the target projection. -/
def back (x : X) : F.V →L[ℂ] E.V :=
  let e := (a.onFibre x).linearEquivOfInjective (h.inj x) (d x)
  ((E.fibre x).subtype.comp (e.symm.toLinearMap.comp (F.proj x))).toContinuousLinearMap

theorem back_maps (x : X) (v : F.V) : E.p x (a.back h d x v) = a.back h d x v :=
  fixed (((a.onFibre x).linearEquivOfInjective (h.inj x) (d x)).symm (F.proj x v))

theorem back_right (x : X) (v : F.V) : a.a x (a.back h d x v) = F.p x v :=
  congrArg Subtype.val (((a.onFibre x).linearEquivOfInjective (h.inj x) (d x)).apply_symm_apply
    (F.proj x v))

theorem back_left (x : X) (v : E.V) (hv : E.p x v = v) : a.back h d x (a.a x v) = v :=
  h.cancel (a.back_maps h d x _) hv ((a.back_right h d x _).trans (a.maps _ _ hv))

theorem continuous_back : Continuous (a.back h d) := by
  apply continuous_iff_continuousAt.mpr
  intro x
  let b := a.back h d x
  let T := fun y ↦ b.comp ((a.a y).comp (E.p y)) + (1 - E.p y)
  have ht : Continuous T :=
    (continuous_const.clm_comp (a.cont.clm_comp E.cont)).add (continuous_const.sub E.cont)
  have ht₀ : T x = 1 := by
    ext v
    simp only [T, b, add_apply, ContinuousLinearMap.comp_apply,
      sub_apply, one_apply_eq_self, a.back_left h d _ _ (E.idem x v)]
    exact add_sub_cancel _ _
  have hi : ContinuousAt Ring.inverse (T x) := by
    rw [ht₀]
    exact NormedRing.inverse_continuousAt (1 : (E.V →L[ℂ] E.V)ˣ)
  have hc : ContinuousAt (fun y ↦ (Ring.inverse (T y)).comp (b.comp (F.p y))) x :=
    (hi.comp ht.continuousAt).clm_comp (continuousAt_const.clm_comp F.cont.continuousAt)
  refine hc.congr ?_
  have hu : IsUnit (T x) := ht₀ ▸ isUnit_one
  filter_upwards [(Units.isOpen.preimage ht).mem_nhds hu] with y hy
  ext v
  have e : T y (a.back h d y v) = b (F.p y v) := by
    simp [T, a.back_maps h d, a.back_right h d]
  exact (congrArg (fun w ↦ Ring.inverse (T y) w) e.symm).trans (inverse_apply hy _)

end Arrow

end Bundle

namespace Bridge

open Bundle

theorem mono (a : Bridge E F) : a.f.Mono := by
  intro x v hv e
  exact (a.left x v hv).symm.trans ((congrArg (a.r.a x) e).trans (map_zero _))

theorem rank (a : Bridge E F) (x : X) : E.rank x = F.rank x :=
  le_antisymm (a.mono.rank_le x) (a.symm.mono.rank_le x)

/-- An injection between bundles of equal rank is an isomorphism. -/
def ofMono (a : E.Arrow F) (h : a.Mono) (d : ∀ x, E.rank x = F.rank x) : Bridge E F where
  f := a
  r := ⟨a.back h d, a.continuous_back h d, fun x v _ ↦ a.back_maps h d x v, by
    intro g x v _
    apply h.cancel (a.back_maps h d _ _)
    · rw [E.equiv, a.back_maps]
    · rw [a.back_right, F.equiv, a.equiv _ _ _ (a.back_maps h d _ _), a.back_right]⟩
  left := a.back_left h d
  right x v hv := (a.back_right h d x v).trans hv

end Bridge

end TopologyByExample.MaltsevCompact.K
