/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianMarkedBoundedSize
public import TopologyByExample.Theorems.ArtinianMarkedCutBase
public import TopologyByExample.Theorems.ArtinianMarkedLayers
import Mathlib.Tactic.NormNum

/-!
# Finite markers over infinite Artinian spaces

A finite set of isolated or closed points and one middle point
can be retained as singleton fibres. All other fibres have a
common finite size.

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

/-- Retain the chosen kinds of endpoints and optionally one middle
point. A single closed marker can replace the choice of all closed
points if the quotient fails collectionwise Hausdorffness. -/
theorem realize_bounded {n : ℕ} (hn : 2 ≤ n) (A B P H : Prop)
    (hbad : P → ¬CollectionwiseHausdorffSpace X) :
    ∃ (Y : Type u) (_ : TopologicalSpace Y), Bounded X Y n ∧
      (A → IsolatedCuts X → HasCutPoint X → HasCutPoint Y) ∧
      (HasIsolatedPoint Y ↔ A ∨ (B ∧ ∃ x, IsClopen ({x} : Set X))) ∧
      (HasClosedPoint Y ↔ (B ∧ HasClosedPoint X) ∨ P) ∧
      (VanDouwenDSpace Y ↔ B ∧ VanDouwenDSpace X) ∧
      (CollectionwiseHausdorffSpace Y ↔ ¬B ∨ CollectionwiseHausdorffSpace X) ∧
      (H → HomeomorphismFixedPointProperty Y) ∧
      (¬H → ¬P → HomeomorphismFixedPointProperty Y → HomeomorphismFixedPointProperty X) := by
  classical
  obtain ⟨d, _, hd, hnd, -⟩ := two_middle (X := X)
  obtain ⟨a, b, c, ha, hna, hpair⟩ := choose hd
  have hb (hP : P) := (hpair (hbad hP)).1
  have hnb (hP : P) := (hpair (hbad hP)).2.2.2.2.1
  let S (x : X) := (A ∧ IsOpen ({x} : Set X) ∧ ¬IsClosed ({x} : Set X)) ∨
    (B ∧ IsClosed ({x} : Set X)) ∨ (P ∧ x = b) ∨ (H ∧ x = d)
  have h₁ : (1 : Cardinal.{u}) < n := Cardinal.one_lt_two.trans_le (by exact_mod_cast hn)
  obtain ⟨Y, t, p, m, h, hs, hr, -⟩ := with_marks S h₁
  have hf : {x | m x = 1}.Finite := by
    apply ((finite_ends X).insert d).subset
    intro x hx
    rcases (hs _).mp hx with ⟨-, ho, -⟩ | ⟨-, hc⟩ | ⟨hP, he⟩ | ⟨-, he⟩
    · exact Or.inr (Or.inl ho)
    · exact Or.inr (Or.inr hc)
    · exact Or.inr (Or.inr (he.symm ▸ hb hP))
    exact Or.inl he
  have hc (x : X) (hx : IsClosed ({x} : Set X)) : m x = 1 ↔ B ∨ (P ∧ x = b) := by
    have hxd : x ≠ d := fun h' ↦ hnd (h' ▸ hx)
    simp [hs, S, hx, hxd]
  have hC (hB : B) (x : X) (hx : IsClosed ({x} : Set X)) : m x = 1 ↔ B :=
    iff_of_true ((hc x hx).mpr (Or.inl hB)) hB
  refine ⟨Y, t, bounded h hn hr hf,
    keep_isolated_cut h (fun x hA ho hn ↦ (hs x).mpr (Or.inl ⟨hA, ho, hn⟩)),
    ?_, ?_, ?_, ?_, ?_, ?_⟩
  · rw [h.endpoints.1]
    constructor
    · rintro ⟨x, hx, h₁⟩
      rcases (hs _).mp h₁ with ⟨hA, -⟩ | ⟨hB, h'⟩ | ⟨hP, h'⟩ | ⟨-, h'⟩
      · exact Or.inl hA
      · exact Or.inr ⟨hB, x, h', hx⟩
      · exact False.elim (hnb hP (h' ▸ hx))
      exact False.elim (hd (h' ▸ hx))
    rintro (hA | ⟨hB, x, h'⟩)
    · exact ⟨a, ha, (hs a).mpr (Or.inl ⟨hA, ha, hna⟩)⟩
    exact ⟨x, h'.2, (hc _ h'.1).mpr (Or.inl hB)⟩
  · rw [h.endpoints.2]
    constructor
    · rintro ⟨x, hx, h₁⟩
      exact ((hc x hx).mp h₁).imp (fun hB ↦ ⟨hB, ⟨x, hx⟩⟩) And.left
    rintro (⟨hB, hX⟩ | hP)
    · obtain ⟨x, hx⟩ := hX.exists_isClosed
      exact ⟨x, hx, (hc _ hx).mpr (Or.inl hB)⟩
    exact ⟨b, hb hP, (hc _ (hb hP)).mpr (Or.inr ⟨hP, rfl⟩)⟩
  · by_cases hB : B
    · exact dSpace_all h (hC hB)
    refine iff_of_false ?_ (fun h' ↦ hB h'.1)
    apply not_dSpace h (a := a) (b := b) (c := c) (B := P)
    · exact fun x hx ↦ (hc x hx).trans (or_iff_right hB)
    intro hP
    obtain ⟨-, hcl, -, -, -, hcb⟩ := hpair (hbad hP)
    exact ⟨hcl, hcb⟩
  · by_cases hB : B
    · exact cwh_all h (hC hB)
    refine iff_of_true (h.collectionwiseHausdorff_iff.mpr ?_) (Or.inl hB)
    intro x y z _ _ hy h₁ hz h₂
    exact (((hc y hy).mp h₁).resolve_left hB).2.trans
      (((hc z hz).mp h₂).resolve_left hB).2.symm
  · intro hH
    apply fixed_middle h hd hnd ((hs d).mpr (Or.inr (Or.inr (Or.inr ⟨hH, rfl⟩))))
    intro x hxo hxc h₁
    rcases (hs _).mp h₁ with ⟨-, ho, -⟩ | ⟨-, hcl⟩ | ⟨hP, he⟩ | ⟨-, he⟩
    · exact False.elim (hxo ho)
    · exact False.elim (hxc hcl)
    · exact False.elim (hxc (he.symm ▸ hb hP))
    exact he
  intro hH hP
  apply fixed_descends h hr
  intro f x
  obtain ⟨ho, hcl⟩ := endpoint_image f x
  simp [hs, S, hH, hP, ho, hcl]

end TopologyByExample.MarkedFibres.InfiniteBase
