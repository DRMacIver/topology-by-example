/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PointGames
import all TopologyByExample.Theorems.PointGames
import Mathlib.Tactic.TypeStar

/-!
# Following a strong Choquet strategy in a subspace

Lift each reply to an ambient neighbourhood whose trace on
the given subspace fits inside that reply. As long as all marks
lie in the subspace, this enforces a winning play there.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BranchHedgehog

namespace Choquet

/-- A marked point together with a set, played as a neighbourhood of the point. -/
abbrev Mark (X : Type*) := X × Set X
/-- A reply depending on the turn, the earlier moves and the current move. -/
abbrev Strategy (X : Type*) := (n : ℕ) → (Fin n → Mark X) → Mark X → Set X

variable {X : Type*} [TopologicalSpace X]

/-- Each reply to a neighbourhood of the marked point is a smaller neighbourhood of it. -/
def Legal (V : Strategy X) : Prop :=
  ∀ n t p, p.2 ∈ 𝓝 p.1 → V n t p ∈ 𝓝 p.1 ∧ V n t p ⊆ p.2

/-- Each move after the first lies inside the reply to the move before it. -/
def Follows (V : Strategy X) (p : ℕ → Mark X) : Prop :=
  ∀ n, (p (n + 1)).2 ⊆ V n (past p n) (p n)

/-- A strategy on the ambient space that wins every play whose marks stay in a given
nonempty strongly Choquet subspace. -/
theorem track {S : Set X} (hs : StronglyChoquetSpace S) (hne : S.Nonempty) :
    ∃ V : Strategy X, Legal V ∧
      ∀ p : ℕ → Mark X, (∀ n, (p n).2 ∈ 𝓝 (p n).1) → Follows V p →
        (∀ n, (p n).1 ∈ S) → ∃ y, ∀ n, y ∈ (p n).2 := by
  classical
  obtain ⟨x, hx⟩ := hne
  obtain ⟨U, hu, hw⟩ := hs.out
  let q (p : Mark X) : Mark S :=
    (if h : p.1 ∈ S then ⟨p.1, h⟩ else ⟨x, hx⟩, Subtype.val ⁻¹' p.2)
  have hq (p : Mark X) (hp : p.2 ∈ 𝓝 p.1) (hm : p.1 ∈ S) : (q p).2 ∈ 𝓝 (q p).1 := by
    simp only [q, dite_eq_left hm]
    exact continuous_subtypeVal.continuousAt.preimage_mem_nhds hp
  let H (A : Set S) := {y : X | ∀ h : y ∈ S, (⟨y, h⟩ : S) ∈ A}
  have lift {A : Set S} {y : X} {hy : y ∈ S} (ha : A ∈ 𝓝 (⟨y, hy⟩ : S)) :
      H A ∈ 𝓝 y := by
    rw [nhds_subtype_eq_comap] at ha
    obtain ⟨W, hw', ht⟩ := mem_comap.mp ha
    exact mem_of_superset hw' fun z hz h ↦ ht (show (⟨z, h⟩ : S) ∈ _ from hz)
  let V : Strategy X := fun n t p ↦
    if p.1 ∈ S then p.2 ∩ H (U n (q ∘ t) (q p)) else p.2
  refine ⟨V, ?_, fun p hp hr hm ↦ ?_⟩
  · intro n t p hp
    unfold V
    split
    · rename_i hs'
      have ha := (hu n (q ∘ t) _ (hq p hp hs')).1
      rw [show (q p).1 = (⟨p.1, hs'⟩ : S) by simp [q, hs']] at ha
      exact ⟨inter_mem hp (lift (hy := hs') ha), inter_subset_left⟩
    exact ⟨hp, Subset.rfl⟩
  obtain ⟨y, hy⟩ := hw (q ∘ p) (fun n ↦ hq _ (hp n) (hm n)) (by
    intro n z hz
    have ht := hr n (show z.val ∈ (p (n + 1)).2 from hz)
    simp only [V, ite_eq_left (hm n)] at ht
    exact ht.2 z.property)
  exact ⟨y.val, hy⟩

end Choquet

end TopologyByExample.BranchHedgehog
