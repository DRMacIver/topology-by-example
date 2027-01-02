/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.AtomPreservation
public import TopologyByExample.Forcing.Logic.Invariance
public import TopologyByExample.Forcing.Logic.SingletonCopies
public import TopologyByExample.Forcing.Logic.ChoicePresentations

/-!
# Forcing the weak ordinal test by a change of membership

Starting with any ZF model, even one without Choice, the changed
structure has the same fourteen answers and the same choice functions
axiom. Every set is the image of a transitive set of transitive sets.
It need not be the image of a well-ordered ordinal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}}


open scoped Switch
open AxiomSystem

namespace AtomCoding

variable [M.Has .extensionality] [M.Has .pairing] [M.Has .union] [M.Has .powerset]
  [M.Has .separation]
variable [M.Has .foundation] [M.Has .replacement]

omit [M.Has .powerset] [M.Has .replacement] in
theorem injection : (world M).MapDef (atom (M := M)) := by
  have hd (N : MembershipModel.{u}) (e : N.Domain) : N.RelDef (AtomAt N e) := by
    set_definable
  exact (hd (world M) M.empty).congr fun x a => (atom_iff (M := M)).trans eq_comm

theorem copies : (exchange M).model.AtomSurjections :=
  atomSurjections_of_injection (M := (exchange M).model) (F := atom (M := M))
    (injection (M := M)) (fun {_ _} => atom_inj) (self (M := M))

end AtomCoding

theorem Agrees.withCollection {N : MembershipModel.{u}} (h : N.Agrees M)
    (hm : M.Models withCollection.theory) : N.Models withCollection.theory := by
  obtain ⟨h₀, h₁⟩ := (M.models_add _ _).mp hm
  exact (N.models_add _ _).mpr
    ⟨h.withoutFoundation h₀, (h .collection (by decide) (by decide)).mpr h₁⟩

theorem models_legacyZFC_drop_foundation :
    M.Models (legacyZFC.drop .foundation).theory ↔
      M.Models zfWithoutFoundation.theory ∧ M.Holds zfcChoice := by
  rw [← models_drop_foundation]
  constructor
  · intro h
    refine ⟨h.restrict ?_, h _ (.inl ⟨.legacyOrdinalChoice, ⟨by decide, .inl rfl⟩, rfl⟩)⟩
    rintro φ (⟨a, ⟨hn, ha⟩, he⟩ | hφ)
    · exact .inl ⟨a, ⟨hn, .inr ha⟩, he⟩
    exact hφ.elim
  rintro ⟨h, hc⟩ φ (⟨a, ⟨hn, ha | ha⟩, he⟩ | hφ)
  · subst a
    exact M.profile_legacyOrdinalChoice.mpr hc φ he
  · exact h φ (.inl ⟨a, ⟨hn, ha⟩, he⟩)
  exact hφ.elim

open AtomCoding

/-- The original domain is retained, including any external enumeration. -/
theorem Models.atomCopy (h : M.Models zf.theory) :
    ∃ N : MembershipModel.{u}, N.Models (legacyZFC.drop .foundation).theory ∧
      ¬ N.Holds zfcFoundation ∧ N.AtomSurjections ∧ N.SameProfile M ∧
      (M.Enumerated → N.Enumerated) ∧
      ∀ p, SwitchInvariant.{u} p → (N.Holds p ↔ M.Holds p) := by
  have hb := zf_implies_expanded.models h
  have := hb.has .extensionality trivial
  have := hb.has .pairing trivial
  have := hb.has .union trivial
  have := hb.has .powerset trivial
  have := hb.has .separation trivial
  have := hb.has .replacement trivial
  have := hb.has .foundation trivial
  have := hb.has .infinity trivial
  obtain ⟨_, hw⟩ := exists_naturals (M := M)
  have hn := nonregular hw
  have a := hn.sameProfile
  have c := copies (M := M)
  have hr := (M.models_add _ _).mp h.reduct
  exact ⟨_, models_legacyZFC_drop_foundation.mpr ⟨a.axioms.withoutFoundation hr.1, c.legacy⟩,
    hn.no_foundation, c, a, (fun e => e), fun _ k => k.transfer hn⟩

end TopologyByExample.Forcing.MembershipModel
