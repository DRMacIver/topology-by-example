/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Attachment

/-!
# Gluing with a parameter

The same family of cells crossed with a simplicial parameter
is attached along the product of its boundary inclusion.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

variable {A A' B B' Z : SSet.{0}} {j : A ⟶ A'} {e : B ⟶ B'} {I : Type}

theorem mono_prod_left (e : B ⟶ B') [Mono e] (K : SSet.{0}) : Mono (K ◁ e) := by
  rw [NatTrans.mono_iff_mono_app]
  intro n
  rw [mono_iff_injective]
  intro x y h
  have h₁ := congrArg Prod.fst h
  exact Prod.ext h₁ ((mono_iff_injective (e.app n)).mp inferInstance (congrArg Prod.snd h))

namespace Attachment

variable (D : Attachment j e I) (K : SSet.{0})

/-- Product of an attachment with a fixed simplicial parameter. -/
def under : Attachment (K ◁ j) (K ◁ e) I where
  face i := K ◁ D.face i
  cell i := K ◁ D.cell i
  comm i := by rw [← whiskerLeft_comp, ← whiskerLeft_comp, D.comm]
  cover := by
    rintro n ⟨k, x⟩
    rcases D.cover x with ⟨y, rfl⟩ | ⟨i, y, rfl⟩
    · exact Or.inl ⟨(k, y), rfl⟩
    · exact Or.inr ⟨i, (k, y), rfl⟩
  meets := by
    rintro n i ⟨k, x⟩ ⟨l, y⟩ h
    obtain ⟨z, rfl⟩ := D.meets i x y (congrArg Prod.snd h)
    exact ⟨(k, z), rfl⟩
  single := by
    rintro n i t ⟨k, x⟩ ⟨l, y⟩ hx h
    have ha : ¬ ∃ z, j.app n z = x := by
      rintro ⟨z, rfl⟩
      exact hx ⟨(k, z), rfl⟩
    obtain ⟨rfl, rfl⟩ := D.single i t x y ha (congrArg Prod.snd h)
    have he : k = l := congrArg Prod.fst h
    exact ⟨rfl, Prod.ext he rfl⟩

theorem glue_under [Mono e] (u : K ⊗ B ⟶ Z) (v : I → (K ⊗ A' ⟶ Z))
    (h : ∀ i, K ◁ D.face i ≫ u = K ◁ j ≫ v i) :
    ∃ t : K ⊗ B' ⟶ Z, K ◁ e ≫ t = u ∧ ∀ i, K ◁ D.cell i ≫ t = v i := by
  let := mono_prod_left e K
  exact (D.under K).glue u v h

theorem ext_under {u v : K ⊗ B' ⟶ Z} (h : K ◁ e ≫ u = K ◁ e ≫ v)
    (hc : ∀ i, K ◁ D.cell i ≫ u = K ◁ D.cell i ≫ v) : u = v :=
  (D.under K).ext h hc

end Attachment

end TopologyByExample.CellLike
