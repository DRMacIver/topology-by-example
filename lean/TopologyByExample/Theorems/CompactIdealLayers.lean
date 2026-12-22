/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
import TopologyByExample.Theorems.DomainTheoryProperties
import TopologyByExample.Theorems.SparseTwin081
import Mathlib.Tactic.TypeStar

/-!
# Compact bounds along a sequence in the strategic k-Menger game

Restrict the first player's moves to covers drawn from the complements
of the singleton closures of terms of a sequence. There are only countably
many possible finite responses. Retaining one cover per response gives a
countably branching tree. Each node gives a hereditary family of index sets
of finite character, and their union consists of exactly those sets whose
images lie in compact subsets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.CoverGames

open SatE

variable {X : Type*} [TopologicalSpace X]

private theorem compact_ideal_legal (f : ℕ → X) (s : Set ℕ)
    (hs : ¬ ∃ C : Set X, IsCompact C ∧ f '' s ⊆ C) :
    Legal .compact ((fun i ↦ (closure ({f i} : Set X))ᶜ) '' s) := by
  have hne : s.Nonempty := by
    by_contra hn
    exact hs ⟨∅, isCompact_empty, by simp [not_nonempty_iff_eq_empty.mp hn]⟩
  refine ⟨hne.image _, ?_, ?_, ?_⟩
  · rintro _ ⟨i, -, rfl⟩
    exact isClosed_closure.isOpen_compl
  · rintro _ ⟨i, -, he⟩
    change (closure ({f i} : Set X))ᶜ = univ at he
    exact (show f i ∈ (closure ({f i} : Set X))ᶜ by rw [he]; trivial) (subset_closure rfl)
  intro K hk
  have hmiss : ¬ f '' s ⊆ saturation K := fun h ↦ hs ⟨_, IsCompact.saturation hk, h⟩
  obtain ⟨_, ⟨i, hi, rfl⟩, hn⟩ := not_subset.mp hmiss
  exact ⟨_, mem_image_of_mem _ hi, fun y hy he ↦ hn (mem_saturation_iff.mpr ⟨y, hy, he⟩)⟩

private theorem legal_node {c : (ℕ → Set (Set X)) → ℕ → ℕ → Set (Set X)}
    (hc : ∀ p n k, Legal .compact (c p n k)) (s : List ℕ) :
    ∀ i < s.length, Legal .compact (node c s i) := by
  induction s with
  | nil => simp
  | cons k s ih =>
    intro i hi
    rcases Nat.lt_succ_iff_lt_or_eq.mp hi with h | rfl
    · rw [node_cons_of_lt h]
      exact ih i h
    rw [node_cons_self]
    exact hc _ _ _

-- For a finite response, a failure to cover a set is witnessed by one
-- omitted index per member of the response.
omit [TopologicalSpace X] in
private theorem finite_response (f : ℕ → X) {s : Set ℕ} {W : Set (Set X)}
    (hw : W.Finite) (h : ∀ t ⊆ s, t.Finite → ∃ u ∈ W, f '' t ⊆ u) :
    ∃ u ∈ W, f '' s ⊆ u := by
  by_contra! hn
  have : Finite W := hw.to_subtype
  choose i hi hout using fun w : W ↦ show ∃ i ∈ s, f i ∉ w.val by
    obtain ⟨_, ⟨j, hj, rfl⟩, hmiss⟩ := not_subset.mp (hn w.val w.property)
    exact ⟨j, hj, hmiss⟩
  obtain ⟨u, hu, he⟩ := h (range i) (range_subset_iff.mpr hi) (finite_range i)
  exact hout ⟨u, hu⟩ (he (mem_image_of_mem _ (mem_range_self _)))

/-- For a sequence in a strategically k-Menger space, the ideal of index
sets with compactly bounded image is a countable union of hereditary
families of finite character. -/
theorem ideal_layers (h : Wins .compact .fin .history X) (f : ℕ → X) :
    ∃ K : ℕ → Set (Set ℕ),
      (∀ n, K n ⊆ {s : Set ℕ | ∃ C : Set X, IsCompact C ∧ f '' s ⊆ C}) ∧
      (∀ n ⦃s t : Set ℕ⦄, s ⊆ t → t ∈ K n → s ∈ K n) ∧
      (∀ s : Set ℕ, (∃ C : Set X, IsCompact C ∧ f '' s ⊆ C) → ∃ n, s ∈ K n) ∧
      (∀ n (s : Set ℕ), (∀ t ⊆ s, t.Finite → t ∈ K n) → s ∈ K n) := by
  classical
  by_cases hb : ∃ C : Set X, IsCompact C ∧ f '' univ ⊆ C
  · obtain ⟨C, hc, he⟩ := hb
    exact ⟨fun _ ↦ univ, fun _ _ _ ↦ ⟨C, hc, (image_mono (subset_univ _)).trans he⟩,
      fun _ _ _ _ _ ↦ trivial, fun _ _ ↦ ⟨0, trivial⟩, fun _ _ _ ↦ trivial⟩
  let B (i : ℕ) := (closure ({f i} : Set X))ᶜ
  let D := {U : Set (Set X) // Legal .compact U ∧ U ⊆ range B}
  have : Nonempty D := ⟨⟨_, compact_ideal_legal f univ hb, image_subset_range _ _⟩⟩
  obtain ⟨F, hF, hw⟩ := h.out
  let w (p : ℕ → Set (Set X)) (n : ℕ) (u : D) := F (extend p n u.val) n
  have hsel (p : ℕ → Set (Set X)) (n : ℕ) (hp : ∀ i < n, Legal .compact (p i)) (u : D) :
      w p n u ⊆ u.val ∧ (w p n u).Finite := by
    have hu (i : ℕ) : Legal .compact (extend p n u.val i) := by
      rcases lt_or_ge i n with hi | hi
      · rw [extend_of_lt hi]
        exact hp i hi
      rw [extend_of_le hi]
      exact u.property.1
    obtain ⟨hs, hf⟩ := (hw _ hu).1 n
    exact ⟨by simpa only [w, extend_of_le le_rfl] using hs, hf⟩
  have hrep (p : ℕ → Set (Set X)) (n : ℕ) (hp : ∀ i < n, Legal .compact (p i)) :
      ∃ e : ℕ → D, ∀ u : D, ∃ k, w p n (e k) = w p n u := by
    have hc : (range (w p n)).Countable := by
      apply (countable_ofPred_finite_subset (countable_range B)).mono
      rintro _ ⟨u, rfl⟩
      exact ⟨(hsel p n hp u).2, (hsel p n hp u).1.trans u.property.2⟩
    obtain ⟨b, hsub⟩ := countable_iff_exists_subset_range.mp hc
    choose! a ha using fun k (hk : b k ∈ range (w p n)) ↦ show ∃ u, w p n u = b k from hk
    refine ⟨a, fun u ↦ ?_⟩
    obtain ⟨k, hk⟩ := hsub (mem_range_self u)
    exact ⟨k, (ha k ⟨u, hk.symm⟩).trans hk⟩
  choose! e he using hrep
  let c (p : ℕ → Set (Set X)) (n k : ℕ) := (e p n k).val
  have hl (p : ℕ → Set (Set X)) (n k : ℕ) : Legal .compact (c p n k) :=
    (e p n k).property.1
  let L (l : List ℕ) := {s : Set ℕ | ∀ u : D, ∃ v ∈ w (node c l) l.length u, f '' s ⊆ v}
  obtain ⟨a, ha⟩ := exists_surjective_nat (List ℕ)
  refine ⟨fun n ↦ L (a n), ?_, ?_, ?_, ?_⟩
  · intro n s hs
    by_contra hn
    let u : D := ⟨_, compact_ideal_legal f s hn, image_subset_range _ _⟩
    obtain ⟨v, hv, hsub⟩ := hs u
    obtain ⟨i, hi, rfl⟩ := (hsel _ _ (legal_node hl (a n)) u).1 hv
    exact hsub (mem_image_of_mem _ hi) (subset_closure rfl)
  · intro n s t hst ht u
    obtain ⟨v, hv, hsub⟩ := ht u
    exact ⟨v, hv, (image_mono hst).trans hsub⟩
  · rintro s ⟨C, hc, hs⟩
    by_contra! hn
    have miss (l : List ℕ) : ∃ k, ∀ v ∈ w (node c l) l.length (e (node c l) l.length k),
        ¬ f '' s ⊆ v := by
      have hnot : s ∉ L l := by
        obtain ⟨n, rfl⟩ := ha l
        exact hn n
      obtain ⟨u, hu⟩ := not_forall.mp hnot
      obtain ⟨k, hk⟩ := he _ _ (legal_node hl l) u
      refine ⟨k, ?_⟩
      rw [hk]
      exact fun v hv hv' ↦ hu ⟨v, hv, hv'⟩
    choose g hg using miss
    have hp (n : ℕ) : Legal .compact (play c g n) := by
      rw [play_def]
      exact hl _ _ _
    obtain ⟨v, hv, hcov⟩ := (hw (play c g) hp).2 C hc
    obtain ⟨n, hn⟩ := mem_iUnion.mp hv
    rw [response_play (fun U V n h' ↦ hF U V n h') g n,
      play_def (c := c) (g := g) (n := n)] at hn
    have hm := hg (path g n)
    rw [length_path] at hm
    exact hm v hn (hs.trans hcov)
  intro n s hs u
  exact finite_response f (hsel _ _ (legal_node hl (a n)) u).2 (fun t ht hf ↦ hs t ht hf u)

end TopologyByExample.CoverGames
