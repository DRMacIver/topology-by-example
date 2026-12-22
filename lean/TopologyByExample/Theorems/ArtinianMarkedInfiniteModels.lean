/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Theorems.ArtinianMarkedInfiniteThree
import Mathlib.Tactic.NormNum

/-!
# Marked fibres over an infinite Artinian quotient

A non-closed isolated point, a closed point and a point of neither
kind allow independent choices of several endpoint and symmetry
properties. At most three fibres differ from the prescribed size.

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

variable [T0Space X] [ArtinianSpace X] [Infinite X]

/-- Keep singleton fibres at the selected isolated, closed and middle
points. One can also replace an endpoint fibre by a doubleton instead
of using the large cardinal everywhere else. The closed point choices
require failure of collectionwise Hausdorffness in the quotient. -/
theorem realize {κ : Cardinal.{u}} (hk : ℵ₀ ≤ κ) (A B H R Q : Prop)
    (hbad : B ∨ Q → ¬CollectionwiseHausdorffSpace X) :
    ∃ (Y : Type u) (_ : TopologicalSpace Y), Large X Y κ ∧
      (HasIsolatedPoint Y ↔ A) ∧ (HasClosedPoint Y ↔ B) ∧
      (HomeomorphismFixedPointProperty Y ↔ A ∨ B ∨ H) ∧
      CollectionwiseHausdorffSpace Y ∧ ¬VanDouwenDSpace Y ∧
      (LocallyInjectivelyPathConnectedSpace Y ↔ 𝔠 ≤ κ ∧ ¬(A ∨ R)) ∧
      (ℵ₀ < κ → (PseudonormalSpace Y ↔ ¬(B ∨ Q))) := by
  classical
  obtain ⟨d, e, hd, hnd, he, hne, hed⟩ := two_middle (X := X)
  obtain ⟨a, b, c, ha, hna, hpair⟩ := choose hd
  have hb (h : B ∨ Q) := (hpair (hbad h)).1
  have hnb (h : B ∨ Q) := (hpair (hbad h)).2.2.2.2.1
  let S (x : X) := (A ∧ x = a) ∨ (B ∧ x = b) ∨ (H ∧ x = d)
  let T (x : X) := (R ∧ x = a) ∨ (Q ∧ x = b)
  have ht : (2 : Cardinal.{u}) < ℵ₀ := ofNat_lt_aleph0
  obtain ⟨Y, t, p, m, h, hs, hsmall, hlarge, hm⟩ := three_sizes S T (ht.trans_le hk)
  have hl (x : X) (hxa : x ≠ a) (hxd : x ≠ d)
      (hxb : B ∨ Q → x ≠ b) : m x = κ := by
    apply hlarge
    · rintro (⟨_, he'⟩ | ⟨hB, he'⟩ | ⟨_, he'⟩)
      · exact hxa he'
      · exact hxb (Or.inl hB) he'
      exact hxd he'
    rintro (⟨_, he'⟩ | ⟨hQ, he'⟩)
    · exact hxa he'
    exact hxb (Or.inr hQ) he'
  have hme := hl e (fun h' ↦ he (h'.symm ▸ ha)) hed
    (fun h₀ h' ↦ hne (h'.symm ▸ hb h₀))
  have ho (x : X) (hx : IsOpen ({x} : Set X)) : m x = 1 ↔ A ∧ x = a := by
    rw [hs]
    refine ⟨?_, Or.inl⟩
    rintro (h' | ⟨hB, h'⟩ | ⟨_, h'⟩)
    · exact h'
    · exact False.elim (hnb (Or.inl hB) (h' ▸ hx))
    exact False.elim (hd (h' ▸ hx))
  have hc (x : X) (hx : IsClosed ({x} : Set X)) : m x = 1 ↔ B ∧ x = b := by
    have hxa : x ≠ a := fun he' ↦ hna (he' ▸ hx)
    have hxd : x ≠ d := fun he' ↦ hnd (he' ▸ hx)
    simp [hs, S, hxa, hxd]
  refine ⟨Y, t, large h hk hm hme, ?_, ?_,
    fixed h ha (fun hB ↦ hb (Or.inl hB)) hs ho hc, ?_,
    not_dSpace h (a := a) (c := c) hc ?_, paths h ha hna ?_ (hm a) ?_, ?_⟩
  · rw [h.endpoints.1]
    exact ⟨fun ⟨x, hx, h₁⟩ ↦ ((ho x hx).mp h₁).1,
      fun hA ↦ ⟨a, ha, (ho _ ha).mpr ⟨hA, rfl⟩⟩⟩
  · rw [h.endpoints.2]
    refine ⟨fun ⟨x, hx, h₁⟩ ↦ ((hc x hx).mp h₁).1, fun hB ↦ ?_⟩
    exact ⟨b, hb (Or.inl hB), (hs b).mpr (Or.inr (Or.inl ⟨hB, rfl⟩))⟩
  · apply h.collectionwiseHausdorff_iff.mpr
    intro x y z _ _ hy h₁ hz h₂
    exact ((hc y hy).mp h₁).2.trans ((hc z hz).mp h₂).2.symm
  · intro hB
    obtain ⟨-, hcl, -, -, -, hcb⟩ := hpair (hbad (Or.inl hB))
    exact ⟨hcl, hcb⟩
  · rintro (hA | hR)
    · exact hsmall _ (Or.inl (Or.inl ⟨hA, rfl⟩))
    exact hsmall _ (Or.inr (Or.inl ⟨hR, rfl⟩))
  · intro hR x hx
    have hxd : x ≠ d := fun h' ↦ hd (h' ▸ hx)
    have hxb (h₀ : B ∨ Q) : x ≠ b := fun h' ↦ hnb h₀ (h' ▸ hx)
    apply hlarge
    · rintro (⟨hA, _⟩ | ⟨hB, h'⟩ | ⟨_, h'⟩)
      · exact hR (Or.inl hA)
      · exact hxb (Or.inl hB) h'
      exact hxd h'
    rintro (⟨h, _⟩ | ⟨hQ, h'⟩)
    · exact hR (Or.inr h)
    exact hxb (Or.inr hQ) h'
  intro hu
  constructor
  · intro hp h'
    obtain ⟨hb', hc', hab, hac, -, hcb⟩ := hpair (hbad h')
    apply not_pseudo h hab hac hb' hc' hcb _ hp
    refine (hsmall b ?_).trans ht.le
    rcases h' with hB | hQ
    · exact Or.inl (Or.inr (Or.inl ⟨hB, rfl⟩))
    exact Or.inr (Or.inr ⟨hQ, rfl⟩)
  intro h'
  apply pseudo_avoiding h ha hna hd hnd
  intro x hxa hxd
  rw [hl x hxa hxd fun h₀ ↦ False.elim (h' h₀)]
  exact hu

end TopologyByExample.MarkedFibres.InfiniteBase
