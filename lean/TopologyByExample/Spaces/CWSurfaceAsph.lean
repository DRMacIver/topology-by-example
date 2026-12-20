/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWSurfaceBase
public import TopologyByExample.Spaces.CWSurfaceAsphCover

/-!
# Asphericity of the two surfaces

The two cylinders have compatible projections onto a theta graph after
passing to a double cover. Exchange sheets on crossing the one seam with
a vertex reversal. On the second sheet exchange the theta vertices to
compensate. Each cylinder then lifts to a retract, and every circle in the
overlap retracts from a theta graph. This gives all three injections needed
for the aspherical union theorem, even though the overlap is disconnected.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWSurface

open FinitePoset FinitePoset.DoubleCylinder AsphericalUnion CWComplexes

namespace Detection

variable (b : Bool)

private def turn (a : A) : Bool := b && decide (a.val < 4)

private theorem turn_eq : ∀ a a' : A, a ≤ a' → turn b a = turn b a' := by
  decide +revert +kernel

private def changeSheet : Model b → Model b → Bool
  | right _, mid a => turn b a
  | _, _ => false

private def bits : Transition (Model b) where
  bit := changeSheet b
  refl := by rintro (_ | _ | _) <;> rfl
  comp := by
    rintro (x | x | x) (y | y | y) (z | z | z) h k <;>
      try first | exact False.elim h | exact False.elim k | rfl
    · exact Bool.false_xor _
    · exact (Bool.xor_false _).trans (turn_eq b y z k)

private def reflect (s : Bool) (x : Θ) : Θ :=
  if s then
    ⟨[1, 0, 2, 3, 4].getD x.val 0,
      (show ∀ z : Θ, [1, 0, 2, 3, 4].getD z.val 0 < theta.n by decide +kernel) x⟩
  else x

private def rightSheet : Model b → Bool
  | mid a => turn b a
  | _ => false

private def toLeft : Model b → Bool → U f (g b)
  | left x, s | right x, s => ⟨left (reflect s x), trivial⟩
  | mid a, false => ⟨mid a, trivial⟩
  | mid a, true => ⟨left (reflect true (f a)), trivial⟩

private def toRight : Model b → Bool → V f (g b)
  | left x, s | right x, s => ⟨right (reflect s x), trivial⟩
  | mid a, s =>
    if s = turn b a then ⟨mid a, trivial⟩
    else ⟨right (reflect true (g b a)), trivial⟩

private theorem projections : ∀ (x y : Model b) (s : Bool), x ≤ y →
    toLeft b x s ≤ toLeft b y (Bool.xor s (changeSheet b x y)) ∧
    toRight b x s ≤ toRight b y (Bool.xor s (changeSheet b x y)) := by
  rintro (x | x | x) (y | y | y) s h <;>
    first | exact False.elim h | decide +revert +kernel

private def projectU : C((bits b).Cover, U f (g b)) :=
  ⟨fun z ↦ toLeft b z.val z.sheet, Topology.IsUpperSet.monotone_iff_continuous.mp (by
    intro x y h
    change toLeft b x.val x.sheet ≤ toLeft b y.val y.sheet
    rw [← h.2]
    exact (projections b x.val y.val x.sheet h.1).1)⟩

private def projectV : C((bits b).Cover, V f (g b)) :=
  ⟨fun z ↦ toRight b z.val z.sheet, Topology.IsUpperSet.monotone_iff_continuous.mp (by
    intro x y h
    change toRight b x.val x.sheet ≤ toRight b y.val y.sheet
    rw [← h.2]
    exact (projections b x.val y.val x.sheet h.1).2)⟩

private theorem lift_left : Monotone fun x : U f (g b) ↦
    (⟨x.val, false⟩ : (bits b).Cover) := by
  rintro ⟨x | x | x, hx⟩ ⟨y | y | y, hy⟩ h <;>
    first | exact False.elim hx | exact False.elim hy | exact ⟨h, rfl⟩

theorem inject_left : PiOneInjective (U f (g b)) := by
  refine (bits b).detect (fun _ ↦ false) (lift_left b) (fun _ ↦ ()) (IsLocallyConstant.const _)
    (fun _ ↦ projectU b) ?_
  rintro ⟨x | x | x, h⟩ <;> first | rfl | exact False.elim h

private theorem lift_right : Monotone fun x : V f (g b) ↦
    (⟨x.val, rightSheet b x.val⟩ : (bits b).Cover) := by
  rintro ⟨x | x | x, hx⟩ ⟨y | y | y, hy⟩ h <;>
    try first | exact False.elim hx | exact False.elim hy | exact False.elim h | exact ⟨h, rfl⟩
  · exact ⟨h, Bool.false_xor _⟩
  · exact ⟨h, (Bool.xor_false _).trans (turn_eq b x y h)⟩

theorem inject_right : PiOneInjective (V f (g b)) := by
  refine (bits b).detect (fun x ↦ rightSheet b x.val) (lift_right b) (fun _ ↦ ())
    (IsLocallyConstant.const _) (fun _ ↦ projectV b) ?_
  rintro ⟨x | x | x, h⟩
  · exact False.elim h
  · rfl
  · change toRight b (mid x) (turn b x) = _
    simp only [toRight, ite_true]

private def component (a : A) : Fin 3 :=
  ⟨a.val / 4, (show ∀ x : A, x.val / 4 < 3 by decide +kernel) a⟩

private theorem locally_constant : IsLocallyConstant component := by
  have he : ∀ x y : A, x ≤ y → component x = component y := by decide +kernel
  intro s
  apply Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr
  intro x y h hx
  exact show component y ∈ s from he x y h ▸ (show component x ∈ s from hx)

/-- Collapse the omitted edge onto one of the retained edges. -/
private def fold (i : Fin 3) : Θ →o A :=
  let idx (j : Fin 3) (x : Θ) :=
    [0, 1, 2, 2, 3, 4, 5, 7, 6, 6, 8, 9, 10, 11, 10].getD (5 * j.val + x.val) 0
  let m (x : Θ) : A := ⟨idx i x, (show ∀ j x, idx j x < seams.n by decide +kernel) i x⟩
  ⟨m, by unfold Monotone; decide +revert +kernel⟩

private theorem fold_comp : ∀ a, fold (component a) (f a) = a := by decide +kernel

theorem inject_overlap : PiOneInjective (U f (g b) ∩ V f (g b)) := by
  let e := homeomorphOfOrderIso (overlap f (g b))
  let π := (first f (g b)).equiv.toFun.comp (projectU b)
  refine (bits b).detect (fun _ ↦ false) ?_ (component ∘ e.symm)
    (locally_constant.comp_continuous e.symm.continuous)
    (fun i ↦ e.toContinuousMap.comp ((continuousMap (fold i)).comp π)) ?_
  · intro x y h
    exact @lift_left b ⟨x.val, x.property.1⟩ ⟨y.val, y.property.1⟩ h
  · rintro ⟨x | x | x, h⟩
    · exact False.elim h.2
    · exact False.elim h.1
    · exact congrArg e (fold_comp x)

end Detection

/-- Both cylinders and their disconnected intersection are aspherical
and inject on fundamental groups into the surface order. -/
theorem modelAspherical (b : Bool) : AsphericalSpace (Model b) := by
  have := t0Space_of_isUpperSet (α := Model b)
  have := modelConnected b
  have hΘ : AsphericalSpace Θ := asphericalSpace_of_heightAtMostOne (by decide +kernel)
  have hA : AsphericalSpace A := asphericalSpace_of_heightAtMostOne (by decide +kernel)
  have := (asphericalSpace_iff_of_homotopyEquiv (first f (g b)).equiv).mpr hΘ
  have := (asphericalSpace_iff_of_homotopyEquiv (second f (g b)).equiv).mpr hΘ
  let e := homeomorphOfOrderIso (overlap f (g b))
  have := (asphericalSpace_iff_of_homotopyEquiv e.symm.toHomotopyEquiv).mpr hA
  exact asphericalSpace_finite (open_left _ _) (open_right _ _) (cover _ _)
    (Detection.inject_left b) (Detection.inject_right b) (Detection.inject_overlap b)

/-- The two square complexes are aspherical. -/
theorem asph (b : Bool) : AsphericalSpace (Space b) :=
  ((comparison b).asphericalSpace_iff.trans (upper b).asphericalSpace_iff).mpr
    (modelAspherical b)

end TopologyByExample.CWSurface
