/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MADSplitting

/-!
# Countably many capturing slices of a maximal almost-disjoint family

Repeated binary splitting produces disjoint subfamilies. A positive
pseudointersection of the underlying sets preserves every capturing property,
so each positive subset meets infinitely many members of every labelled slice.
This is the countable slicing construction in van Douwen's Lemma 7.5.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set

namespace TopologyByExample.MADSlicing

/-- Enlarging the family preserves support. -/
theorem support_family_mono {𝒜 ℬ : Set (Set ℕ)} (h : 𝒜 ⊆ ℬ) (S : Set ℕ) :
    support 𝒜 S ⊆ support ℬ S := fun _ hA ↦ ⟨h hA.1, hA.2⟩

/-- Enlarging the family preserves positivity. -/
theorem Positive.family_mono {𝒜 ℬ : Set (Set ℕ)} {S : Set ℕ}
    (hS : Positive 𝒜 S) (h : 𝒜 ⊆ ℬ) : Positive ℬ S :=
  hS.mono (support_family_mono h S)

/-- A capturing property persists on an almost contained underlying set. -/
theorem Captures.mono_almost {𝒜 ℬ : Set (Set ℕ)} {S T : Set ℕ}
    (h : Captures 𝒜 ℬ T) (hST : S ⊆* T) : Captures 𝒜 ℬ S := by
  intro U hUS hU
  have hu : U ⊆* U ∩ T := by
    exact hST.subset (by rintro x ⟨hx, hn⟩; exact ⟨hUS hx, fun ht ↦ hn ⟨hx, ht⟩⟩)
  exact (h (U ∩ T) inter_subset_right (hU.mono_almost hu)).mono_almost
    (almostSubset_of_subset inter_subset_left)

/-- An infinite maximal almost-disjoint family has disjoint capturing subfamilies. -/
theorem exists_disjoint_capturing_slices {𝒜 : Set (Set ℕ)}
    (h𝒜 : IsMaximalAlmostDisjointFamily 𝒜) (hInf : 𝒜.Infinite) :
    ∃ Y : Set ℕ, Positive 𝒜 Y ∧ ∃ C : ℕ → Set (Set ℕ),
      (∀ n, C n ⊆ 𝒜) ∧ Pairwise (fun m n ↦ Disjoint (C m) (C n)) ∧
      ∀ n, Captures 𝒜 (C n) Y := by
  classical
  let State := {p : Set (Set ℕ) × Set ℕ //
    p.1 ⊆ 𝒜 ∧ Positive 𝒜 p.2 ∧ Captures 𝒜 p.1 p.2}
  have hP := positivePCollection_of_maximal h𝒜
  have hstep (s : State) : ∃ u : State,
      u.val.1 ⊆ s.val.1 ∧ u.val.2 ⊆ s.val.2 ∧
      Captures 𝒜 (s.val.1 \ u.val.1) u.val.2 := by
    obtain ⟨n, T, hT, hp, hc⟩ := exists_capturing_split h𝒜.toIsAlmostDisjointFamily
      hP s.property.1 s.property.2.1 s.property.2.2
    refine ⟨⟨(piece s.val.1 n false, T),
      (piece_subset _ _ _).trans s.property.1, hp, hc false⟩,
      piece_subset _ _ _, hT, ?_⟩
    simpa only [piece_true_eq_sdiff] using hc true
  choose next hB hY hc using hstep
  let s : ℕ → State := Nat.rec
    ⟨(𝒜, univ), subset_rfl, positive_univ h𝒜.toIsAlmostDisjointFamily hInf,
      captures_self _ _⟩ fun _ u ↦ next u
  have hBA : Antitone (fun n ↦ (s n).val.1) :=
    antitone_nat_of_succ_le fun n ↦ hB (s n)
  have hYA : Antitone (fun n ↦ (s n).val.2) :=
    antitone_nat_of_succ_le fun n ↦ hY (s n)
  obtain ⟨Y, hpos, hsub⟩ := hP (fun n ↦ (s n).val.2) hYA
    (fun n ↦ (s n).property.2.1)
  let C : ℕ → Set (Set ℕ) := fun n ↦ (s n).val.1 \ (s (n + 1)).val.1
  refine ⟨Y, hpos, C, fun n ↦ sdiff_subset.trans (s n).property.1, ?_, ?_⟩
  · intro m n hmn
    apply disjoint_left.mpr
    rintro A hAm hAn
    rcases lt_or_gt_of_ne hmn with h | h
    · exact hAm.2 (hBA (Nat.succ_le_of_lt h) hAn.1)
    · exact hAn.2 (hBA (Nat.succ_le_of_lt h) hAm.1)
  · intro n
    exact (hc (s n)).mono_almost (hsub (n + 1))

/-- Label a family by disjoint subfamilies, sending the unused members to zero. -/
def sliceLabel (C : ℕ → Set (Set ℕ)) (A : Set ℕ) : ℕ := by
  classical
  exact if h : ∃ n, A ∈ C n then h.choose else 0

/-- A member of a disjoint slice receives that slice's label. -/
theorem sliceLabel_eq {C : ℕ → Set (Set ℕ)}
    (hC : Pairwise (fun m n ↦ Disjoint (C m) (C n)))
    {A : Set ℕ} {n : ℕ} (hA : A ∈ C n) : sliceLabel C A = n := by
  classical
  have hex : ∃ k, A ∈ C k := ⟨n, hA⟩
  rw [sliceLabel, dite_eq_left hex]
  by_contra hn
  exact disjoint_left.mp (hC hn) hex.choose_spec hA

/-- A positive restriction admits countably many labelled slices, each capturing all positives. -/
theorem exists_slicing {𝒜 : Set (Set ℕ)}
    (h𝒜 : IsMaximalAlmostDisjointFamily 𝒜) (hInf : 𝒜.Infinite) :
    ∃ Y : Set ℕ, Positive 𝒜 Y ∧ ∃ L : Set ℕ → ℕ,
      ∀ n, Captures 𝒜 {A | A ∈ 𝒜 ∧ L A = n} Y := by
  obtain ⟨Y, hY, C, hCA, hd, hc⟩ := exists_disjoint_capturing_slices h𝒜 hInf
  refine ⟨Y, hY, sliceLabel C, ?_⟩
  intro n S hS hpos
  exact (hc n S hS hpos).family_mono
    (fun A hA ↦ ⟨hCA n hA, sliceLabel_eq hd hA⟩)

end TopologyByExample.MADSlicing
