/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTriple.Basic
public import TopologyByExample.Theorems.Transversal.Hitting.Choices
import TopologyByExample.Theorems.Transversal.Hitting.AvoidBranches
import TopologyByExample.Theorems.Transversal.Hitting.Codes
import all TopologyByExample.Theorems.AlphaRowIdeals

/-!
# Enlarging the ideal of single choices

Give each row a finite initial segment on which the sets of rows admitting
a single choice form the prescribed larger ideal. Translate the original
choices into the remaining positions. This preserves the cofinite and
infinite requirements.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Cardinal

namespace TopologyByExample.Alpha.RowGraphs

open CardinalCharacteristics Transversal.Separation

variable {F G : Set (ℕ → ℕ)} {B H T J : Set (Set ℕ)}

/-- On finite initial segments of the rows one can prescribe the ideal of
single choices. The tests are undefined outside these segments. -/
private theorem initial_segments (hj : Triple.WeakLaw J) :
    ∃ (m : ℕ → ℕ) (G : Set (ℕ → ℕ)), (∀ g ∈ G, ∀ n, g n ≤ m n) ∧
      (∀ S, Evades G S → {n | ∃ k ∈ S n, k < m n} ∈ J) ∧
      ∀ E ∈ J, ∃ S, Evades G S ∧ (∀ n, S n ⊆ Iio (m n)) ∧ ∀ n ∈ E, (S n).Nonempty := by
  classical
  obtain ⟨C⟩ := exists_coding
  choose a ha using fun n ↦ ((C.finite_reserved n).image Prod.snd).bddAbove
  let m (n : ℕ) := a n + 1
  let G : Set (ℕ → ℕ) := {g | (∀ n, g n ≤ m n) ∧
    ∀ Q ∈ J, {n | ∃ k, (n, k) ∈ C.hits Q ∧ g n = k + 1}.Finite}
  refine ⟨m, G, fun _ hg ↦ hg.1, ?_, ?_⟩
  · intro S hs
    let E := {n | ∃ k ∈ S n, k < m n}
    by_contra hn
    choose! f hf hb using fun n (h : n ∈ E) ↦ show ∃ k ∈ S n, k < m n from h
    have hc : #(∅ : Set (Set ℕ)) < boundingNumber :=
      countable_empty.le_aleph0.trans_lt aleph0_lt_boundingNumber
    have ho : orth (orth (∅ : Set (Set ℕ))) ⊆ J := by
      intro A hA
      have h := hA A (by intro _ ha; cases ha)
      rw [inter_self] at h
      exact hj.finite h
    obtain ⟨Z, hz, hi, -, ht⟩ := avoid_branches hc ho hj hn fun n ↦ C.code (n, f n)
    -- The restriction to Z is a forbidden partial function.
    let g := Z.indicator fun n ↦ f n + 1
    have hg : g ∈ G := by
      constructor
      · intro n
        unfold g
        by_cases h : n ∈ Z
        · rw [indicator_of_mem h]
          exact hb n (hz h)
        rw [indicator_of_notMem h]
        exact Nat.zero_le _
      intro Q hQ
      refine (ht Q hQ).subset ?_
      rintro n ⟨k, hk, he⟩
      unfold g at he
      by_cases h : n ∈ Z
      · rw [indicator_of_mem h] at he
        obtain rfl := Nat.succ.inj he
        exact ⟨h, C.agrees Q _ (.inr hk)⟩
      rw [indicator_of_notMem h] at he
      exact (Nat.succ_ne_zero _ he.symm).elim
    exact hi ((hs g hg).subset fun n h ↦ ⟨f n, hf n (hz h), indicator_of_mem h _⟩)
  intro E he
  refine ⟨fun n ↦ {k | (n, k) ∈ C.hits E}, fun _ hg ↦ hg.2 E he, ?_, ?_⟩
  · intro n k hk
    exact Nat.lt_succ_of_le (ha n ⟨(n, k), ⟨rfl, C.in_reserved E hk⟩, rfl⟩)
  intro n hn
  obtain ⟨⟨i, k⟩, (rfl : i = n), hk⟩ := C.hit E n hn
  exact ⟨k, hk⟩

/-- Move each positive code to the tail of its row, preserving absence. -/
private def shift (m f : ℕ → ℕ) (n : ℕ) : ℕ :=
  match f n with
  | 0 => 0
  | k + 1 => m n + k + 1

/-- Test the translated functions by pulling choices back along translation. -/
private theorem evades_shift (m : ℕ → ℕ) (S : ℕ → Set ℕ) :
    Evades (shift m '' F ∪ G) S ↔
      Evades F (fun n ↦ (m n + ·) ⁻¹' S n) ∧ Evades G S := by
  have eq (f : ℕ → ℕ) : {n | ∃ k ∈ S n, shift m f n = k + 1} =
      {n | ∃ k ∈ (m n + ·) ⁻¹' S n, f n = k + 1} := by
    ext n
    simp only [mem_ofPred_eq, mem_preimage, shift]
    cases f n with
    | zero => simp only [Nat.zero_ne_add_one, and_false, exists_false]
    | succ k => simp only [Nat.succ.injEq, exists_eq_right']
  simp only [Evades, forall_mem_union, forall_mem_image, eq]

/-- The cofinite and infinite requirements are insensitive to a finite prefix. -/
private theorem takes_tail (q : Portion) (hq : q ≠ .hit) (m : ℕ) (S : Set ℕ) :
    q.Takes univ S ↔ q.Takes univ ((m + ·) ⁻¹' S) := by
  have hf (A : Set ℕ) : A.Finite ↔ ((m + ·) ⁻¹' A).Finite := by
    refine ⟨fun h ↦ h.preimage (add_right_injective m).injOn, fun h ↦ ?_⟩
    refine ((finite_Iio m).union (h.image (m + ·))).subset ?_
    intro k hk
    by_cases hkm : k < m
    · exact .inl hkm
    obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le (le_of_not_gt hkm)
    exact .inr ⟨j, hk, rfl⟩
  cases q with
  | cofinite => exact hf (univ \ S)
  | infinite => exact not_congr (hf (univ ∩ S))
  | hit => exact (hq rfl).elim

/-- Enlarge the ideal of single choices to any containing ideal, leaving the
cofinite and infinite ideals unchanged. -/
theorem Presents.enlarge (p : Presents F B H T) (hj : Triple.WeakLaw J) (hs : T ⊆ J) :
    ∃ F', Presents F' B H J := by
  obtain ⟨m, G, hm, hsmall, hcover⟩ := initial_segments hj
  have stable (q : Portion) (hq : q ≠ .hit) : permits q (shift m '' F ∪ G) = permits q F := by
    refine Subset.antisymm ?_ ?_
    · rintro E ⟨S, hS, he⟩
      exact ⟨_, ((evades_shift m S).mp hS).1, fun n hn ↦ (takes_tail q hq _ _).mp (he n hn)⟩
    rintro E ⟨S, hS, he⟩
    let A (n : ℕ) := (m n + ·) '' S n
    have ha : (fun n ↦ (m n + ·) ⁻¹' A n) = S :=
      funext fun n ↦ preimage_image_eq _ (add_right_injective (m n))
    refine ⟨A, (evades_shift m A).mpr ⟨ha.symm ▸ hS, ?_⟩, fun n hn ↦ ?_⟩
    · intro g hg
      refine finite_empty.subset ?_
      rintro n ⟨_, ⟨k, -, rfl⟩, h⟩
      exact (Nat.lt_succ_of_le (Nat.le_add_right (m n) k)).not_ge (h.ge.trans (hm g hg n))
    exact (takes_tail q hq _ _).mpr ((congrFun ha n).symm ▸ he n hn)
  refine ⟨_, (stable .cofinite (by nofun)).trans p.cofinite,
    (stable .infinite (by nofun)).trans p.infinite, Subset.antisymm ?_ ?_⟩
  · rintro E ⟨S, hS, he⟩
    obtain ⟨hF, hG⟩ := (evades_shift m S).mp hS
    have ht : {n | ∃ k, m n + k ∈ S n} ∈ T := by
      rw [← p.hit]
      exact ⟨_, hF, fun _ ⟨k, hk⟩ ↦ ⟨k, trivial, hk⟩⟩
    refine hj.lower ?_ (hj.union (hsmall S hG) (hs ht))
    intro n hn
    obtain ⟨k, -, hk⟩ := he n hn
    by_cases h : k < m n
    · exact .inl ⟨k, hk, h⟩
    obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le (le_of_not_gt h)
    exact .inr ⟨j, hk⟩
  intro E he
  obtain ⟨S, hS, hb, hh⟩ := hcover E he
  refine ⟨S, (evades_shift m S).mpr ⟨?_, hS⟩, fun n hn ↦ ?_⟩
  · intro f _
    refine finite_empty.subset ?_
    rintro n ⟨k, hk, -⟩
    exact (Nat.le_add_right (m n) k).not_gt (hb n hk)
  obtain ⟨k, hk⟩ := hh n hn
  exact ⟨k, trivial, hk⟩

end TopologyByExample.Alpha.RowGraphs
