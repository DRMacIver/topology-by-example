/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Theorems.ArtinianMarkedMoreClosed
import Mathlib.Tactic.NormNum

/-!
# Retaining all isolated points or all closed points

In a finite connected space without cut points one can thicken
the fibres over every point except the isolated points or every
point except the closed points. Both choices are invariant under
all homeomorphisms of the quotient.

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

variable [T0Space X] [Finite X] [PreconnectedSpace X]

omit [T0Space X] [Finite X] in
/-- In a non-discrete connected space no singleton is clopen. -/
theorem separate_ends (hd : ¬DiscreteTopology X) {x : X}
    (ho : IsOpen ({x} : Set X)) (hc : IsClosed ({x} : Set X)) : False := by
  have he := IsClopen.eq_univ ⟨hc, ho⟩ (singleton_nonempty x)
  apply hd
  apply discreteTopology_iff_isOpen_singleton.mpr
  intro y
  obtain rfl : y = x := mem_singleton_iff.mp (he.symm ▸ mem_univ y)
  exact ho

omit [Finite X] [PreconnectedSpace X] in
/-- A homeomorphism of the quotient that preserves the markers preserves
the sizes of a uniform family. Thus fixed-point-free actions lift. -/
theorem fixed_descends (h : IndiscreteFibres m p) {κ : Cardinal.{u}}
    (hr : ∀ x, m x ≠ 1 → m x = κ)
    (hs : ∀ (e : X ≃ₜ X) (x : X), m x = 1 → m (e x) = 1) :
    HomeomorphismFixedPointProperty Y → HomeomorphismFixedPointProperty X := by
  intro hf
  constructor
  intro e
  have hm (x) : m x = m (e x) := by
    by_cases hx : m x = 1
    · exact hx.trans (hs e x hx).symm
    have hy : m (e x) ≠ 1 := fun he ↦ hx (by simpa using hs e.symm _ he)
    exact (hr x hx).trans (hr _ hy).symm
  obtain ⟨x, hx, -⟩ := h.hfpp_iff.mp hf e hm
  exact ⟨x, hx⟩

omit [Finite X] [PreconnectedSpace X] in
/-- Over a rigid quotient any singleton fibre forces fixed points. -/
theorem fixed_rigid (h : IndiscreteFibres m p) {x : X} (hx : m x = 1)
    (hr : RigidSpace X) : HomeomorphismFixedPointProperty Y := by
  rw [h.hfpp_iff]
  intro e _
  exact ⟨x, by rw [hr.out e]; rfl, hx⟩

/-- Retain either all isolated points or all closed points, with a
uniform complementary fibre size. -/
theorem realize_ends (hd : ¬DiscreteTopology X) (hn : ¬HasCutPoint X)
    {κ : Cardinal.{u}} (hk : 3 ≤ κ) (A : Prop) :
    ∃ (Y : Type u) (_ : TopologicalSpace Y),
      Nonempty (SeparationQuotient Y ≃ₜ X) ∧ κ ≤ #Y ∧ (Finite Y ↔ κ < ℵ₀) ∧
      (ℵ₀ ≤ κ → #Y = κ) ∧ (HasIsolatedPoint Y ↔ A) ∧ (HasClosedPoint Y ↔ ¬A) ∧
      ¬HasCutPoint Y ∧ ¬AbelianHomeomorphismGroup Y ∧ (VanDouwenDSpace Y ↔ ¬A) ∧
      (CollectionwiseHausdorffSpace Y ↔ A ∨ CollectionwiseHausdorffSpace X) ∧
      (A → ℵ₀ < κ → PseudonormalSpace Y) ∧
      (LocallyInjectivelyPathConnectedSpace Y ↔ 𝔠 ≤ κ ∧ ¬A) ∧
      (HomeomorphismFixedPointProperty Y → HomeomorphismFixedPointProperty X) ∧
      (RigidSpace X → HomeomorphismFixedPointProperty Y) ∧
      (A → HasGenericPoint X → HomeomorphismFixedPointProperty Y) ∧
      (¬A → HasFocalPoint X → HomeomorphismFixedPointProperty Y) := by
  classical
  have : ArtinianSpace X := FiniteOpens.artinian FiniteOpens.of_finite
  obtain ⟨a, b, ha, hb, -, -⟩ := strict_endpoints hd
  let S (x : X) := (A ∧ IsOpen ({x} : Set X)) ∨ (¬A ∧ IsClosed ({x} : Set X))
  obtain ⟨Y, t, p, m, h, hs, hr, hm⟩ := with_marks S (lt_of_lt_of_le (by norm_num) hk)
  have ho (x : X) (hx : IsOpen ({x} : Set X)) : m x = 1 ↔ A := by
    have hnx : ¬IsClosed ({x} : Set X) := separate_ends hd hx
    simp [hs, S, hx, hnx]
  have hc (x : X) (hx : IsClosed ({x} : Set X)) : m x = 1 ↔ ¬A := by
    have hnx : ¬IsOpen ({x} : Set X) := fun hx' ↦ separate_ends hd hx' hx
    simp [hs, S, hx, hnx]
  obtain ⟨c, hmc⟩ : ∃ c, m c = κ := by
    by_cases hA : A
    · exact ⟨b, hr b fun e ↦ ((hc b hb).mp e) hA⟩
    exact ⟨a, hr a fun e ↦ hA ((ho a ha).mp e)⟩
  obtain ⟨hl, hf, he⟩ := size h hm ⟨c, hmc⟩
  refine ⟨Y, t, ⟨h.quotientHomeomorph⟩, hl, hf, he, ?_, ?_, no_cut h hn,
    nonabelian h (x := c) (hmc.symm ▸ hk), ?_, ?_, ?_,
    paths h ha (separate_ends hd ha) (ho a ha).mpr (fun x hx ↦ (ho x hx).mp) (hm a) hr,
    fixed_descends h hr ?_, ?_, ?_, ?_⟩
  · rw [h.endpoints.1]
    exact ⟨fun ⟨x, hx, h₁⟩ ↦ (ho x hx).mp h₁, fun hA ↦ ⟨a, ha, (ho _ ha).mpr hA⟩⟩
  · rw [h.endpoints.2]
    exact ⟨fun ⟨x, hx, h₁⟩ ↦ (hc x hx).mp h₁, fun hA ↦ ⟨b, hb, (hc _ hb).mpr hA⟩⟩
  · exact ⟨fun hy hA ↦ not_dSpace h hb (fun e ↦ ((hc b hb).mp e) hA) hy,
      fun hA ↦ dSpace h fun x hx ↦ (hc x hx).mpr hA⟩
  · by_cases hA : A
    · apply iff_of_true _ (Or.inl hA)
      apply h.collectionwiseHausdorff_iff.mpr
      intro x y z _ _ hy h₁ _ _
      exact False.elim (((hc y hy).mp h₁) hA)
    simpa only [hA, false_or] using cwh h (fun x hx ↦ (hc x hx).mpr hA)
  · intro hA hu
    apply pseudo h
    intro x hx
    rw [hr x fun e ↦ ((hc x hx).mp e) hA]
    exact hu
  · intro e x h₁
    apply (hs _).mpr
    rcases (hs x).mp h₁ with ⟨hA, hx⟩ | ⟨hA, hx⟩
    · exact Or.inl ⟨hA, by simpa using e.isOpenMap _ hx⟩
    exact Or.inr ⟨hA, by simpa using e.isClosedMap _ hx⟩
  · by_cases hA : A
    · exact fixed_rigid h ((ho a ha).mpr hA)
    exact fixed_rigid h ((hc b hb).mpr hA)
  · intro hA hg
    obtain ⟨x, hx⟩ := hg.out
    apply fixed_of_open h ha
    intro y hy
    have hya : y = a := (show x = y from (hx y).mem_open hy (mem_singleton y)).symm.trans
      ((hx a).mem_open ha (mem_singleton a))
    exact iff_of_true ((ho _ hy).mpr hA) hya
  intro hA hf
  obtain ⟨x, hx⟩ := hf.out
  apply fixed_of_closed h hb
  intro y hy
  have hyb : y = b := (show x = y from (hx y).mem_closed hy (mem_singleton y)).symm.trans
    ((hx b).mem_closed hb (mem_singleton b))
  exact iff_of_true ((hc _ hy).mpr hA) hyb

end TopologyByExample.MarkedFibres
