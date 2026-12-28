/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiveLetters.Universal
public import TopologyByExample.Spaces.FiveLetters.Coinvariants
public import TopologyByExample.Spaces.Octagon.Relations
import Mathlib.Data.Finset.NoncommProd

/-!
# The total space has vanishing first homology

An abelian quotient of the split extension kills the base group.
On each surface group it is invariant under the stabiliser of the
triple. The resulting invariance under the full symmetric group
annihilates first homology on that surface.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Function Equiv

namespace TopologyByExample.FiveLetters

open CWOctagon CWOctagon.Bridge SemidirectProduct

variable {B : Type*} [CommGroup B]

theorem surface_vanish (f : SurfaceGroup →* B)
    (h : ∀ (g : Perm (Fin 3)) a, f (groupAction g a) = f a) (a : SurfaceGroup) :
    f a = 1 := by
  obtain ⟨l, hl⟩ := period_factor f
  have hi (g : Perm (Fin 3)) (x : H Surface 1) : l (hmap (change g) 1 x) = l x := by
    obtain ⟨b, rfl⟩ := period_onto (left (left ()) : Surface) x
    rw [← period_action, hl, hl, h]
  exact Additive.ofMul.injective ((hl a).symm.trans (coinvariants l hi _))

theorem base_vanish (f : BaseGroup →* B) (g : BaseGroup) : f g = 1 := by
  obtain ⟨l, hl⟩ := period_factor f
  have := Octagon.vanish_one
  have he : l (period g) = 0 := by rw [Subsingleton.elim (period g) 0, map_zero]
  exact Additive.ofMul.injective ((hl g).symm.trans he)

variable (f : Deck →* B)

theorem inl_invariant (g : BaseGroup) (n : Kernel) :
    f (inl (conjugation g n)) = f (inl n) := by
  rw [inl_aut, map_mul, map_mul, map_inv, map_inv, mul_comm (f (inr g)), mul_inv_cancel_right]

theorem single_vanish (s : Triple) (a : SurfaceGroup) :
    f (inl (Pi.mulSingle s a)) = 1 := by
  let J := MonoidHom.mulSingle (fun _ : Triple ↦ SurfaceGroup) s
  apply surface_vanish ((f.comp inl).comp J) _ a
  intro u b
  obtain ⟨g, hs, hu⟩ := action_rich.stabilizer s u
  have he := inl_invariant f g (Pi.mulSingle s b)
  rw [conjugation_single, hs, hu] at he
  exact he

theorem kernel_vanish (n : Kernel) : f (inl n) = 1 := by
  have he : f.comp inl = (1 : Kernel →* B) :=
    MonoidHom.pi_ext fun i x ↦ single_vanish f i x
  exact DFunLike.congr_fun he n

theorem deck_vanish (a : Deck) : f a = 1 := by
  rw [← inl_left_mul_inr_right a, map_mul, kernel_vanish, one_mul]
  exact base_vanish (f.comp inr) _

theorem trivial_first : TrivialFirstHomologySpace Space := by
  have := path_connected
  let A := Group.Abelianization (FundamentalGroup Space point)
  let F := Group.Abelianization.of.comp fundamental.toMonoidHom
  have h (z : A) : z = 1 := by
    obtain ⟨g, rfl⟩ := Group.Abelianization.surjective_of _ z
    obtain ⟨a, rfl⟩ := fundamental.surjective g
    exact deck_vanish F a
  have : Subsingleton (Group.Abelianization (FundamentalGroup Space point)) :=
    ⟨fun z w ↦ (h z).trans (h w).symm⟩
  have : Subsingleton (Multiplicative (H Space 1)) :=
    (hurewiczH1 point).symm.toEquiv.subsingleton
  exact ⟨Equiv.subsingleton Multiplicative.ofAdd⟩

end TopologyByExample.FiveLetters
