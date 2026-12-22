/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianMarkedLayers
public import TopologyByExample.Theorems.ArtinianMarkedCutBase
public import TopologyByExample.Theorems.ArtinianMarkedInfiniteThree

/-!
# Retaining whole sets of endpoints on an infinite quotient

All closed points may be retained together with all non-closed
isolated points or with none of those. A single middle point can
be used to force a fixed point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample.MarkedFibres.InfiniteBase

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
  {m : X → Cardinal.{u}} {p : Y → X}

variable [ArtinianSpace X]

/-- All non-closed isolated points and one non-closed middle point can
have countable fibres without creating a countable nonempty closed set. -/
theorem pseudo_all_open (h : IndiscreteFibres m p) {d : X}
    (hd : ¬IsClosed ({d} : Set X))
    (hu : ∀ x : X, x ≠ d → ¬(IsOpen ({x} : Set X) ∧ ¬IsClosed ({x} : Set X)) → ℵ₀ < m x) :
    PseudonormalSpace Y := by
  apply h.pseudonormal_iff.mpr
  intro a x b _ _ _ hsmall
  obtain ⟨y, hxy, hy⟩ : ∃ y, x ⤳ y ∧
      ¬(IsOpen ({y} : Set X) ∧ ¬IsClosed ({y} : Set X)) := by
    by_cases hx : IsOpen ({x} : Set X) ∧ ¬IsClosed ({x} : Set X)
    · obtain ⟨z, hxz, hz⟩ := step hx.2
      exact ⟨z, hxz, fun h' ↦ hz.symm (hxz.mem_open h'.1 (mem_singleton z))⟩
    exact ⟨x, specializes_rfl, hx⟩
  by_cases he : y = d
  · subst y
    obtain ⟨z, hdz, hne⟩ := step hd
    have hnz : ¬IsOpen ({z} : Set X) :=
      fun ho ↦ hne.symm (hdz.mem_open ho (mem_singleton z))
    exact False.elim ((hu z hne (fun h' ↦ hnz h'.1)).not_ge (hsmall z (hxy.trans hdz)))
  exact False.elim ((hu y he hy).not_ge (hsmall y hxy))

variable [T0Space X] [Infinite X]

/-- Select all closed points, all non-closed isolated points, or both.
Optionally keep one middle point, forcing a fixed point even if the
closed and isolated points are all moved by some symmetry. -/
theorem realize_layers {κ : Cardinal.{u}} (hk : ℵ₀ ≤ κ) (A B H R : Prop) :
    ∃ (Y : Type u) (_ : TopologicalSpace Y), Large X Y κ ∧
      (A → IsolatedCuts X → HasCutPoint X → HasCutPoint Y) ∧
      (HasIsolatedPoint Y ↔ A ∨ (B ∧ ∃ x, IsClopen ({x} : Set X))) ∧
      (HasClosedPoint Y ↔ B ∧ HasClosedPoint X) ∧
      (VanDouwenDSpace Y ↔ B ∧ VanDouwenDSpace X) ∧
      (CollectionwiseHausdorffSpace Y ↔ ¬B ∨ CollectionwiseHausdorffSpace X) ∧
      (LocallyInjectivelyPathConnectedSpace Y ↔ 𝔠 ≤ κ ∧ ¬(A ∨ R)) ∧
      (PseudonormalSpace X → PseudonormalSpace Y) ∧
      (B → ¬CollectionwiseHausdorffSpace X → ¬PseudonormalSpace Y) ∧
      (¬B → ℵ₀ < κ → PseudonormalSpace Y) ∧
      (H → HomeomorphismFixedPointProperty Y) ∧
      (¬H → HomeomorphismFixedPointProperty Y → HomeomorphismFixedPointProperty X) := by
  classical
  obtain ⟨d, e, hd, hnd, he, hne, hed⟩ := two_middle (X := X)
  obtain ⟨a, _, _, ha, hna, -⟩ := choose hd
  let I (x : X) := IsOpen ({x} : Set X) ∧ ¬IsClosed ({x} : Set X)
  let S (x : X) := (A ∧ I x) ∨ (B ∧ IsClosed ({x} : Set X)) ∨ (H ∧ x = d)
  let T (x : X) := R ∧ I x
  have ht : (2 : Cardinal.{u}) < ℵ₀ := ofNat_lt_aleph0
  obtain ⟨Y, t, p, m, h, hs, hsmall, hlarge, hm⟩ := three_sizes S T (ht.trans_le hk)
  have hme : m e = κ := hlarge _ (by simp [S, I, he, hne, hed]) (by simp [T, I, he])
  have hc (x : X) (hx : IsClosed ({x} : Set X)) : m x = 1 ↔ B := by
    have hxd : x ≠ d := fun h' ↦ hnd (h' ▸ hx)
    simp [hs, S, I, hx, hxd]
  have hC := cwh_all h hc
  refine ⟨Y, t, large h hk hm hme,
    keep_isolated_cut h (fun x hA ho hn ↦ (hs x).mpr (Or.inl ⟨hA, ho, hn⟩)),
    ?_, ?_, dSpace_all h hc, hC,
    paths_all h ha hna ?_ (hm a) ?_, pseudo_of_quotient h, ?_, ?_, ?_, ?_⟩
  · rw [h.endpoints.1]
    constructor
    · rintro ⟨x, hx, h₁⟩
      rcases (hs _).mp h₁ with ⟨hA, -⟩ | ⟨hB, h'⟩ | ⟨-, h'⟩
      · exact Or.inl hA
      · exact Or.inr ⟨hB, x, h', hx⟩
      exact False.elim (hd (h' ▸ hx))
    rintro (hA | ⟨hB, x, h'⟩)
    · exact ⟨a, ha, (hs a).mpr (Or.inl ⟨hA, ha, hna⟩)⟩
    exact ⟨x, h'.2, (hc _ h'.1).mpr hB⟩
  · rw [h.endpoints.2]
    constructor
    · rintro ⟨x, hx, h₁⟩
      exact ⟨(hc _ hx).mp h₁, ⟨x, hx⟩⟩
    rintro ⟨hB, hX⟩
    obtain ⟨x, hx⟩ := hX.exists_isClosed
    exact ⟨x, hx, (hc _ hx).mpr hB⟩
  · rintro (hA | hR)
    · exact hsmall _ (Or.inl (Or.inl ⟨hA, ha, hna⟩))
    exact hsmall _ (Or.inr ⟨hR, ha, hna⟩)
  · intro h' x hx
    by_cases hBx : B ∧ IsClosed ({x} : Set X)
    · exact Or.inl ⟨hBx.2, (hc _ hBx.2).mpr hBx.1⟩
    right
    apply hlarge
    · rintro (⟨hA, -⟩ | hB | ⟨-, hxd⟩)
      · exact h' (Or.inl hA)
      · exact hBx hB
      exact hd (hxd ▸ hx)
    exact fun ht' ↦ h' (Or.inr ht'.1)
  · intro hB hn hp
    exact hn ((hC.mp (cwh_of_pseudo h hp)).resolve_left (not_not.mpr hB))
  · intro hB hu
    apply pseudo_all_open h hnd
    intro x hxd hx
    rw [hlarge x (by simp [S, show ¬I x from hx, hB, hxd]) (by simp [T, show ¬I x from hx])]
    exact hu
  · intro hH
    apply fixed_middle h hd hnd ((hs d).mpr (Or.inr (Or.inr ⟨hH, rfl⟩)))
    intro x hxo hxc h₁
    simpa [S, I, hxo, hxc, hH] using (hs x).mp h₁
  intro hH hf
  constructor
  intro f
  have hi (x) : (S x ↔ S (f x)) ∧ (T x ↔ T (f x)) := by
    obtain ⟨h₁, h₂⟩ := endpoint_image f x
    simp [S, I, T, h₁, h₂, hH]
  obtain ⟨x, hx, -⟩ := h.hfpp_iff.mp hf f (invariant_sizes h hs hsmall hlarge f hi)
  exact ⟨x, hx⟩

end TopologyByExample.MarkedFibres.InfiniteBase
