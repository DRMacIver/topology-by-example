/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MADRestriction

/-!
# Splitting positive almost-disjoint families

Membership of a natural number gives a binary partition of a family of
subsets of the naturals. A decreasing avoidance construction cannot eliminate
one side of each partition while retaining a positive pseudointersection:
two distinct surviving members differ at one of those coordinates.
This proves the splitting step of van Douwen's Lemma 7.4 with actual subsets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set

namespace TopologyByExample.MADSlicing

/-- One side of the partition according to membership of a natural number. -/
def piece (ℬ : Set (Set ℕ)) (n : ℕ) (b : Bool) : Set (Set ℕ) :=
  {A | A ∈ ℬ ∧ (if b then n ∈ A else n ∉ A)}

/-- Each partition piece is a subfamily. -/
theorem piece_subset (ℬ : Set (Set ℕ)) (n : ℕ) (b : Bool) : piece ℬ n b ⊆ ℬ :=
  fun _ h ↦ h.1

/-- The true side is the complement of the false side within the family. -/
theorem piece_true_eq_sdiff (ℬ : Set (Set ℕ)) (n : ℕ) :
    piece ℬ n true = ℬ \ piece ℬ n false := by
  ext A
  simp [piece]

/-- On a smaller positive set, a membership partition captures all positive tests on both sides. -/
theorem exists_capturing_split {𝒜 ℬ : Set (Set ℕ)}
    (h𝒜 : IsAlmostDisjointFamily 𝒜) (hP : PositivePCollection 𝒜)
    (hBA : ℬ ⊆ 𝒜) {S : Set ℕ} (hS : Positive 𝒜 S) (hcap : Captures 𝒜 ℬ S) :
    ∃ n T, T ⊆ S ∧ Positive 𝒜 T ∧ ∀ b, Captures 𝒜 (piece ℬ n b) T := by
  classical
  by_contra hnone
  let State := {T : Set ℕ // T ⊆ S ∧ Positive 𝒜 T}
  have hbad (n : ℕ) (t : State) :
      ∃ b Y, Y ⊆ t.val ∧ Positive 𝒜 Y ∧ ¬Positive (piece ℬ n b) Y := by
    by_contra h
    apply hnone
    refine ⟨n, t.val, t.property.1, t.property.2, ?_⟩
    intro b Y hY hpos
    by_contra hn
    exact h ⟨b, Y, hY, hpos, hn⟩
  have hstep (n : ℕ) (t : State) : ∃ b, ∃ u : State,
      u.val ⊆ t.val ∧ support (piece ℬ n b) u.val = ∅ := by
    obtain ⟨b, Y, hY, hpos, hn⟩ := hbad n t
    obtain ⟨U, hUY, hU, hempty⟩ := exists_positive_unsupported h𝒜
      ((piece_subset ℬ n b).trans hBA) hpos hn
    exact ⟨b, ⟨U, (hUY.trans hY).trans t.property.1, hU⟩, hUY.trans hY, hempty⟩
  choose bit next hsub hempty using hstep
  let t : ℕ → State := Nat.rec ⟨S, subset_rfl, hS⟩ fun n u ↦ next n u
  have hanti : Antitone (fun n ↦ (t n).val) :=
    antitone_nat_of_succ_le fun n ↦ hsub n (t n)
  obtain ⟨Q, hQfirst, hQ, hQt⟩ := hP.exists_subset_first hanti
    (fun n ↦ (t n).property.2)
  have hQS : Q ⊆ S := hQfirst
  have hB := hcap Q hQS hQ
  obtain ⟨A, hA, C, hC, hAC⟩ := hB.nontrivial
  have hsmall := h𝒜.finite_inter (hBA hA.1) (hBA hC.1) hAC
  obtain ⟨n, hnA, hnAC⟩ := ((h𝒜.infinite_members A (hBA hA.1)).sdiff hsmall).nonempty
  have hnC : n ∉ C := fun h ↦ hnAC ⟨hnA, h⟩
  have hNo (Z : Set ℕ) (hZ : Z ∈ support (piece ℬ n (bit n (t n))) Q) : False := by
    have hZ' := support_mono_almost (hQt (n + 1)) hZ
    have he : support (piece ℬ n (bit n (t n))) (t (n + 1)).val = ∅ := hempty n (t n)
    rw [he] at hZ'
    exact hZ'
  cases hb : bit n (t n) with
  | false => exact hNo C ⟨by simp [piece, hb, hC.1, hnC], hC.2⟩
  | true => exact hNo A ⟨by simp [piece, hb, hA.1, hnA], hA.2⟩

end TopologyByExample.MADSlicing
