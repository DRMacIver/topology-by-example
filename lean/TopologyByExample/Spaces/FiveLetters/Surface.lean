/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiveLetters.Relabel

/-!
# The action on the genus-two surface

Apply the same relabelling to both graph copies and to the intervening
annuli. The resulting maps form an action by continuous permutations
preserving the cell dimensions and fixing each graph vertex.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Equiv Topology
open scoped unitInterval ContinuousMap

namespace TopologyByExample.FiveLetters

open CWOctagon CWOctagon.Bridge CWOctagon.Parallel

/-- A group acting by functions also acts by permutations. -/
def permutations {A G : Type*} [Group G] (f : G → A → A)
    (h₁ : ∀ x, f 1 x = x) (hm : ∀ g h x, f (g * h) x = f g (f h x)) :
    G →* Perm A where
  toFun g :=
    { toFun := f g
      invFun := f g⁻¹
      left_inv := fun x ↦ by rw [← hm, inv_mul_cancel, h₁]
      right_inv := fun x ↦ by rw [← hm, mul_inv_cancel, h₁] }
  map_one' := Equiv.ext h₁
  map_mul' g h := Equiv.ext (hm g h)

variable (g h : Perm (Fin 3))

/-- Relabel the surface according to the given three-letter permutation. -/
def change : C(Surface, Surface) :=
  Bridge.map (relabel g) (relabel g) (changeCuffs g)
    (changeCuffs_attach g) (changeCuffs_attach g)

@[simp] theorem change_left (x : Theta) : change g (left x) = left (relabel g x) := rfl
@[simp] theorem change_right (x : Theta) : change g (right x) = right (relabel g x) := rfl

@[simp] theorem change_mid (t : Ioo (0 : I) 1) (a : Cuffs) :
    change g (mid t a) = mid t (changeCuffs g a) := by
  rw [change, map_mid]

theorem change_line (t : I) (a : Cuffs) :
    change g (line attach attach t a) = line attach attach t (changeCuffs g a) := by
  rw [change, map_line]

theorem change_seam (i : Fin 3) (t : I) :
    change g (line attach attach t ⟨i, 0⟩) = line attach attach t ⟨g i, 0⟩ := by
  rw [change_line, changeCuffs_apply, changeAngle_zero]

theorem change_mul (x : Surface) : change (g * h) x = change g (change h x) := by
  have he (z : Theta) : relabel (g * h) z = relabel g (relabel h z) := by
    obtain ⟨i, t, rfl⟩ := cases_edge _ z
    rw [relabel_edge, relabel_edge, relabel_edge, Perm.mul_apply]
  cases x with
  | left x => exact congrArg left (he x)
  | right x => exact congrArg right (he x)
  | mid t a => rw [change_mid, change_mid, change_mid, changeCuffs_mul]

theorem change_one (x : Surface) : change 1 x = x := by
  have he (z : Theta) : relabel (1 : Perm (Fin 3)) z = z := by
    obtain ⟨i, t, rfl⟩ := cases_edge _ z
    rw [relabel_edge, Perm.one_apply]
  cases x with
  | left x => exact congrArg left (he x)
  | right x => exact congrArg right (he x)
  | mid t a => rw [change_mid, changeCuffs_one]

theorem change_degree (x : Surface) : Surface.degree (change g x) = Surface.degree x := by
  cases x with
  | left x => exact relabel_dim _ x
  | right x => exact relabel_dim _ x
  | mid t a =>
    rw [change_mid]
    exact congrArg (1 + ·) (changeCuffs_degree g a)

/-- The symmetric group permutes the points of the surface. -/
def surfaceAction : Perm (Fin 3) →* Perm Surface :=
  permutations (fun u ↦ change u) change_one change_mul

theorem surfaceAction_apply (x : Surface) : surfaceAction g x = change g x := rfl

end TopologyByExample.FiveLetters
