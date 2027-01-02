/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Poset.Automorphism
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Definability of renaming

The graph of a name permutation must be definable with the automorphism
itself as a variable. A single internal computation on a set closed
under subnames is a witness. The correctness argument uses induction on
the input name, with no assumption on the size of an orbit.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PosetAutomorphism

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveZF M] {P : ForcingPoset M}

/-- A single step in the computation of the name action. -/
def Step (D f F x : ZFSet.{u}) : Prop :=
  (∀ z ∈ apply F x, ∃ σ ∈ dom x, ∃ q ∈ D, ZFSet.pair σ q ∈ x ∧
    z = ZFSet.pair (apply F σ) (apply f q)) ∧
  (∀ σ ∈ dom x, ∀ q ∈ D, ZFSet.pair σ q ∈ x →
    ZFSet.pair (apply F σ) (apply f q) ∈ apply F x)

/-- A computation on a downward closed set of names. -/
def Renames (M : Set ZFSet.{u}) (D f x y : ZFSet.{u}) : Prop :=
  ∃ F ∈ M, x ∈ dom F ∧ y = apply F x ∧
    ∀ t ∈ dom F, dom t ⊆ dom F ∧ Step D f F t

theorem definable_renames (P : ForcingPoset M) :
    Definable3 M (Renames M P.P) := by
  have hp := P.P_mem
  unfold Renames Step
  zfdef

/-- The image of a name consists precisely of the renamed entries. -/
theorem mem_autName (π : PosetAutomorphism P) {x z : ZFSet.{u}} :
    z ∈ π.autName x ↔ ∃ σ q, ZFSet.pair σ q ∈ x ∧ q ∈ P.P ∧
      z = ZFSet.pair (π.autName σ) (apply π.fn q) :=
  π.toCompleteEmbedding.mem_mapName

/-- A definable computation agrees with the actual name action. -/
theorem renames_iff (π : PosetAutomorphism P) {x y : ZFSet.{u}} (hx : x ∈ M) :
    Renames M P.P π.fn x y ↔ y = π.autName x := by
  constructor
  · rintro ⟨F, _, hxF, rfl, h⟩
    clear hx
    induction hr : x.rank using WellFoundedLT.induction generalizing x with
    | ind α ih =>
      obtain ⟨hsub, h₁, h₂⟩ := h x hxF
      have he (σ) (hσ : σ ∈ dom x) : apply F σ = π.autName σ :=
        ih σ.rank (hr ▸ rank_lt_of_mem_dom hσ) (hsub hσ) rfl
      ext z
      rw [mem_autName]
      constructor
      · intro hz
        obtain ⟨σ, hσ, q, hq, hs, rfl⟩ := h₁ z hz
        exact ⟨σ, q, hs, hq, by rw [he _ hσ]⟩
      · rintro ⟨σ, q, hs, hq, rfl⟩
        have hd := mem_dom.mpr ⟨q, hs⟩
        rw [← he _ hd]
        exact h₂ σ hd q hq hs
  · rintro rfl
    obtain ⟨F, hF, hxF, hsub, he⟩ := π.toCompleteEmbedding.exists_mapNameGraph hx
    change ∀ t ∈ dom F, apply F t = π.autName t at he
    refine ⟨F, hF, hxF, (he x hxF).symm, fun t ht ↦ ⟨hsub t ht, ?_⟩⟩
    unfold Step
    rw [he _ ht]
    constructor
    · intro z hz
      obtain ⟨σ, q, hs, hq, rfl⟩ := π.mem_autName.mp hz
      have hd := mem_dom.mpr ⟨q, hs⟩
      exact ⟨σ, hd, q, hq, hs, by rw [he _ (hsub _ ht hd)]⟩
    · intro σ hσ q hq hs
      rw [he _ (hsub _ ht hσ)]
      exact π.mem_autName.mpr ⟨σ, q, hs, hq, rfl⟩

/-- A set coding a poset automorphism, with all quantifiers bounded. -/
def IsCode (P : ForcingPoset M) (f : ZFSet.{u}) : Prop :=
  IsBijection P.P P.P f ∧ apply f P.one = P.one ∧
    ∀ p ∈ P.P, ∀ q ∈ P.P, P.Le p q ↔ P.Le (apply f p) (apply f q)

theorem definable_isCode (P : ForcingPoset M) : Definable1 M (IsCode P) := by
  have hp := P.P_mem
  have ho := P.one_mem
  have hl := P.le_mem
  unfold IsCode IsBijection IsInjection IsSurjection ForcingPoset.Le
  zfdef

theorem isCode (π : PosetAutomorphism P) : IsCode P π.fn :=
  ⟨π.isBij, π.map_one, π.le_iff⟩

/-- Recover an automorphism from a code. -/
def ofCode {f : ZFSet.{u}} (hf : f ∈ M) (h : IsCode P f) : PosetAutomorphism P :=
  ⟨f, hf, h.1, h.2.1, h.2.2⟩

end TopologyByExample.Forcing.PosetAutomorphism
