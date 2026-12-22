/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianInitialChains
public import TopologyByExample.Theorems.ArtinianProductActions
public import TopologyByExample.Theorems.ArtinianActions
import Mathlib.Topology.LocallyConstant.Basic
import Mathlib.SetTheory.Cardinal.Finite
import Mathlib.Tactic.TypeStar

/-!
# Distinguishing product factors by the chains at minimal points

Long vertical initial intervals map to vertical intervals. Applying this to
the inverse at the bottom of an image shows that the union of all minimal
layers is invariant. A pair of comparable points in one vertical line has
the same first coordinate in the image, by comparison with one such layer.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Function Set Topology TopologicalSpace

namespace TopologyByExample.InitialChains

open RigidChainProduct

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  [T0Space X] [T0Space Y]

private theorem exists_bottom [h : ArtinianSpace Y] (y : Y) :
    ∃ b : Y, b ⤳ y ∧ ∀ w : Y, w ⤳ b → w = b := by
  have : AlexandrovDiscrete Y := ArtinianSpace.alexandrov
  let U (z : Y) : Opens Y := ⟨nhdsKer {z}, isOpen_nhdsKer⟩
  obtain ⟨_, ⟨b, hb, rfl⟩, hmin⟩ :=
    h.exists_minimal (U '' {z | z ⤳ y}) ⟨_, y, specializes_rfl, rfl⟩
  refine ⟨b, hb, fun w hw ↦ ?_⟩
  have hle : U w ≤ U b := specializes_iff_nhdsKer_subset.mp hw
  have hrev : U b ≤ U w := hmin ⟨w, hw.trans hb, rfl⟩ hle
  exact (hw.antisymm (specializes_iff_nhdsKer_subset.mpr hrev)).eq

/-- A long chain with a linearly ordered principal open at each point
must be taken into a single vertical line. -/
theorem vertical [Finite X] (f : Fin (Nat.card X + 2) → Y)
    (hf : ∀ i j, f i ⤳ f j ↔ i ≤ j)
    (small : ∀ i y, y ⤳ f i → ∃ j, f j = y)
    (e : X × Y ≃ₜ X × Y) (x : X) (i j) : (e (x, f i)).1 = (e (x, f j)).1 := by
  have inj : Injective f := by
    intro a b h
    exact le_antisymm ((hf a b).mp (by rw [h])) ((hf b a).mp (by rw [h]))
  have linear (t) (p q : Y) (hp : p ⤳ f t) (hq : q ⤳ f t) : p ⤳ q ∨ q ⤳ p := by
    obtain ⟨a, rfl⟩ := small t _ hp
    obtain ⟨b, rfl⟩ := small t _ hq
    exact (le_total a b).imp (hf a b).mpr (hf b a).mpr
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

variable [ArtinianSpace Y] [Finite X]

private theorem image_min (s : InitialChains Y (Nat.card X))
    (e : X × Y ≃ₜ X × Y) (x : X) (b : Y) (hb : ∀ w, w ⤳ b → w = b) :
    ∀ u : Y, u ⤳ (e (x, b)).2 → u = (e (x, b)).2 := by
  let a := (e (x, b)).1
  let t := (e (x, b)).2
  obtain ⟨c, hc, hm⟩ := exists_bottom t
  suffices he : c = t by
    intro u hu
    exact (hm u (he.symm ▸ (show u ⤳ t from hu))).trans he
  obtain ⟨f, h0, hf, hall, small⟩ := s c hm
  have aux (i) (hi : f i ⤳ t) : (e.symm (a, f i)).2 = b := by
    have h : (a, f i) ⤳ e (x, b) := specializes_prod.mpr ⟨specializes_rfl, hi⟩
    have h' : e.symm (a, f i) ⤳ (x, b) := by simpa using h.map e.symm.continuous
    exact hb _ (specializes_prod.mp h').2
  by_contra hn
  have h₁ : f 1 ⤳ t := by
    rcases hall t hc with ⟨i, hi⟩ | h
    · rw [← hi]
      have hz : i ≠ 0 := fun h ↦ hn (h0.symm.trans ((congrArg f h.symm).trans hi))
      exact (hf _ _).mpr (Fin.one_le_of_ne_zero hz)
    · exact h 1
  have he := e.symm.injective (Prod.ext (vertical f hf small e.symm a 0 1)
    ((aux 0 (h0.symm ▸ hc)).trans (aux 1 h₁).symm))
  have hh : f 0 = f 1 := congrArg Prod.snd he
  have : (1 : Fin (Nat.card X + 2)) ≤ 0 := (hf _ _).mp (by rw [hh])
  exact one_ne_zero (le_antisymm this (Fin.zero_le _))

private theorem first_of_min (s : InitialChains Y (Nat.card X))
    (e : X × Y ≃ₜ X × Y) (x : X) {b : Y} (hb : ∀ w, w ⤳ b → w = b)
    {y : Y} (hy : b ⤳ y) : (e (x, b)).1 = (e (x, y)).1 := by
  let a := (e (x, y)).1
  let j := (e (x, b)).2
  let t := (e.symm (a, j)).2
  have hj := image_min s e x b hb
  have ht : ∀ w : Y, w ⤳ t → w = t := image_min s e.symm a j hj
  have h : e (x, b) ⤳ e (x, y) :=
    (specializes_prod.mpr ⟨specializes_rfl, hy⟩).map e.continuous
  have h₁ : e (x, b) ⤳ (a, j) :=
    specializes_prod.mpr ⟨(specializes_prod.mp h).1, specializes_rfl⟩
  have h₂ : (a, j) ⤳ e (x, y) :=
    specializes_prod.mpr ⟨specializes_rfl, (specializes_prod.mp h).2⟩
  have h₃ : (x, b) ⤳ e.symm (a, j) := by simpa using h₁.map e.symm.continuous
  have h₄ : e.symm (a, j) ⤳ (x, y) := by simpa using h₂.map e.symm.continuous
  have hh : (x, b) = e.symm (a, j) := Prod.ext
    (((specializes_prod.mp h₃).1.antisymm (specializes_prod.mp h₄).1).eq)
    (ht b (specializes_prod.mp h₃).2)
  have eq : e (x, b) = (a, j) := (congrArg e hh).trans (e.apply_symm_apply (a, j))
  rw [eq]

/-- In a connected Artinian second factor, sufficiently long initial
chains force every homeomorphism to preserve the family of vertical lines. -/
theorem preserves [PreconnectedSpace Y] (s : InitialChains Y (Nat.card X)) :
    PreservesLines X Y := by
  have : AlexandrovDiscrete Y := ArtinianSpace.alexandrov
  intro e x
  have lc : IsLocallyConstant (fun y ↦ (e (x, y)).1) := by
    intro U
    refine isOpen_iff_forall_specializes.mpr fun y z h hz ↦ ?_
    obtain ⟨b, hb, hm⟩ := exists_bottom y
    have he := (first_of_min s e x hm hb).symm.trans (first_of_min s e x hm (hb.trans h))
    change (e (x, y)).1 ∈ U
    rw [he]
    exact hz
  exact lc.apply_eq_of_preconnectedSpace

end TopologyByExample.InitialChains
