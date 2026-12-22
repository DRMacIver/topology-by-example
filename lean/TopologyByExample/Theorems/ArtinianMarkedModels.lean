/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianMarked
import Mathlib.Tactic.NormNum

/-!
# Preserving selected points of a finite Kolmogorov quotient

In a connected finite T₀ space without a focal point, marking at most one
isolated and one closed point determines both the homeomorphism fixed-point
property and the available closed singleton fibres.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample.MarkedFibres

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
  {m : X → Cardinal.{u}} {p : Y → X}

/-- Properties realised by retaining at most two singleton fibres of a
prescribed T₀ quotient. -/
structure Realizes (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y]
    (κ : Cardinal.{u}) (A B : Prop) : Prop where
  /-- The quotient is the prescribed T₀ space. -/
  quotient : Nonempty (SeparationQuotient Y ≃ₜ X)
  /-- The size is at least that of the prescribed large fibre. -/
  lower : κ ≤ #Y
  /-- The space is finite precisely for a finite parameter. -/
  finite : Finite Y ↔ κ < ℵ₀
  /-- At infinite parameters the large fibre determines the size. -/
  size : ℵ₀ ≤ κ → #Y = κ
  /-- An isolated point is retained as prescribed. -/
  isolated : HasIsolatedPoint Y ↔ A
  /-- A closed point is retained as prescribed. -/
  closed : HasClosedPoint Y ↔ B
  /-- Existence of a cut point agrees with the quotient. -/
  cut : HasCutPoint Y ↔ HasCutPoint X
  /-- Exactly the spaces with a retained point force fixed points. -/
  fixed : HomeomorphismFixedPointProperty Y ↔ A ∨ B
  /-- A large fibre provides noncommuting symmetries. -/
  nonabelian : ¬AbelianHomeomorphismGroup Y
  /-- There is at most one closed point. -/
  cwh : CollectionwiseHausdorffSpace Y
  /-- Without a closed point, uncountable large fibres give pseudonormality. -/
  pseudo : ℵ₀ < κ → ¬B → PseudonormalSpace Y
  /-- Without an isolated point, continuum-sized or larger fibres give
  local injective path connectedness. -/
  paths : 𝔠 ≤ κ → ¬A → LocallyInjectivelyPathConnectedSpace Y

variable [T0Space X]

private theorem marked_fixed (h : IndiscreteFibres m p)
    {a b : X} (ha : IsOpen ({a} : Set X)) (hb : IsClosed ({b} : Set X))
    {A B : Prop} (hs : ∀ x, m x = 1 ↔ (A ∧ x = a) ∨ (B ∧ x = b))
    (ho : ∀ x, IsOpen ({x} : Set X) → (m x = 1 ↔ A ∧ x = a))
    (hc : ∀ x, IsClosed ({x} : Set X) → (m x = 1 ↔ B ∧ x = b)) :
    HomeomorphismFixedPointProperty Y ↔ A ∨ B := by
  rw [h.hfpp_iff]
  constructor
  · intro hfix
    obtain ⟨x, -, hx⟩ := hfix (Homeomorph.refl _) (fun _ ↦ rfl)
    exact ((hs x).mp hx).imp And.left And.left
  intro hm d hd
  rcases hm with hA | hB
  · have h₁ := (ho a ha).mpr ⟨hA, rfl⟩
    have h₂ : IsOpen ({d a} : Set X) := by simpa using d.isOpenMap _ ha
    exact ⟨a, ((ho _ h₂).mp ((hd a).symm.trans h₁)).2, h₁⟩
  have h₁ := (hc b hb).mpr ⟨hB, rfl⟩
  have h₂ : IsClosed ({d b} : Set X) := by simpa using d.isClosedMap _ hb
  exact ⟨b, ((hc _ h₂).mp ((hd b).symm.trans h₁)).2, h₁⟩

variable [Finite X] [PreconnectedSpace X]

/-- Independently retain one isolated point, one closed point, both or neither
when the base has no cut point. If it has one, retain both and include a cut
point. All other fibres have the indicated size. -/
theorem realize [HasIsolatedPoint X] [HasClosedPoint X] (hn : ¬HasFocalPoint X)
    {κ : Cardinal.{u}} (hk : 3 ≤ κ) (A B : Prop) (hcut : HasCutPoint X → A ∧ B) :
    ∃ (Y : Type u) (_ : TopologicalSpace Y), Realizes X Y κ A B := by
  classical
  have : ArtinianSpace X := FiniteOpens.artinian FiniteOpens.of_finite
  obtain ⟨a, b, c, ha, hb, hc, hcb, hkeep⟩ := choose_marks hn
  let m (x : X) := if (A ∧ x = a) ∨ (B ∧ x = b) then (1 : Cardinal.{u}) else κ
  have hk' : 1 < κ := lt_of_lt_of_le (by norm_num) hk
  have hp (x) : 0 < m x := by
    dsimp [m]
    split
    · exact zero_lt_one
    · exact zero_lt_one.trans hk'
  have hs (x) : m x = 1 ↔ (A ∧ x = a) ∨ (B ∧ x = b) := by
    unfold m
    split
    · exact iff_of_true rfl ‹_›
    · exact iff_of_false hk'.ne' ‹_›
  have ho (x : X) (hx : IsOpen ({x} : Set X)) : m x = 1 ↔ A ∧ x = a := by
    have he : x ≠ b := fun e ↦ no_clopen hn x hx (e.symm ▸ hb)
    simp [hs, he]
  have hcl (x : X) (hx : IsClosed ({x} : Set X)) : m x = 1 ↔ B ∧ x = b := by
    have he : x ≠ a := fun e ↦ no_clopen hn x (e.symm ▸ ha) hx
    simp [hs, he]
  have hm (x) (hx : m x ≠ 1) : m x = κ := ite_eq_right (mt (hs x).mpr hx)
  have hmc := hm c fun he ↦ hcb (((hcl c hc).mp he).2)
  obtain ⟨Y, t, p, h⟩ := IndiscreteFibres.exists_with_sizes m hp
  obtain ⟨hl, hf, he⟩ := size h (κ := κ)
    (fun x ↦ by
      dsimp [m]
      split
      · exact hk'.le
      · exact le_rfl) ⟨c, hmc⟩
  refine ⟨Y, t, ⟨⟨h.quotientHomeomorph⟩, hl, hf, he, ?_, ?_, ?_,
    marked_fixed h ha hb hs ho hcl, nonabelian h (x := c) (hmc.symm ▸ hk), ?_, ?_, ?_⟩⟩
  · rw [h.endpoints.1]
    exact ⟨fun ⟨x, hx, h₁⟩ ↦ ((ho x hx).mp h₁).1,
      fun hA ↦ ⟨a, ha, (ho _ ha).mpr ⟨hA, rfl⟩⟩⟩
  · rw [h.endpoints.2]
    exact ⟨fun ⟨x, hx, h₁⟩ ↦ ((hcl x hx).mp h₁).1,
      fun hB ↦ ⟨b, hb, (hcl _ hb).mpr ⟨hB, rfl⟩⟩⟩
  · rw [h.cut_iff]
    constructor
    · rintro ⟨_, x, hx, -⟩
      exact ⟨x, hx⟩
    intro hX
    obtain ⟨hA, hB⟩ := hcut hX
    rcases hkeep hX with hx | hx
    · exact ⟨inferInstance, a, hx, (ho _ ha).mpr ⟨hA, rfl⟩⟩
    exact ⟨inferInstance, b, hx, (hcl _ hb).mpr ⟨hB, rfl⟩⟩
  · apply h.collectionwiseHausdorff_iff.mpr
    intro x y z _ _ hy h₁ hz h₂
    exact ((hcl y hy).mp h₁).2.trans ((hcl z hz).mp h₂).2.symm
  · intro hu hB
    apply h.pseudonormal_iff.mpr
    intro x y z _ _ _ hsmall
    obtain ⟨w, hyw, hw⟩ := closed_above y
    have h₁ := hm w fun h' ↦ hB (((hcl w hw).mp h').1)
    exact False.elim (hu.not_ge (h₁ ▸ hsmall w hyw))
  intro hl hA
  apply h.local_paths_iff.mpr
  intro x hx hsmall
  have h₁ := hm x fun h' ↦ hA (((ho x hx).mp h').1)
  exact False.elim (hl.not_gt (h₁ ▸ hsmall))

end TopologyByExample.MarkedFibres
