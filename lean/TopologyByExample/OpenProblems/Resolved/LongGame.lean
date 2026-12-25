/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
public import TopologyByExample.OpenProblems.Opit2Ch01To17
import Mathlib.SetTheory.Ordinal.Arithmetic

/-!
# The Rothberger game on well-ordered sets of innings

The game in which ONE plays open covers and TWO picks a member of each, with innings indexed by an
arbitrary linear order. A winning strategy for one order gives one for every order that contains
it. We compare the game with the two versions of ordinal length in the catalogue.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace Order

namespace TopologyByExample.OpenProblems.Resolved.LongGame

open SelectionPrinciples

/-- TWO wins the game with innings `L` on `X`. -/
@[expose] def Win (L : Type) [LinearOrder L] (X : Type) [TopologicalSpace X] : Prop :=
  ∃ σ : (∀ β : L, ({γ : L // γ ≤ β} → Set (Set X)) → Set X),
    (∀ β (hist : {γ : L // γ ≤ β} → Set (Set X)),
      (∀ γ, IsOpenCover (hist γ)) → σ β hist ∈ hist ⟨β, le_refl β⟩) ∧
    ∀ play : L → Set (Set X), (∀ β, IsOpenCover (play β)) →
      (⋃ β : L, σ β (fun γ => play γ.val)) = univ

/-- Longer games are easier for TWO. -/
theorem Win.mono {L L' : Type} [LinearOrder L] [LinearOrder L'] {X : Type} [TopologicalSpace X]
    (h : Win L X) (f : L ↪o L') : Win L' X := by
  classical
  obtain ⟨σ, hσ, hwin⟩ := h
  let τ : (∀ β : L', ({γ : L' // γ ≤ β} → Set (Set X)) → Set X) := fun β hist =>
    if h : ∃ b, f b = β then
      σ h.choose fun γ => hist ⟨f γ.val, (f.monotone γ.property).trans h.choose_spec.le⟩
    else if h' : (hist ⟨β, le_rfl⟩).Nonempty then h'.some else ∅
  have hτ : ∀ b (hist : {γ : L' // γ ≤ f b} → Set (Set X)),
      τ (f b) hist = σ b fun γ => hist ⟨f γ.val, f.monotone γ.property⟩ := by
    intro b hist
    have hex : ∃ c, f c = f b := ⟨b, rfl⟩
    have gen : ∀ c (hc : f c = f b), (σ c fun γ => hist ⟨f γ.val,
        (f.monotone γ.property).trans hc.le⟩) = σ b fun γ => hist ⟨f γ.val,
        f.monotone γ.property⟩ := by
      intro c hc
      obtain rfl := f.injective hc
      rfl
    exact (dite_eq_left hex).trans (gen _ hex.choose_spec)
  refine ⟨τ, fun β hist hh => ?_, fun play hp => ?_⟩
  · by_cases hb : ∃ b, f b = β
    · obtain ⟨b, rfl⟩ := hb
      rw [hτ]
      exact hσ b (fun γ => hist ⟨f γ.val, f.monotone γ.property⟩) fun γ => hh _
    · have h' : (hist ⟨β, le_rfl⟩).Nonempty := (hh _).nonempty
      have : τ β hist = h'.some := (dite_eq_right hb).trans (dite_eq_left h')
      rw [this]
      exact h'.some_mem
  · refine eq_univ_of_univ_subset ?_
    rw [← hwin (fun b => play (f b)) fun b => hp _]
    refine iUnion_subset fun b => ?_
    refine subset_iUnion_of_subset (f b) ?_
    exact (hτ b fun γ => play γ.val).ge

/-- The strategy depends only on the past. -/
theorem win_iff_ordinal {X : Type} [TopologicalSpace X] {α : Ordinal.{0}} :
    EncyclopediaAndHandbook.TwoWinsPointOpenOrdinal X α ↔ Win α.ToType X := Iff.rfl

theorem win_of_type_le {L : Type} [LinearOrder L] [WellFoundedLT L] {X : Type}
    [TopologicalSpace X] {α : Ordinal.{0}} (h : Win α.ToType X)
    (hα : α ≤ Ordinal.type (α := L) (· < ·)) : Win L X := by
  rw [← Ordinal.type_toType α, Ordinal.type_le_iff'] at hα
  obtain ⟨f⟩ := hα
  exact h.mono (OrderEmbedding.ofStrictMono f fun a b h => f.map_rel_iff.2 h)

theorem win_ordinal_of_type_le {L : Type} [LinearOrder L] [WellFoundedLT L] {X : Type}
    [TopologicalSpace X] {α : Ordinal.{0}} (h : Win L X)
    (hα : Ordinal.type (α := L) (· < ·) ≤ α) : Win α.ToType X := by
  rw [← Ordinal.type_toType α, Ordinal.type_le_iff'] at hα
  obtain ⟨f⟩ := hα
  exact h.mono (OrderEmbedding.ofStrictMono f fun a b h => f.map_rel_iff.2 h)

/-- Comparison with the game of Chapter 8 of *Open Problems in Topology II*. -/
theorem twoWinsG1Ord_iff {X : Type} [TopologicalSpace X] {α : Ordinal.{0}} (hα : α ≠ 0) :
    Opit2Ch01To17.TwoWinsG1Ord α (SelectionPrinciples.openCovers X)
      (SelectionPrinciples.openCovers X) ↔ Win α.ToType X := by
  classical
  have hne : Nonempty α.ToType := by
    rwa [← not_isEmpty_iff, Ordinal.isEmpty_toType_iff]
  constructor
  · rintro ⟨τ, hτ⟩
    refine ⟨τ, fun β hist hh => ?_, fun play hp => ?_⟩
    · have h := (hτ (fun γ => if h : γ ≤ β then hist ⟨γ, h⟩ else hist ⟨β, le_rfl⟩) fun γ => by
        by_cases h : γ ≤ β
        · rw [dite_eq_left h]
          exact hh _
        · rw [dite_eq_right h]
          exact hh _).1 β
      have he : (fun j : {j : α.ToType // j ≤ β} =>
          if h : j.val ≤ β then hist ⟨j.val, h⟩ else hist ⟨β, le_rfl⟩) = hist := by
        funext j
        exact dite_eq_left j.property
      rw [he] at h
      simpa using h
    · refine eq_univ_of_forall fun x => ?_
      obtain ⟨_, ⟨i, rfl⟩, hx⟩ := (hτ play hp).2.covers x
      exact mem_iUnion.2 ⟨i, hx⟩
  · rintro ⟨σ, hσ, hwin⟩
    refine ⟨σ, fun A hA => ?_⟩
    have hmem : ∀ i, σ i (fun j => A j.val) ∈ A i := fun i =>
      hσ i (fun j => A j.val) fun γ => hA γ.val
    refine ⟨hmem, ⟨⟨range_nonempty _, fun x => ?_, ?_⟩, ?_⟩⟩
    · obtain ⟨i, hi⟩ := mem_iUnion.1 ((hwin A hA).ge (mem_univ x))
      exact ⟨_, mem_range_self i, hi⟩
    · rintro ⟨i, hi⟩
      exact (hA i).not_univ (hi ▸ hmem i)
    · rintro _ ⟨i, rfl⟩
      exact (hA i).isOpen _ (hmem i)

/-- A space on which TWO wins some countable infinite game is a Rothberger space. -/
theorem isRothbergerSpace_of_win {L : Type} [LinearOrder L] [Denumerable L] {X : Type}
    [TopologicalSpace X] (h : Win L X) : IsRothbergerSpace X := by
  obtain ⟨σ, hσ, hwin⟩ := h
  let e := Denumerable.eqv L
  intro 𝒰 h𝒰
  have hmem : ∀ n, σ (e.symm n) (fun γ => 𝒰 (e γ.val)) ∈ 𝒰 n := fun n => by
    have := hσ (e.symm n) (fun γ => 𝒰 (e γ.val)) fun γ => h𝒰 _
    simpa using this
  refine ⟨fun n => σ (e.symm n) fun γ => 𝒰 (e γ.val), hmem,
    ⟨⟨range_nonempty _, fun x => ?_, ?_⟩, ?_⟩⟩
  · obtain ⟨β, hβ⟩ := mem_iUnion.1 ((hwin (fun β => 𝒰 (e β)) fun β => h𝒰 _).ge (mem_univ x))
    refine ⟨_, mem_range_self (e β), ?_⟩
    have gen : ∀ b, b = β → x ∈ σ b fun γ => 𝒰 (e γ.val) := by
      rintro _ rfl
      exact hβ
    exact gen _ (e.symm_apply_apply β)
  · rintro ⟨n, hn⟩
    exact (h𝒰 n).not_univ (hn ▸ hmem n)
  · rintro _ ⟨n, rfl⟩
    exact (h𝒰 n).isOpen _ (hmem n)

end TopologyByExample.OpenProblems.Resolved.LongGame
