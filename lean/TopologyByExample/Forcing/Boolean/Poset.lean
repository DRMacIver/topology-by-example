/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Small
public import TopologyByExample.Forcing.Boolean.Presentation
public import TopologyByExample.Forcing.Boolean.CCC

/-!
# A forcing poset from a complete Boolean algebra

The positive cone is a dense presentation with its original order. Coding
it as a forcing poset of the universe and taking the small completion gives
back the original algebra, including its countable chain condition.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

open OrderDual

namespace BooleanForcing

/-- The positive elements with smaller elements stronger. -/
def Positive (B : Type u) [CompleteBooleanAlgebra B] := {b : B // b ≠ ⊥}

variable {B : Type u} [CompleteBooleanAlgebra B]

instance : PartialOrder (Positive B) := inferInstanceAs (PartialOrder {b : B // b ≠ ⊥})

/-- A positive element as a Boolean value. -/
def val (b : Positive B) : B := b.val

theorem val_ne_bot (b : Positive B) : val b ≠ ⊥ := b.property

theorem val_injective : Function.Injective (@val B _) := fun _ _ h => Subtype.ext h

theorem presentation : RO.IsPresentation (@val B _) where
  positive := val_ne_bot
  mono := fun _ _ h => h
  compatible a b h := ⟨⟨_, h⟩, inf_le_left, inf_le_right⟩
  reduction a ha := by
    refine ⟨⟨_, ha⟩, fun b hb => ?_⟩
    rw [inf_eq_left.mpr (show val b ≤ a from hb)]
    exact val_ne_bot b

/-- Regular open completion of the positive cone. -/
def positiveIso (B : Type u) [CompleteBooleanAlgebra B] : RO (Positive B) ≃o B :=
  presentation.iso fun a ha => ⟨⟨a, ha⟩, le_rfl⟩

theorem positiveIso_principal (a : Positive B) :
    positiveIso B (RO.principal a) = val a :=
  presentation.hom_principal a

variable [Nontrivial B]

instance : OrderTop (Positive B) where
  top := ⟨⊤, top_ne_bot⟩
  le_top a := show val a ≤ ⊤ from le_top

/-- The positive cone coded as a forcing over the universe. -/
def poset (B : Type u) [CompleteBooleanAlgebra B] [Nontrivial B] :
    ForcingPoset (Set.univ : Set ZFSet.{u}) :=
  univPosetOfPreorder (Positive B)ᵒᵈ

/-- Coding a Lean preorder as a forcing poset is reversible. In the
library's `Conditions` convention, larger is stronger on both sides. -/
def codeIso (P : Type u) [Preorder P] [OrderBot P] :
    P ≃o (univPosetOfPreorder P).Conditions where
  toEquiv := Equiv.ofBijective (fun a => ⟨preorderCode a, preorderCode_mem_preorderConditions _⟩)
    ⟨fun _ _ h => preorderCode_injective (congrArg Subtype.val h), by
      rintro ⟨p, hp⟩
      obtain ⟨a, rfl⟩ := mem_preorderConditions.mp hp
      exact ⟨a, rfl⟩⟩
  map_rel_iff' := by
    intro a b
    exact univPosetOfPreorder_le_iff (a := b) (b := a)

/-- The complete algebra recovered from the coded poset. -/
def valuesIso (B : Type u) [CompleteBooleanAlgebra B] [Nontrivial B] :
    (poset B).Values ≃o B :=
  (RO.congr (codeIso (Positive B)ᵒᵈ).symm.dual).trans (positiveIso B)

/-- The same isomorphism with both algebras in the original universe. -/
def smallIso (B : Type u) [CompleteBooleanAlgebra B] [Nontrivial B] :
    (poset B).SmallValues ≃o B :=
  (poset B).smallValuesIso.trans (valuesIso B)

/-- The positive cone gives a ccc forcing in the sense of the poset library. -/
theorem hasCCC (hc : BooleanCCC B) :
    HasCCC (Set.univ : Set ZFSet.{u}) (poset B) := by
  apply hasCCC_univPosetOfPreorder
  intro s hs
  let f (a : (Positive B)ᵒᵈ) := val (ofDual a)
  apply Set.countable_of_injective_of_countable_image (f := f)
    (show Function.Injective f from fun _ _ h => val_injective h).injOn
  apply hc
  · rintro _ ⟨a, _, rfl⟩
    exact val_ne_bot _
  · rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩ hne
    rw [disjoint_iff]
    by_contra hn
    exact hs a ha b hb (ne_of_apply_ne f hne)
      ⟨toDual (⟨_, hn⟩ : Positive B), inf_le_left, inf_le_right⟩

end BooleanForcing

end TopologyByExample.Forcing
