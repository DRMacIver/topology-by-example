/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianMarkedMotionProduct
import all TopologyByExample.Theorems.ArtinianFiniteUnitMotion

/-!
# Controlling the symmetries of a marked product

The marked product of a controlled subset with a suitable second
factor is again controlled. In the second factor choose a symmetry
whose fixed points are fixed by the entire group.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample.MarkedFibres.Moving

open InfiniteBase

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
  {P : X → Prop} {A B H D C : Prop}


open RigidChainProduct

/-- A fixed point set on which the whole homeomorphism group acts trivially. -/
@[expose] def FixedByAll (g : Y ≃ₜ Y) : Prop :=
  ∀ d : Y ≃ₜ Y, ∀ y, g y = y → d y = y

/-- The fixed points of any symmetry of a rigid space are fixed by all. -/
theorem fixedByAll_of_rigid [RigidSpace Y] (g : Y ≃ₜ Y) : FixedByAll g :=
  fun d y _ ↦ congrArg (fun e : Y ≃ₜ Y ↦ e y) (RigidSpace.out d)

/-- Commutativity and control of the complement hold for the marked
product when the right-hand motion has sufficient support. -/
theorem controlled [AlexandrovDiscrete X] [ArtinianSpace Y] [T0Space Y]
    [AbelianHomeomorphismGroup Y] (s : PreservesLines X Y)
    (h : PreconnectedSpace X ∨ RigidSpace Y)
    (hc : MarkedFibres.Controlled P) {g : Y ≃ₜ Y} (hg : FixedByAll g)
    (hfix : ∃ y, g y = y) : MarkedFibres.Controlled (stripes P g) := by
  obtain ⟨u, hu⟩ := hfix
  have keep (e : X × Y ≃ₜ X × Y) (he : ∀ z, stripes P g (e z) ↔ stripes P g z)
      (x : X) : P (baseOfLines s e u x) ↔ P x := by
    have h₁ : (e (x, u)).2 = u := hg (fibreOfLines s e x u) _ hu
    have h₂ := he (x, u)
    simp only [stripes, h₁, hu, ne_eq, not_true_eq_false, or_false] at h₂
    exact h₂
  constructor
  · intro e f he hf
    apply Homeomorph.ext
    rintro ⟨x, y⟩
    have aux (d t : X × Y ≃ₜ X × Y) :
        (d (t (x, y))).2 = (d (x, (t (x, y)).2)).2 := by
      rcases h with h | h
      · exact (s.locallyConstant d (t (x, y)).2).apply_eq_of_preconnectedSpace _ _
      have hd (z : X) : (d (z, (t (x, y)).2)).2 = (t (x, y)).2 :=
        congrArg (fun p : Y ≃ₜ Y ↦ p (t (x, y)).2) (RigidSpace.out (fibreOfLines s d z y))
      exact (hd _).trans (hd x).symm
    have eq (d : X × Y ≃ₜ X × Y) (z : X × Y) : (d z).1 = baseOfLines s d u z.1 :=
      s d _ _ _
    have hb := congrArg (fun p : X ≃ₜ X ↦ p x)
      (hc.1 _ _ (keep e he) (keep f hf))
    have hv := congrArg (fun p : Y ≃ₜ Y ↦ p y)
      (AbelianHomeomorphismGroup.out (fibreOfLines s e x y) (fibreOfLines s f x y))
    refine Prod.ext ?_ ((aux f e).trans (hv.trans (aux e f).symm))
    change (f (e (x, y))).1 = (e (f (x, y))).1
    rw [eq, eq, eq, eq]
    exact hb
  rintro e he ⟨x, y⟩ hn
  obtain ⟨hx, hy⟩ := not_or.mp hn
  exact Prod.ext ((s e x y u).trans (hc.2 _ (keep e he) _ hx))
    (hg (fibreOfLines s e x y) y (not_not.mp hy))

/-- If the second factor has nonperiodic homeomorphisms, the marked
product has a nonperiodic symmetry preserving all marks. -/
theorem nonperiodic [Nonempty X] {g : Y ≃ₜ Y} (hg : FixedByAll g)
    (hn : ¬TorsionHomeomorphismGroup Y) : Nonperiodic (stripes P g) := by
  by_contra h
  apply hn
  constructor
  intro d
  let e := (Homeomorph.refl X).prodCongr d
  have keep (z : X × Y) : stripes P g (e z) ↔ stripes P g z := by
    refine or_congr Iff.rfl (not_congr ?_)
    change g (d z.2) = d z.2 ↔ g z.2 = z.2
    constructor
    · intro he
      have hd := hg d.symm _ he
      rw [d.symm_apply_apply] at hd
      exact hd.symm ▸ he
    intro he
    rw [hg d _ he, he]
  have hp : ∃ n : ℕ, 0 < n ∧ (e : X × Y → X × Y)^[n] = id :=
    by_contra fun he ↦ h ⟨e, keep, he⟩
  obtain ⟨n, hn', he⟩ := hp
  have sem : Semiconj Prod.snd (e : X × Y → X × Y) (d : Y → Y) := fun _ ↦ rfl
  refine ⟨n, hn', funext fun y ↦ ?_⟩
  exact (sem.iterate_right n (Classical.arbitrary X, y)).symm.trans
    (congrArg Prod.snd (congrFun he _))

end TopologyByExample.MarkedFibres.Moving
