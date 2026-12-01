/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NovakUltrafilterEmbedding

/-!
# Disjoint supports in an infinite set of ultrafilters

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter
namespace TopologyByExample.NovakDisjointSupports

/-- The part of a set of ultrafilters supported on a fixed set. -/
def trace (S : Set (Ultrafilter ℕ)) (A : Set ℕ) : Set (Ultrafilter ℕ) :=
  {p | p ∈ S ∧ A ∈ p}

/-- An infinite trace can be split into an occupied piece and a disjoint infinite trace. -/
theorem split {S : Set (Ultrafilter ℕ)} {A : Set ℕ} (hA : (trace S A).Infinite) :
    ∃ U R : Set ℕ, U ⊆ A ∧ R ⊆ A ∧ Disjoint U R ∧
      (trace S U).Nonempty ∧ (trace S R).Infinite := by
  classical
  obtain ⟨p, hp, q, hq, hpq⟩ := hA.nontrivial
  have hex : ∃ B : Set ℕ, B ∈ p ∧ B ∉ q := by
    by_contra hn
    push Not at hn
    exact hpq (Ultrafilter.eq_of_le (show (q : Filter ℕ) ≤ p from hn)).symm
  obtain ⟨B, hpB, hqB⟩ := hex
  have hL : (trace S (A ∩ B)).Nonempty := ⟨p, hp.1, inter_mem hp.2 hpB⟩
  have hR : (trace S (A ∩ Bᶜ)).Nonempty :=
    ⟨q, hq.1, inter_mem hq.2 (Ultrafilter.compl_mem_iff_notMem.mpr hqB)⟩
  have he : trace S A = trace S (A ∩ B) ∪ trace S (A ∩ Bᶜ) := by
    ext r
    change (r ∈ S ∧ A ∈ r) ↔
      (r ∈ S ∧ A ∩ B ∈ r) ∨ (r ∈ S ∧ A ∩ Bᶜ ∈ r)
    constructor
    · intro h
      by_cases hb : B ∈ r
      · exact Or.inl ⟨h.1, inter_mem h.2 hb⟩
      · exact Or.inr ⟨h.1, inter_mem h.2 (Ultrafilter.compl_mem_iff_notMem.mpr hb)⟩
    · rintro (h | h)
      · exact ⟨h.1, mem_of_superset h.2 inter_subset_left⟩
      · exact ⟨h.1, mem_of_superset h.2 inter_subset_left⟩
  have hd : Disjoint (A ∩ B) (A ∩ Bᶜ) := by
    exact disjoint_left.mpr fun _ h₁ h₂ ↦ h₂.2 h₁.2
  rw [he, infinite_union] at hA
  rcases hA with h | h
  · exact ⟨A ∩ Bᶜ, A ∩ B, inter_subset_left, inter_subset_left, hd.symm, hR, h⟩
  · exact ⟨A ∩ B, A ∩ Bᶜ, inter_subset_left, inter_subset_left, hd, hL, h⟩

/-- A remaining support whose trace is infinite. -/
def State (S : Set (Ultrafilter ℕ)) := {A : Set ℕ // (trace S A).Infinite}

/-- The occupied piece removed at one stage. -/
def piece {S : Set (Ultrafilter ℕ)} (a : State S) : Set ℕ := (split a.property).choose

/-- The support retained for the next stage. -/
def next {S : Set (Ultrafilter ℕ)} (a : State S) : State S :=
  ⟨(split a.property).choose_spec.choose,
    (split a.property).choose_spec.choose_spec.2.2.2.2⟩

/-- Each splitting stage supplies the required inclusions and occupied piece. -/
theorem step_spec {S : Set (Ultrafilter ℕ)} (a : State S) :
    piece a ⊆ a.val ∧ (next a).val ⊆ a.val ∧
      Disjoint (piece a) (next a).val ∧ (trace S (piece a)).Nonempty := by
  have h := (split a.property).choose_spec.choose_spec
  exact ⟨h.1, h.2.1, h.2.2.1, h.2.2.2.1⟩

/-- Successive retained supports, starting with the whole set of integers. -/
def states {S : Set (Ultrafilter ℕ)} (hS : S.Infinite) : ℕ → State S
  | 0 => ⟨univ, by
      have he : trace S univ = S := by
        ext p
        exact ⟨fun h ↦ h.1, fun h ↦ ⟨h, univ_mem⟩⟩
      rw [he]
      exact hS⟩
  | n + 1 => next (states hS n)

/-- Retained supports decrease. -/
theorem states_antitone {S : Set (Ultrafilter ℕ)} (hS : S.Infinite) :
    Antitone (fun n ↦ (states hS n).val) :=
  antitone_nat_of_succ_le fun n ↦ (step_spec (states hS n)).2.1

/-- Every infinite collection of ultrafilters contains a disjointly supported sequence. -/
theorem exists_disjoint_supports {S : Set (Ultrafilter ℕ)} (hS : S.Infinite) :
    ∃ (p : ℕ → Ultrafilter ℕ) (A : ℕ → Set ℕ),
      (∀ n, p n ∈ S) ∧ (∀ n, A n ∈ p n) ∧
        Pairwise (fun a b ↦ Disjoint (A a) (A b)) := by
  let A := fun n ↦ piece (states hS n)
  have hp : ∀ n, (trace S (A n)).Nonempty := fun n ↦ (step_spec (states hS n)).2.2.2
  choose p hp using hp
  refine ⟨p, A, fun n ↦ (hp n).1, fun n ↦ (hp n).2, ?_⟩
  have hd {i j : ℕ} (hij : i < j) : Disjoint (A i) (A j) := by
    have hs : A j ⊆ (states hS (i + 1)).val :=
      (step_spec (states hS j)).1.trans (states_antitone hS (Nat.succ_le_of_lt hij))
    exact (step_spec (states hS i)).2.2.1.mono_right hs
  intro i j hij
  rcases lt_or_gt_of_ne hij with h | h
  · exact hd h
  · exact (hd h).symm

/-- Every infinite closed subset of beta N has cardinality two to the continuum. -/
theorem cardinal_infinite_closed {S : Set (Ultrafilter ℕ)} (hS : IsClosed S)
    (hI : S.Infinite) : Cardinal.mk S = 2 ^ Cardinal.continuum := by
  obtain ⟨p, A, hpS, hpA, hA⟩ := exists_disjoint_supports hI
  exact NovakUltrafilterEmbedding.cardinal_closed_of_disjoint_supports hS p hpS A hA hpA

end TopologyByExample.NovakDisjointSupports
