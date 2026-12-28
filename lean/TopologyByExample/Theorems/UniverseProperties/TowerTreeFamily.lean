/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ConvergenceModels.TowerFamily
public import TopologyByExample.Theorems.UniverseProperties.TowerTree

/-!
# Tower families from trees of towers

A tree of towers with more than `𝔠` branches gives a tower family with more than `𝔠` chains: the
sets of the family are the levels of the towers, and each tower is a chain.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal Set

namespace TopologyByExample

private instance : NoMaxOrder TowerLevel := by
  rw [← Ordinal.isSuccPrelimit_type_lt_iff, Ordinal.type_toType]
  exact (Cardinal.isSuccLimit_omega 2).isSuccPrelimit

namespace IsTowerTree

variable {B : Set (Set TowerLevel)} {A : Set TowerLevel → TowerLevel → Set ℕ}

/-- Later levels of a tower are almost contained in earlier ones. -/
theorem almostSubset (h : IsTowerTree B A) {b : Set TowerLevel} (hb : b ∈ B) {α β : TowerLevel}
    (hαβ : α ≤ β) : A b β ⊆* A b α := by
  rcases hαβ.eq_or_lt with rfl | hlt
  · exact .rfl
  · exact h.2.2.1 b hb β α hlt

/-- Levels of two branches which differ below both levels are almost disjoint. -/
theorem finite_inter (h : IsTowerTree B A) {b c : Set TowerLevel} (hb : b ∈ B) (hc : c ∈ B)
    {ξ α β : TowerLevel} (hξ : ¬(ξ ∈ b ↔ ξ ∈ c)) (hα : ξ < α) (hβ : ξ < β) :
    (A b α ∩ A c β).Finite := by
  by_cases hξb : ξ ∈ b
  · exact h.2.2.2 b hb c hc ξ hξb (fun hξc ↦ hξ (iff_of_true hξb hξc)) α β hα hβ
  · rw [inter_comm]
    exact h.2.2.2 c hc b hb ξ (not_not.mp fun hξc ↦ hξ (iff_of_false hξb hξc)) hξb β α hβ hα

/-- An infinite set is not almost contained in two sets with finite intersection. -/
theorem _root_.TopologyByExample.AlmostSubset.not_finite_inter {L X Y : Set ℕ} (hL : L.Infinite)
    (hX : L ⊆* X) (hY : L ⊆* Y) : ¬(X ∩ Y).Finite := fun h ↦
  hL ((h.union (hX.union hY)).subset fun n hn ↦ by
    by_cases h₁ : n ∈ X
    · by_cases h₂ : n ∈ Y
      · exact Or.inl ⟨h₁, h₂⟩
      · exact Or.inr (Or.inr ⟨hn, h₂⟩)
    · exact Or.inr (Or.inl ⟨hn, h₁⟩))

/-- Branches with levels which almost contain a common infinite set agree below both levels. -/
theorem agree (h : IsTowerTree B A) {b c : Set TowerLevel} (hb : b ∈ B) (hc : c ∈ B)
    {α β : TowerLevel} {L : Set ℕ} (hL : L.Infinite) (hα : L ⊆* A b α) (hβ : L ⊆* A c β)
    {ξ : TowerLevel} (hξα : ξ < α) (hξβ : ξ < β) : ξ ∈ b ↔ ξ ∈ c := by
  by_contra hξ
  exact AlmostSubset.not_finite_inter hL hα hβ (h.finite_inter hb hc hξ hξα hξβ)

/-- Different branches have different sets of levels. -/
theorem injOn_range (h : IsTowerTree B A) : InjOn (fun b ↦ range (A b)) B := by
  intro b hb c hc he
  by_contra hbc
  obtain ⟨ξ, hξ⟩ : ∃ ξ, ¬(ξ ∈ b ↔ ξ ∈ c) := by
    by_contra! hn
    exact hbc (Set.ext hn)
  obtain ⟨α, hα⟩ := exists_gt ξ
  obtain ⟨β, hβ⟩ : A c α ∈ range (A b) := by
    simp only at he
    exact he ▸ mem_range_self α
  have hβξ : β ≤ ξ := by
    by_contra! hlt
    refine h.2.1 c hc α ?_
    simpa only [hβ, inter_self] using h.finite_inter hb hc hξ hlt hα
  exact AlmostSubset.not_finite_inter (h.2.1 b hb α) .rfl
    (hβ ▸ h.almostSubset hb (hβξ.trans hα.le)) (h.finite_inter hb hc hξ hα hα)

/-- The levels of the towers form a tower family, and the towers are its chains. -/
theorem isTowerFamily (h : IsTowerTree B A) :
    IsTowerFamily {X | ∃ b ∈ B, ∃ α, A b α = X} ((fun b ↦ range (A b)) '' B) where
  infinite := by
    rintro _ ⟨b, hb, α, rfl⟩
    exact h.2.1 b hb α
  nested := by
    rintro _ ⟨b, hb, α, rfl⟩ _ ⟨c, hc, β, rfl⟩
    by_cases hd : ∃ ξ, ξ < α ∧ ξ < β ∧ ¬(ξ ∈ b ↔ ξ ∈ c)
    · obtain ⟨ξ, hα, hβ, hξ⟩ := hd
      exact Or.inr (Or.inr (h.finite_inter hb hc hξ hα hβ))
    push Not at hd
    rcases le_total α β with hle | hle
    · rw [h.1 b hb c hc α fun ξ hξ ↦ hd ξ hξ (hξ.trans_le hle)]
      exact Or.inr (Or.inl (h.almostSubset hc hle))
    · rw [← h.1 b hb c hc β fun ξ hξ ↦ hd ξ (hξ.trans_le hle) hξ]
      exact Or.inl (h.almostSubset hb hle)
  bound := by
    rintro S hS ⟨_, ⟨b, hb, α, rfl⟩, hα⟩
    -- the least level of the tower of `b` which is a lower bound
    obtain ⟨γ, hγ, hmin⟩ := WellFounded.has_min (wellFounded_lt (α := TowerLevel))
      {γ | ∀ X ∈ S, A b γ ⊆* X} ⟨α, hα⟩
    refine ⟨_, ⟨b, hb, γ, rfl⟩, hγ, ?_⟩
    rintro _ ⟨d, hd, δ, rfl⟩ hδ
    have hagree (ξ : TowerLevel) (hξδ : ξ < δ) (hξγ : ξ < γ) : ξ ∈ d ↔ ξ ∈ b := by
      have hn : ¬∀ X ∈ S, A b ξ ⊆* X := fun hξ ↦ hmin ξ hξ hξγ
      push Not at hn
      obtain ⟨X, hX, hξX⟩ := hn
      obtain ⟨c, hc, β, rfl⟩ := hS hX
      have hbc (η : TowerLevel) (hη : η < γ) (hηβ : η < β) : η ∈ b ↔ η ∈ c :=
        h.agree hb hc (h.2.1 b hb γ) .rfl (hγ _ hX) hη hηβ
      have hξβ : ξ < β := by
        by_contra! hle
        refine hξX ?_
        rw [← h.1 b hb c hc β fun η hη ↦ hbc η (hη.trans_le hle |>.trans hξγ) hη]
        exact h.almostSubset hb hle
      exact (h.agree hd hc (h.2.1 d hd δ) .rfl (hδ _ hX) hξδ hξβ).trans (hbc ξ hξγ hξβ).symm
    rcases le_or_gt γ δ with hle | hlt
    · rw [← h.1 d hd b hb γ fun ξ hξ ↦ hagree ξ (hξ.trans_le hle) hξ]
      exact h.almostSubset hd hle
    · refine (hmin δ (fun X hX ↦ ?_) hlt).elim
      rw [← h.1 d hd b hb δ fun ξ hξ ↦ hagree ξ hξ (hξ.trans hlt)]
      exact hδ X hX
  subset := by
    rintro _ ⟨b, hb, rfl⟩ _ ⟨α, rfl⟩
    exact ⟨b, hb, α, rfl⟩
  chain := by
    rintro _ ⟨b, hb, rfl⟩ _ ⟨α, rfl⟩ _ ⟨β, rfl⟩
    exact (le_total α β).symm.imp (h.almostSubset hb) (h.almostSubset hb)
  separated := by
    rintro _ ⟨b, hb, rfl⟩ _ ⟨c, hc, rfl⟩ hne
    obtain ⟨ξ, hξ⟩ : ∃ ξ, ¬(ξ ∈ b ↔ ξ ∈ c) := by
      by_contra! hn
      exact hne (by rw [Set.ext hn])
    obtain ⟨α, hα⟩ := exists_gt ξ
    exact ⟨_, mem_range_self α, _, mem_range_self α, h.finite_inter hb hc hξ hα hα⟩

end IsTowerTree

/-- If there is a tree of towers with more than `𝔠` branches, then there is a tower family with more
than `𝔠` chains. -/
theorem ExistsTowerTree.largeTowerFamily (h : ExistsTowerTree) : LargeTowerFamily := by
  obtain ⟨B, A, hB, h⟩ := h
  exact ⟨_, _, h.isTowerFamily, by rwa [mk_image_eq_of_injOn _ _ h.injOn_range]⟩

end TopologyByExample
