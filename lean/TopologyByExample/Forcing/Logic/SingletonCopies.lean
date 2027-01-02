/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.OrdinalSurjections

/-!
# Why hereditary transitivity is too weak

A set of self-singletons is transitive and so is each of its elements.
If every set has a copy made of such objects then the old surjection
axiom is automatic. This argument makes no selection from an arbitrary
family of nonempty sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}}


/-- An object whose only member is itself. -/
def Quine (M : MembershipModel.{u}) (x : M.Domain) : Prop := ∀ y, y ∈ x ↔ y = x

derive_membership Quine

/-- Every set is the image of a set of self-singletons. -/
def AtomSurjections (M : MembershipModel.{u}) : Prop :=
  ∀ X, ∃ A, (∀ x ∈ A, M.Quine x) ∧ ∃ f, M.Onto A X f

derive_membership AtomSurjections

theorem Quine.transitive {x : M.Domain} (hx : M.Quine x) : M.TransitiveSet x := by
  intro y hy
  obtain rfl := (hx y).mp hy
  exact subset_refl _

theorem Quine.not_ordinal {x : M.Domain} (hx : M.Quine x) : ¬ M.Ordinal x :=
  fun ho => ho.not_self ((hx x).mpr rfl)

theorem weakOrdinal_of_atoms {A : M.Domain} (ha : ∀ x ∈ A, M.Quine x) :
    M.WeakOrdinal A := by
  refine ⟨fun x hx y hy => ?_, fun _ e => (ha _ e).transitive⟩
  exact ((ha _ hx _).mp hy).symm ▸ hx

theorem AtomSurjections.legacy (h : M.AtomSurjections) : M.Holds zfcChoice := by
  apply holds_ordinalChoice.mpr
  intro X
  obtain ⟨A, ha, he⟩ := h X
  exact ⟨A, weakOrdinal_of_atoms ha, he⟩

variable [M.Has .extensionality] [M.Has .pairing] [M.Has .union] [M.Has .powerset]
  [M.Has .separation]
variable [M.Has .replacement]

theorem atomSurjections_of_injection {F : M.Domain → M.Domain}
    (hd : M.MapDef F) (hi : ∀ {x y}, F x = F y → x = y) (ha : ∀ x, M.Quine (F x)) :
    M.AtomSurjections := by
  intro X
  obtain ⟨A, e⟩ := hd.image X
  have hs : ∀ a ∈ A, M.Quine a := by
    intro a h
    obtain ⟨x, _, rfl⟩ := (e _).mp h
    exact ha x
  have hr : M.RelDef fun a x => F x = a := RelDef.swap hd
  obtain ⟨f, hf, ef⟩ := hr.maps A X (fun a ha => (e a).mp ha)
    (fun _ _ _ _ _ _ k l => hi (k.trans l.symm))
  exact ⟨A, hs, f, hf, fun x hx => by
    have hm := (e (F x)).mpr ⟨x, hx, rfl⟩
    exact ⟨_, hm, (ef _ _).mpr ⟨hm, hx, rfl⟩⟩⟩

end TopologyByExample.Forcing.MembershipModel
