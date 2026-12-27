/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GammaSelection
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames

/-!
# Winning Rothberger strategies give γ-subcovers

At each step keep only finitely many histories. A single member of the ω-cover
contains a possible response for each history. Keeping both a history and its
extension allows us to skip arbitrary innings in the selected sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter

namespace TopologyByExample.SelectionPrinciples

open CoverGames

variable {X : Type*} [TopologicalSpace X]

private abbrev History (X : Type*) := ℕ × (ℕ → Set (Set X))

private def extend (p : History X) (W : Set (Set X)) : History X :=
  (p.1 + 1, fun i ↦ if i < p.1 then p.2 i else W)

/-- At a given history, all neighbourhoods of one point can be reached by
responses to legal moves. -/
private theorem response_center [Nonempty X]
    {F : (ℕ → Set (Set X)) → ℕ → Set (Set X)}
    (hw : ∀ U, (∀ n, Legal .point (U n)) →
      ∀ n, F U n ⊆ U n ∧ Size.one.allows (F U n)) (p : History X) :
    ∃ x : X, ∀ A, IsOpen A → x ∈ A → (∀ i < p.1, Legal .point (p.2 i)) →
      ∃ W, Legal .point W ∧ ∀ B ∈ F (extend p W).2 p.1, B ⊆ A := by
  classical
  by_contra h
  push Not at h
  choose A ho ha hp hbad using h
  obtain ⟨x⟩ := ‹Nonempty X›
  have hl : Legal .point (range A) := by
    refine ⟨⟨_, mem_range_self x⟩, forall_mem_range.mpr ho, fun h ↦ (h rfl).elim, ?_⟩
    rintro _ ⟨y, rfl⟩
    exact ⟨_, mem_range_self y, singleton_subset_iff.mpr (ha y)⟩
  have he (i : ℕ) : Legal .point ((extend p (range A)).2 i) := by
    by_cases hi : i < p.1
    · simpa only [extend, ite_eq_left hi] using hp x i hi
    simpa only [extend, ite_eq_right hi] using hl
  obtain ⟨hs, B, hb⟩ := hw _ he p.1
  have hm : B ∈ range A := by
    have := hs (show B ∈ F (extend p (range A)).2 p.1 by rw [hb]; exact rfl)
    simpa only [extend, lt_self_iff_false, ite_false] using this
  obtain ⟨y, rfl⟩ := hm
  obtain ⟨C, hc, he⟩ := hbad y _ hl
  rw [hb, mem_singleton_iff] at hc
  exact he (subset_of_eq hc)

/-- A winning strategy for the second player in the Rothberger game
gives a γ-subcover of any open ω-cover. -/
theorem OmegaGamma.of_strategic (h : Wins .point .one .history X) : OmegaGamma X := by
  classical
  intro U hu
  obtain ⟨A, ha⟩ := hu.1.nonempty
  obtain ⟨a, _⟩ := (ne_univ_iff_exists_notMem _).mp fun he : A = univ ↦ hu.1.not_univ (he ▸ ha)
  have : Nonempty X := ⟨a⟩
  obtain ⟨F, hF, hw⟩ := h.out
  choose x hx using response_center (fun V hv ↦ (hw V hv).1)
  choose! W hw' hr using hx
  choose V hv hmem using fun S : Finset (History X) ↦ hu.2.finite_subset (S.image x)
  let next (S : Finset (History X)) (p : History X) := extend p (W p (V S))
  let S : ℕ → Finset (History X) :=
    Nat.rec {(0, fun _ ↦ ∅)} fun _ s ↦ s ∪ s.image (next s)
  have he (n : ℕ) : S (n + 1) = S n ∪ (S n).image (next (S n)) := rfl
  have hm : Monotone S := monotone_nat_of_le_succ fun n ↦ by
    rw [he]
    exact Finset.subset_union_left
  refine ⟨range fun n ↦ V (S n), range_subset_iff.mpr fun n ↦ hv _,
    range_mem_gammaCovers_of_eventually _ (fun n ↦ hu.1.isOpen _ (hv _))
      (fun n h' ↦ hu.1.not_univ (h' ▸ hv (S n))) fun y ↦ ?_⟩
  by_contra hy
  obtain ⟨k, hk, hmiss⟩ := extraction_of_frequently_atTop (not_eventually.mp hy)
  let p : ℕ → History X := Nat.rec (0, fun _ ↦ ∅) fun n ↦ next (S (k n))
  have hp (n : ℕ) : p (n + 1) = next (S (k n)) (p n) := rfl
  have hn (n : ℕ) : (p n).1 = n := by
    induction n with
    | zero => rfl
    | succ n ih => exact congrArg Nat.succ ih
  have hs (n : ℕ) : p n ∈ S (k n) := by
    induction n with
    | zero => exact hm (Nat.zero_le _) (Finset.mem_singleton_self _)
    | succ n ih =>
      apply hm (hk (Nat.lt_succ_self n))
      rw [he, hp]
      exact Finset.mem_union_right _ (Finset.mem_image_of_mem _ ih)
  have ha (n : ℕ) : x (p n) ∈ V (S (k n)) :=
    hmem _ (Finset.mem_image_of_mem _ (hs n))
  have hl (n : ℕ) : ∀ i < (p n).1, Legal .point ((p n).2 i) := by
    induction n with
    | zero => exact fun _ hi ↦ (Nat.not_lt_zero _ hi).elim
    | succ n ih =>
      intro i _
      by_cases hi : i < (p n).1
      · simpa only [hp, next, extend, ite_eq_left hi] using ih i hi
      simpa only [hp, next, extend, ite_eq_right hi] using
        hw' (p n) _ (hu.1.isOpen _ (hv _)) (ha n) ih
  let P (i : ℕ) := (p (i + 1)).2 i
  have hP (i : ℕ) : Legal .point (P i) :=
    hl (i + 1) i (lt_of_lt_of_eq (Nat.lt_succ_self _) (hn (i + 1)).symm)
  have heq (i n : ℕ) (hin : i ≤ n) : P i = (p (n + 1)).2 i := by
    induction n, hin using Nat.le_induction with
    | base => rfl
    | succ n hin ih =>
      have hi : i < (p (n + 1)).1 :=
        lt_of_lt_of_eq (Nat.lt_succ_of_le hin) (hn (n + 1)).symm
      exact ih.trans (show (p (n + 1)).2 i = (p (n + 1 + 1)).2 i from (ite_eq_left hi).symm)
  obtain ⟨B, hb, hyb⟩ := (hw P hP).2 {y} ⟨y, rfl⟩
  obtain ⟨n, hnB⟩ := mem_iUnion.mp hb
  rw [hF P (p (n + 1)).2 n (heq · n ·)] at hnB
  have hnB' : B ∈ F (p (n + 1)).2 (p n).1 := (hn n).symm ▸ hnB
  exact hmiss n (hr (p n) _ (hu.1.isOpen _ (hv _)) (ha n) (hl n) B hnB' (hyb rfl))

end TopologyByExample.SelectionPrinciples
