/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.Companion
public import TopologyByExample.Theorems.MaltsevCompact.K.Composition
public import TopologyByExample.Theorems.MaltsevCompact.K.Bott

/-!
# Clutching under companion linearization

On the circle the companion matrix is reduced to the original plus
identity by two triangular operations. The lower operation subtracts zv
from the second input. The upper operation adds the resulting cross
term to the first input, using the inverse of the original clutch.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

variable {G : Type} [Group G] {X : Base G} {E F : Bundle X} {χ : G →* Circle}

/-- Projection from the direct sum to its first factor. -/
def Bundle.first (E F : Bundle X) : (E.add F).Arrow E :=
  ⟨fun _ ↦ ContinuousLinearMap.fst ℂ E.V F.V, continuous_const, fun _ _ h ↦ Bundle.left h,
    fun _ _ _ _ ↦ rfl⟩

/-- Inclusion in the second factor of a direct sum. -/
def Bundle.secondIn (E F : Bundle X) : F.Arrow (E.add F) :=
  ⟨fun _ ↦ ContinuousLinearMap.inr ℂ E.V F.V, continuous_const,
    fun x _ h ↦ Prod.ext (map_zero (E.p x)) h, fun g _ _ _ ↦
      Prod.ext (map_zero (E.V.act g)).symm rfl⟩

namespace Poly

variable (T : Poly χ E F)

theorem step_graph (x : X) (z : ℂ) (v : E.V) :
    T.step.eval x z (v, z • v) = (T.eval x z v, 0) := by
  have e : unpack (geom z (v, z • v)) = geom z v := by
    funext i
    cases i with
    | zero => rfl
    | succ i =>
      change z ^ i • z • v = z ^ (i+1) • v
      rw [pow_succ, mul_smul]
  refine Prod.ext (congrArg (T.a x) e) ?_
  change z ^ 0 • z • v - z ^ 1 • v = 0
  rw [pow_zero, one_smul, pow_one, sub_self]

/-- The off-diagonal block of the linearization. -/
def cross : RimMap χ (E.twist χ) F :=
  ((F.over (equator χ)).first ((E.twist χ).over (equator χ))).comp
    (T.step.rim.comp ((E.over (equator χ)).secondIn ((E.twist χ).over _)))

theorem step_cross (x : X) (z : Circle) (w : E.V) :
    T.step.eval x z (0, w) = (T.cross.a (x, z) w, w) := by
  refine Prod.ext rfl ?_
  change (z : ℂ) ^ 0 • w - (z : ℂ) ^ 1 • (0 : E.V) = w
  rw [pow_zero, one_smul, smul_zero, sub_zero]

theorem step_eval (x : X) (z : Circle) (v w : E.V) :
    T.step.eval x z (v, w) =
      (T.eval x z v + T.cross.a (x, z) (w - (z : ℂ) • v), w - (z : ℂ) • v) := by
  have e : (v, w) = (v, (z : ℂ) • v) + (0, w - (z : ℂ) • v) :=
    Prod.ext (add_zero _).symm (add_sub_cancel _ _).symm
  rw [e, map_add, T.step_graph, T.step_cross]
  exact Prod.ext rfl (zero_add _)

theorem step_clutch {a : Clutch χ E F} (h : T.Matches a) :
    ∃ b : Clutch χ (E.add (E.twist χ)) (F.add (E.twist χ)),
      T.step.Matches b ∧ symbol b = symbol a := by
  let I₀ : Clutch χ (E.twist χ) (E.twist χ) := .ident _
  let C : Clutch χ (E.add (E.twist χ)) (F.add (E.twist χ)) := a.add I₀
  let U := a.r.comp T.cross
  let D : Clutch χ (E.add (E.twist χ)) (F.add (E.twist χ)) := (Bridge.upper U).trans C
  let L := (coordinate χ E).f.neg
  let B : Clutch χ (E.add (E.twist χ)) (F.add (E.twist χ)) := (Bridge.lower L).trans D
  refine ⟨B, ?_, (symbol_lower L D).trans ((symbol_upper U C).trans ((symbol_add _ I₀).trans ?_))⟩
  · rintro x z ⟨v, w⟩ hv
    have pv : E.p x v = v := Bundle.left hv
    have pw : E.p x w = w := Bundle.right hv
    let y := w - (z : ℂ) • v
    have py : E.p x y = y := by unfold y; rw [map_sub, map_smul, pw, pv]
    have hy := a.right (x,z) _ (T.cross.maps (x,z) y py)
    rw [T.step_eval]
    change (a.f.a (x,z) (v + a.r.a (x,z) (T.cross.a (x,z) (w + -((z : ℂ) • v)))),
      w + -((z : ℂ) • v)) = (T.eval x z v + T.cross.a (x,z) y, y)
    rw [← sub_eq_add_neg, map_add, h x z v pv, hy]
  · rw [show symbol I₀ = 0 from symbol_ident _ _, add_zero]

end Poly

end TopologyByExample.MaltsevCompact.K
