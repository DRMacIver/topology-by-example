/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianStem
public import TopologyByExample.Theorems.ArtinianProductActions
import Mathlib.SetTheory.Cardinal.Finite
import Mathlib.Tactic.TypeStar

/-!
# Long initial chains force preservation of vertical lines

An initial chain longer than the whole first factor has to map to
a vertical line. Apply this also to the inverse to see that the
bottom layer is invariant. Projection to this layer recovers the
first coordinate everywhere.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Function

namespace TopologyByExample.InitialChain

open RigidChainProduct

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] [T0Space X] [T0Space Y]
  [Finite X]

omit [T0Space Y] [Finite X] in
private theorem lines_of_bottom (b : Y) (hb : ∀ y : Y, b ⤳ y)
    (h : ∀ (e : X × Y ≃ₜ X × Y) x, (e (x, b)).2 = b) : PreservesLines X Y := by
  intro e x y z
  have aux (u : Y) : (e (x, b)).1 = (e (x, u)).1 := by
    have h₁ : (x, b) ⤳ (x, u) := specializes_prod.mpr ⟨specializes_rfl, hb _⟩
    apply Inseparable.eq
    have h₁' : e (x, b) ⤳ e (x, u) := h₁.map e.continuous
    apply Specializes.antisymm (specializes_prod.mp h₁').1
    let a := (e (x, u)).1
    have h₂ : (a, b) ⤳ e (x, u) := specializes_prod.mpr ⟨specializes_rfl, hb _⟩
    have h₃ : e.symm (a, b) ⤳ (x, u) := by simpa using h₂.map e.symm.continuous
    have h₄ : e.symm (a, b) ⤳ (x, b) := specializes_prod.mpr
      ⟨(specializes_prod.mp h₃).1, (h e.symm a).symm ▸ specializes_rfl⟩
    have h₅ : (a, b) ⤳ e (x, b) := by simpa using h₄.map e.continuous
    exact (specializes_prod.mp h₅).1
  exact (aux y).symm.trans (aux z)

/-- A sufficiently long initial chain in the second factor distinguishes
the vertical lines of a product with a finite T₀ space. -/
theorem preserves (s : InitialChain Y (Nat.card X)) : PreservesLines X Y := by
  obtain ⟨f, hf, hall⟩ := s
  have inj : Injective f := by
    intro i j h
    exact le_antisymm ((hf i j).mp (by rw [h])) ((hf j i).mp (by rw [h]))
  have hb (y : Y) : f 0 ⤳ y := by
    rcases hall y with ⟨i, rfl⟩ | h
    · exact (hf _ _).mpr (Fin.zero_le _)
    · exact h _
  have small (i) (y : Y) (h : y ⤳ f i) : ∃ j, f j = y := by
    rcases hall y with hy | hy
    · exact hy
    · exact ⟨i, ((hy i).antisymm h).eq⟩
  have linear (i) (p q : Y) (hp : p ⤳ f i) (hq : q ⤳ f i) : p ⤳ q ∨ q ⤳ p := by
    obtain ⟨a, rfl⟩ := small i _ hp
    obtain ⟨b, rfl⟩ := small i _ hq
    exact (le_total a b).imp (hf a b).mpr (hf b a).mpr
  have first (e : X × Y ≃ₜ X × Y) (x : X) (i j) : (e (x, f i)).1 = (e (x, f j)).1 := by
    have either (a b) :
        (e (x, f a)).1 = (e (x, f b)).1 ∨ (e (x, f a)).2 = (e (x, f b)).2 := by
      rcases le_total a b with h | h
      · exact share_coordinate_of_specializes e x ((hf _ _).mpr h) (linear b)
      · exact (share_coordinate_of_specializes e x ((hf _ _).mpr h) (linear a)).imp Eq.symm Eq.symm
    by_contra hne
    have he := (either i j).resolve_left hne
    have same (t) : (e (x, f t)).2 = (e (x, f j)).2 := by
      rcases either t j with h | h
      · exact ((either t i).resolve_left fun hh ↦ hne (hh.symm.trans h)).trans he
      · exact h
    have hi : Injective (fun t ↦ (e (x, f t)).1) := fun u v huv ↦
      inj (congrArg Prod.snd (e.injective (Prod.ext huv ((same u).trans (same v).symm))))
    have := Nat.card_le_card_of_injective _ hi
    rw [Nat.card_fin] at this
    omega
  apply lines_of_bottom (f 0) hb
  intro e x
  let a := (e (x, f 0)).1
  have aux (i) (hi : f i ⤳ (e (x, f 0)).2) : (e.symm (a, f i)).2 = f 0 := by
    have h : (a, f i) ⤳ e (x, f 0) := specializes_prod.mpr ⟨specializes_rfl, hi⟩
    have h' : e.symm (a, f i) ⤳ (x, f 0) := by simpa using h.map e.symm.continuous
    exact ((specializes_prod.mp h').2.antisymm (hb _)).eq
  by_contra hn
  have h₁ : f 1 ⤳ (e (x, f 0)).2 := by
    rcases hall (e (x, f 0)).2 with ⟨i, hi⟩ | h
    · rw [← hi]
      have hz : i ≠ 0 := fun h ↦ hn (hi.symm.trans (congrArg f h))
      exact (hf _ _).mpr (Fin.one_le_of_ne_zero hz)
    · exact h 1
  have he := e.symm.injective (Prod.ext (first e.symm a 0 1)
    ((aux 0 (hb _)).trans (aux 1 h₁).symm))
  exact zero_ne_one (inj (congrArg Prod.snd he))

end TopologyByExample.InitialChain
