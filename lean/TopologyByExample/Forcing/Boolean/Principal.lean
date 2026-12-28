/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.GermMap

/-!
# Reading and fixing principal germs

It suffices to check equality of labels at each point and preservation
of the check names. An earlier name is then fixed whenever its Boolean
values at the earlier cut are recovered by the projection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ForcingPoset

open TransitiveModel Filter

variable {M : CTM.{u}} {P Q : ForcingPoset M.carrier} {S T : ZFSet.{u}}
  {f : BoundedLatticeHom Q.completion P.completion}

/-- The filter of input generics used at one output generic. -/
abbrev germFilter (f : BoundedLatticeHom Q.completion P.completion) (x : P.Generics) :=
  Q.truthFilter (x.property.point.comp f)

namespace GermMap

/-- Pointwise identification of germs plus the action on constant names
determines a map preserving Boolean equality. -/
def ofLabels (hs : S ∈ M.carrier) (L : Q.ElementName S → P.ElementName T)
    (he : ∀ a b (x : P.Generics), (L a).eval x = (L b).eval x ↔
      ∀ᶠ y in germFilter f x, a.eval y = b.eval y)
    (hc : ∀ z, ∀ hz : z ∈ S, ∀ x, (L (ElementName.const Q hs hz)).eval x = z) :
    GermMap f S T where
  label := L
  equal a b := by
    refine eq_of_point fun G hg ↦ ?_
    exact (Name.point_equal _ _ hg).trans ((he a b ⟨G, hg⟩).trans (a.eventually_eq _ _))
  fixed := by
    intro a x z h
    obtain ⟨y, hy⟩ := h.exists
    have hz : z ∈ S := hy ▸ a.mem y
    exact ((he a (ElementName.const Q hs hz) x).mpr
      (h.mono fun _ h ↦ h.trans (ElementName.eval_const hs hz _).symm)).trans (hc _ hz _)

variable (A : GermMap f S T)

/-- Each comparison of input names eventually agrees with the comparison
of their labels, including when they are different. -/
theorem compare (a b : Q.ElementName S) (x : P.Generics) :
    ∀ᶠ y in germFilter f x, a.eval y = b.eval y ↔ (A.label a).eval x = (A.label b).eval x := by
  by_cases e : (A.label a).eval x = (A.label b).eval x
  · exact ((A.eq_iff a b x).mp e).mono fun _ h ↦ iff_of_true h e
  exact ((A.ne_iff a b x).mp e).mono fun _ h ↦ iff_of_false h e

/-- A projection fixing the Boolean values of an earlier reading also
fixes the resulting variable name pointwise. -/
theorem earlier (hs : S ∈ M.carrier) (a : Q.ElementName S) (b : P.ElementName S)
    (he : ∀ z, ∀ hz : z ∈ M.carrier,
      f (a.name.equal (Q.checkName hz)) = b.name.equal (P.checkName hz))
    (x : P.Generics) : (A.label a).eval x = b.eval x := by
  have hz := trans hs (b.mem x)
  apply A.fixed
  have hh := a.eventually_eq (ElementName.const Q hs (b.mem x)) (x.property.point.comp f)
  rw [BoundedLatticeHom.comp_apply, show (ElementName.const Q hs (b.mem x)).name =
    Q.checkName hz from rfl, he, Name.point_equal, Name.eval_checkName] at hh
  exact (hh.mpr rfl).mono fun y h ↦ h.trans (ElementName.eval_const _ _ y)

end GermMap

end TopologyByExample.Forcing.ForcingPoset
