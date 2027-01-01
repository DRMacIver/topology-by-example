/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaGameHistory
public import TopologyByExample.Theorems.CpFan
import all TopologyByExample.Theorems.CoverGames

/-!
# Markov and full-information fan selections

I chooses sets accumulating at a fixed point. II makes finite or
singleton selections and wins when their union accumulates at the point.
On a countable space II can discard the history. The singleton game
then detects countable character.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha.Games

open CoverGames

variable {X : Type*} [TopologicalSpace X] {x : X} {r : Size}

/-- The legal moves of I in the fan game. -/
abbrev FanMove (x : X) := {A : Set X // x ∈ closure A}

/-- II wins knowing only the inning and the current move. -/
def FanMarkov (r : Size) (x : X) : Prop :=
  ∃ σ : ℕ → FanMove x → Finset X,
    (∀ n A, (σ n A : Set X) ⊆ A.val ∧ r.allows (σ n A : Set X)) ∧
    ∀ a : ℕ → FanMove x, x ∈ closure (⋃ n, (σ n (a n) : Set X))

/-- II wins knowing all earlier moves and the current one. -/
def FanHistory (r : Size) (x : X) : Prop :=
  ∃ σ : List (FanMove x) → FanMove x → Finset X,
    (∀ h A, (σ h A : Set X) ⊆ A.val ∧ r.allows (σ h A : Set X)) ∧
    ∀ a : ℕ → FanMove x, x ∈ closure (⋃ n, (σ (past a n) (a n) : Set X))

/-- Each neighbourhood must be hit regardless of I's choices in some
fixed inning. Otherwise I could miss it throughout the play. -/
theorem fanMarkov_iff :
    FanMarkov r x ↔ ∃ σ : ℕ → FanMove x → Finset X,
      (∀ n A, (σ n A : Set X) ⊆ A.val ∧ r.allows (σ n A : Set X)) ∧
      ∀ U ∈ 𝓝 x, ∃ n, ∀ A, (U ∩ (σ n A : Set X)).Nonempty := by
  constructor
  · rintro ⟨σ, hs, hw⟩
    refine ⟨σ, hs, fun U hu ↦ ?_⟩
    by_contra! hn
    choose a ha using hn
    obtain ⟨y, hy, hm⟩ := mem_closure_iff_nhds.mp (hw a) U hu
    obtain ⟨n, hn⟩ := mem_iUnion.mp hm
    exact (show (U ∩ (σ n (a n) : Set X)).Nonempty from ⟨y, hy, hn⟩).ne_empty (ha n)
  rintro ⟨σ, hs, h⟩
  refine ⟨σ, hs, fun a ↦ mem_closure_iff_nhds.mpr fun U hu ↦ ?_⟩
  obtain ⟨n, hn⟩ := h U hu
  obtain ⟨y, hy, hm⟩ := hn (a n)
  exact ⟨y, hy, mem_iUnion.mpr ⟨n, hm⟩⟩

/-- Markov strategies can be played using the history length. -/
theorem FanMarkov.history (h : FanMarkov r x) : FanHistory r x := by
  obtain ⟨σ, hs, hw⟩ := h
  refine ⟨fun l ↦ σ l.length, fun _ ↦ hs _, fun a ↦ ?_⟩
  have he (n) : (past a n).length = n := by
    induction n with
    | zero => rfl
    | succ n ih => simp only [past, List.length_cons, ih]
  simpa only [he] using hw a

/-- Countability of the point set makes history unnecessary for either
size rule. -/
theorem fanHistory_iff [Countable X] : FanHistory r x ↔ FanMarkov r x := by
  refine ⟨?_, FanMarkov.history⟩
  rintro ⟨σ, hs, hw⟩
  have : Nonempty (FanMove x) := ⟨⟨{x}, subset_closure rfl⟩⟩
  obtain ⟨H, hh⟩ := countable_histories σ
  refine fanMarkov_iff.mpr ⟨fun n ↦ σ (H n), fun n ↦ hs (H n), fun U hu ↦
    hh (fun F ↦ (U ∩ (F : Set X)).Nonempty) ?_⟩
  intro a
  obtain ⟨y, hy, hm⟩ := mem_closure_iff_nhds.mp (hw a) U hu
  obtain ⟨n, hn⟩ := mem_iUnion.mp hm
  exact ⟨n, y, hy, hn⟩

/-- Forgetting the strategy gives the selection principle. -/
theorem fanTightness (h : ∀ x : X, FanMarkov r x) : FanTightness r X := by
  constructor
  intro x S he
  obtain ⟨σ, hs, hw⟩ := h x
  let a (n) : FanMove x := ⟨S n, he n⟩
  exact ⟨fun n ↦ σ n (a n), fun n ↦ (hs n (a n)).1, fun n ↦ (hs n (a n)).2, hw a⟩

/-- A response range meeting every legal move is a neighbourhood. -/
theorem mem_nhds_of_meets {U : Set X} (h : ∀ A : FanMove x, (U ∩ A.val).Nonempty) :
    U ∈ 𝓝 x := by
  by_contra hn
  have hc : x ∈ closure Uᶜ := by rwa [closure_compl, mem_compl_iff, mem_interior_iff_mem_nhds]
  obtain ⟨y, hy, hm⟩ := h ⟨_, hc⟩
  exact hm hy

/-- With singleton responses Markov selection is exactly the existence
of a countable local base. -/
theorem fanMarkov_one_iff : FanMarkov .one x ↔ (𝓝 x).IsCountablyGenerated := by
  rw [fanMarkov_iff]
  constructor
  · rintro ⟨σ, hs, hw⟩
    let V (n) := ⋃ A, (σ n A : Set X)
    have hv (n) : V n ∈ 𝓝 x := by
      refine mem_nhds_of_meets fun A ↦ ?_
      obtain ⟨y, hy⟩ := (hs n A).2
      have hm : y ∈ (σ n A : Set X) := hy.symm ▸ mem_singleton _
      exact ⟨y, mem_iUnion.mpr ⟨A, hm⟩, (hs n A).1 hm⟩
    have hb : (𝓝 x).HasBasis (fun _ : ℕ ↦ True) V := by
      refine ⟨fun U ↦ ⟨fun hu ↦ ?_, ?_⟩⟩
      · obtain ⟨n, hn⟩ := hw U hu
        refine ⟨n, trivial, iUnion_subset fun A ↦ ?_⟩
        obtain ⟨y, hy⟩ := (hs n A).2
        have he := hn A
        rw [hy] at he ⊢
        exact singleton_subset_iff.mpr (by simpa using he)
      rintro ⟨n, -, hn⟩
      exact mem_of_superset (hv n) hn
    exact hb.isCountablyGenerated
  intro h
  obtain ⟨V, hv⟩ := (𝓝 x).exists_antitone_basis
  choose y hy hm using fun n (A : FanMove x) ↦
    mem_closure_iff_nhds.mp A.property _ (hv.mem n)
  refine ⟨fun n A ↦ {y n A}, fun n A ↦ ?_, fun U hu ↦ ?_⟩
  · simp only [Finset.coe_singleton]
    exact ⟨singleton_subset_iff.mpr (hm n A), y n A, rfl⟩
  obtain ⟨n, hn⟩ := hv.mem_iff.mp hu
  exact ⟨n, fun A ↦ ⟨y n A, hn (hy _ _), Finset.mem_singleton_self _⟩⟩

end TopologyByExample.Alpha.Games
