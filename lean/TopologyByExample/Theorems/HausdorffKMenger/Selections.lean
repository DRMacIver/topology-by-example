/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HausdorffKMenger.Bounds
public import TopologyByExample.Theorems.HausdorffKMenger.Tests
public import TopologyByExample.Theorems.StrategicCompactBounds
public import TopologyByExample.Theorems.AdaptiveTargetCovers
import Mathlib.Tactic.TypeStar
import all TopologyByExample.Theorems.CoverGames

/-!
# Countable cofinality for hits on compact and closed sets

Encode the compact obstacles hit by a compact set as a point of Cantor
space. At skipped coordinates prescribe a common auxiliary point.
Countably many compact bounds suffice for the admissible choices in
each of the countably many closed tests. By σ-compactness one obtains
the same conclusion for countable families of closed sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.CoverGames

open Hausdorff

variable {X : Type*} [TopologicalSpace X] [T2Space X] [CompactlyCoherentSpace X]

/-- On a countable family of compact obstacles, the hit patterns of compact
sets have a countable cofinal family under inclusion. -/
theorem compact_obstacle_bounds (hm : Wins .compact .fin .history X)
    (A : ℕ → Set X) (ha : ∀ n, IsCompact (A n)) :
    ∃ L : ℕ → Set X, (∀ n, IsCompact (L n)) ∧
      ∀ K : Set X, IsCompact K → ∃ j, ∀ n, (A n ∩ K).Nonempty → (A n ∩ L j).Nonempty := by
  classical
  cases isEmpty_or_nonempty X with
  | inl he =>
    exact ⟨fun _ ↦ ∅, fun _ ↦ isCompact_empty,
      fun _ _ ↦ ⟨0, fun _ ⟨x, _⟩ ↦ isEmptyElim x⟩⟩
  | inr he =>
    let p : X := Classical.choice he
    let F := insert ({p} : Set X) (range A)
    have hc : ∀ C ∈ F, IsCompact C := by
      rintro C (rfl | ⟨i, rfl⟩)
      · exact isCompact_singleton
      exact ha i
    obtain ⟨D, hd, hb, ht, he⟩ := obstacle_tests hm ((countable_range A).insert {p}) hc
    let H (n : ℕ) := ⋃ i ∈ Iic n, insert p (A i)
    have hH (n) : IsCompact (H n) :=
      (finite_Iic n).isCompact_biUnion fun i _ ↦ (ha i).insert p
    have hmono : Monotone H := fun _ _ h ↦ biUnion_subset_biUnion_left (Iic_subset_Iic.mpr h)
    let B (n : ℕ) (i : Bool) := if i then A n else {p}
    have hmB (n i) : B n i ∈ F := by
      cases i with
      | false => exact mem_insert _ _
      | true => exact mem_insert_of_mem _ (mem_range_self n)
    have hsub (n i) : B n i ⊆ H n := by
      refine Subset.trans ?_ (subset_iUnion₂ (s := fun i _ ↦ insert p (A i)) n
        (mem_Iic.mpr le_rfl))
      cases i with
      | false => exact singleton_subset_iff.mpr (mem_insert _ _)
      | true => exact subset_insert _ _
    let U (n i) := (B n i)ᶜ
    have hu (n i) : IsOpen (U n i) := (hc _ (hmB n i)).isClosed.isOpen_compl
    choose L hl hs using fun h ↦ mask_bounds hm (hd h) (he h) (hb h) hH hmono hu
    have : Nonempty {C : Set X // IsCompact C} := ⟨⟨∅, isCompact_empty⟩⟩
    obtain ⟨e, he⟩ := countable_iff_exists_subset_range.mp (countable_iUnion hl)
    refine ⟨fun j ↦ (e j).val, fun j ↦ (e j).property, fun K hk ↦ ?_⟩
    let s (n : ℕ) := decide (A n ∩ K).Nonempty
    have hmeet (n : ℕ) : (B n (s n) ∩ insert p K).Nonempty := by
      by_cases h : (A n ∩ K).Nonempty
      · have htrue : B n (s n) = A n := by simp only [B, s, decide_eq_true h, ite_true]
        rw [htrue]
        exact h.mono (inter_subset_inter_right _ (subset_insert _ _))
      exact ⟨p, by simp only [B, s, decide_eq_false h, Bool.false_eq_true, ite_false,
        mem_singleton_iff], mem_insert _ _⟩
    obtain ⟨h, hh⟩ := ht _ (hk.insert p)
    have htest : (s, id) ∈ initialTests (D h) H U := by
      intro n
      obtain ⟨v, hv, hw⟩ := hh n (fun i ↦ B i (s i)) (fun i ↦ hmB _ _) fun i ↦ hmeet _
      exact ⟨v, hv, fun i ↦ ⟨hsub _ _ (hw i), fun hn ↦ hn (hw i)⟩⟩
    obtain ⟨C, hC, hhit⟩ := hs h s htest
    obtain ⟨j, hj⟩ := he (mem_iUnion.mpr ⟨h, hC⟩)
    refine ⟨j, fun n h ↦ ?_⟩
    obtain ⟨y, hy, hout⟩ := hhit n
    have hy' : y ∈ B n (s n) := by_contra fun h ↦ hout h
    change (A n ∩ (e j).val).Nonempty
    rw [hj]
    exact ⟨y, by simpa only [B, s, decide_eq_true h, ite_true] using hy', hy⟩

/-- For a countable collection of open sets, countably many compacta
suffice to test whether every compactum lies in some member of a subfamily. -/
theorem compact_tests_of_hausdorff_kOne (hm : Wins .compact .fin .history X)
    {E : Set (Set X)} (he : E.Countable) :
    ∃ L : ℕ → Set X, (∀ n, IsCompact (L n)) ∧ ∀ K : Set X, IsCompact K →
      ∃ j, ∀ U ∈ E, IsOpen U → L j ⊆ U → K ⊆ U := by
  have : SigmaCompactSpace X := StrategicBounds.sigma_of_kOne hm
  let F := {U ∈ E | IsOpen U}
  let B (U : Set X) (n : ℕ) := compactCovering X n \ U
  let S := ⋃ U ∈ F, range (B U)
  have hf : F.Countable := he.mono fun _ h ↦ h.1
  have hs : S.Countable := hf.biUnion fun _ _ ↦ countable_range _
  obtain ⟨A, ha⟩ := (hs.insert ∅).exists_eq_range (insert_nonempty _ _)
  have hc (n : ℕ) : IsCompact (A n) := by
    have hm : A n ∈ insert ∅ S := ha.symm ▸ mem_range_self n
    rcases hm with hm | hm
    · rw [show A n = ∅ from hm]
      exact isCompact_empty
    obtain ⟨U, hu, i, hi⟩ := mem_iUnion₂.mp hm
    rw [← hi]
    exact (isCompact_compactCovering X i).inter_right hu.2.isClosed_compl
  obtain ⟨L, hl, htest⟩ := compact_obstacle_bounds hm A hc
  refine ⟨L, hl, fun K hk ↦ ?_⟩
  obtain ⟨j, hj⟩ := htest K hk
  refine ⟨j, fun U hu ho hsub y hy ↦ ?_⟩
  by_contra hout
  obtain ⟨n, hn⟩ := exists_mem_compactCovering y
  have hB : B U n ∈ S := mem_iUnion₂.mpr ⟨U, ⟨hu, ho⟩, mem_range_self n⟩
  obtain ⟨i, hi⟩ := (show B U n ∈ range A from ha ▸ mem_insert_of_mem ∅ hB)
  have hh := hj i
  rw [hi] at hh
  obtain ⟨x, hx, hL⟩ := hh ⟨y, ⟨hn, hout⟩, hy⟩
  exact hx.2 (hsub hL)

end TopologyByExample.CoverGames

/-!
## Single choices in the k-cover game on Hausdorff k₁-spaces

A countable family of compact tests for all the open sets in a sequence
of countable k-covers gives a choice from each cover that eventually
contains every compactum. Adaptive selection then gives a winning
strategy with single choices.
-/

open Filter

namespace TopologyByExample.CoverGames

variable {X : Type*} [TopologicalSpace X] [T2Space X] [CompactlyCoherentSpace X]

/-- For any sequence of k-covers, single choices can be made that contain
each compact set at all sufficiently late rounds. -/
theorem eventual_single_of_hausdorff_kOne (hm : Wins .compact .fin .history X)
    (U : ℕ → Set (Set X)) (hu : ∀ n, Legal .compact (U n)) :
    ∃ g : ℕ → Set X, (∀ n, g n ∈ U n) ∧
      ∀ K : Set X, IsCompact K → ∀ᶠ n in atTop, K ⊆ g n := by
  choose V hv hc hcov using fun n ↦ hm.selection.countable.out _ (hu n)
  obtain ⟨L, hl, htest⟩ := compact_tests_of_hausdorff_kOne hm (countable_iUnion hc)
  let C (n : ℕ) := ⋃ j ∈ Iic n, L j
  have hC (n) : IsCompact (C n) := (finite_Iic n).isCompact_biUnion fun j _ ↦ hl j
  choose g hg hs using fun n ↦ hcov n _ (hC n)
  refine ⟨g, fun n ↦ hv n (hg n), fun K hk ↦ ?_⟩
  obtain ⟨j, hj⟩ := htest K hk
  refine eventually_atTop.mpr ⟨j, fun n hn ↦ hj _ (mem_iUnion.mpr ⟨n, hg n⟩)
    ((hu n).2.1 _ (hv n (hg n))) ?_⟩
  exact fun y hy ↦ hs n (mem_iUnion₂.mpr ⟨j, hn, hy⟩)

/-- In a Hausdorff compactly coherent space a winning strategy for finite
selections from k-covers gives a winning strategy for single selections. -/
theorem strategicKRothberger_of_kOne_t2 (hm : Wins .compact .fin .history X) :
    Wins .compact .one .history X := by
  classical
  apply strategicKRothberger_of_kRothberger _ hm
  choose! g hg hcov using eventual_single_of_hausdorff_kOne hm
  refine ⟨fun U n ↦ {g U n}, ?_, fun U hu ↦ ⟨fun n ↦
    ⟨singleton_subset_iff.mpr (hg U hu n), _, rfl⟩, fun K hk ↦ ?_⟩⟩
  · intro U V n he
    rw [show U = V from funext fun i ↦ he i trivial]
  obtain ⟨n, hn⟩ := (hcov U hu K hk).exists
  exact ⟨_, mem_iUnion.mpr ⟨n, mem_singleton _⟩, hn⟩

end TopologyByExample.CoverGames
