/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Masks.Fusion

/-!
# Two rules for sets of positions

For the Fréchet example a small set has only finitely many infinite rows.
For the α₂ example the columns above the diagonal have uniformly bounded
size. The second rule rules out a complete upper triangle on an infinite set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology
namespace TopologyByExample.OpenProblems.Resolved.Masks

open RowForms

/-- Only finitely many infinite rows. -/
def fewRows : Rule where
  small S := ∃ m : ℕ, ∀ r ≥ m, {k : ℕ | (r, k) ∈ S}.Finite
  mono := by
    rintro S T ⟨m, hm⟩ h
    exact ⟨m, fun r hr ↦ (hm r hr).subset fun _ hk ↦ h hk⟩
  union := by
    rintro S T ⟨m, hm⟩ ⟨n, hn⟩
    exact ⟨max m n, fun r hr ↦ (hm r ((le_max_left _ _).trans hr)).union
      (hn r ((le_max_right _ _).trans hr))⟩
  rows := fun p ↦ ⟨p, fun _ hr ↦ finite_empty.subset fun _ h ↦ (hr.not_gt h).elim⟩

/-- The number of positions above the diagonal is bounded uniformly over columns. -/
def boundedColumns : Rule where
  small S := ∃ d : ℕ, ∀ k : ℕ, ∃ t : Finset ℕ, t.card ≤ d ∧ ∀ r < k, (r, k) ∈ S → r ∈ t
  mono := by
    rintro S T ⟨d, ht⟩ h
    exact ⟨d, fun k ↦ (ht k).imp fun _ he ↦ ⟨he.1, fun r hr hi ↦ he.2 r hr (h hi)⟩⟩
  union := by
    rintro S T ⟨d, hs⟩ ⟨e, ht⟩
    refine ⟨d + e, fun k ↦ ?_⟩
    obtain ⟨s, hd, ha⟩ := hs k
    obtain ⟨t, he, hb⟩ := ht k
    exact ⟨s ∪ t, (Finset.card_union_le _ _).trans (Nat.add_le_add hd he), fun r hr h ↦
      Finset.mem_union.mpr (Or.imp (ha r hr) (hb r hr) h)⟩
  rows := fun p ↦ ⟨p, fun _ ↦ ⟨Finset.range p, (Finset.card_range _).le,
    fun _ _ h ↦ Finset.mem_range.mpr h⟩⟩

private theorem finite_extra (L : Dual) (d : ℕ) (x : K) : (extra L d x).Finite := by
  obtain ⟨s, _, hs⟩ := extra_size L d x
  exact s.finite_toSet.subset hs

theorem repeat_strategy (a : ℕ → K) : Strategy fewRows (fun _ ↦ a) := by
  classical
  intro L _ d
  let S := {r | ∀ᶠ k in U, r ∈ Prod.fst '' extra L d (a k)}
  have hs : S.Finite := by
    by_contra h
    obtain ⟨t, ht, he⟩ := (show S.Infinite from h).exists_subset_card_eq (d + d + 1)
    obtain ⟨k, hk⟩ := ((eventually_all_finset t).mpr
      (fun r hr ↦ show ∀ᶠ k in U, r ∈ Prod.fst '' extra L d (a k) from ht hr)).exists
    obtain ⟨s, hd, hu⟩ := extra_size L d (a k)
    have hsub : t ⊆ s.image Prod.fst := by
      intro r hr
      obtain ⟨i, hi, rfl⟩ := hk r hr
      exact Finset.mem_image_of_mem _ (hu hi)
    exact Nat.not_succ_le_self _ (he.ge.trans
      ((Finset.card_le_card hsub).trans (Finset.card_image_le.trans hd)))
  let R (n : ℕ) (_ : Set K) (x : K) := ∀ r ≤ n, r ∉ S → r ∉ Prod.fst '' extra L d x
  refine ⟨R, fun n _ _ ↦ ?_, fun u j hu ↦ ?_⟩
  · unfold R
    refine (eventually_all_finite (finite_Iic n)).mpr fun r _ ↦ ?_
    by_cases h : r ∈ S
    · exact Eventually.of_forall fun _ hn ↦ (hn h).elim
    exact (Ultrafilter.eventually_not.mpr h).mono fun _ he _ ↦ he
  obtain ⟨m, hm⟩ := hs.bddAbove
  refine ⟨m + 1, fun r hr ↦ ?_⟩
  have hf := (finite_Iio r).biUnion (fun n _ ↦ finite_extra L d (u n))
  refine (hf.image Prod.snd).subset ?_
  intro k hk
  obtain ⟨n, hn, he⟩ := mem_iUnion₂.mp hk
  have hnr : n < r := lt_of_not_ge fun h ↦
    hu n hn r h (fun hs ↦ hr.not_gt (Nat.lt_succ_of_le (hm hs))) (mem_image_of_mem _ he)
  exact ⟨(r, k), mem_iUnion₂.mpr ⟨n, hnr, he⟩, rfl⟩

/-- Avoid all columns already used, except at positions below the diagonal. -/
theorem column_strategy {a : ℕ → ℕ → K} (ha : ∀ n, Tendsto (a n) atTop (𝓝 0)) :
    Strategy boundedColumns a := by
  classical
  intro L hl d
  let C (B : Set K) := Prod.snd '' (⋃ x ∈ B, extra L d x)
  let R (_ : ℕ) (B : Set K) (x : K) := ∀ k ∈ C B, ∀ r < k, (r, k) ∉ extra L d x
  refine ⟨R, fun n B hb ↦ ?_, fun u j hu ↦ ⟨d + d, fun k ↦ ?_⟩⟩
  · have hc : (C B).Finite := (hb.biUnion (fun x _ ↦ finite_extra L d x)).image _
    unfold R
    refine hc.eventually_all.mpr fun k _ ↦ (finite_Iio k).eventually_all.mpr fun r _ ↦ ?_
    exact ((ha n).eventually (extra_avoids hl d (r, k))).filter_mono (Ultrafilter.of_le _)
  by_cases h : ∃ n ≥ j, ∃ r < k, (r, k) ∈ extra L d (u n)
  · obtain ⟨n, hn, r, hr, hnk⟩ := h
    obtain ⟨s, hs, he⟩ := extra_size L d (u n)
    refine ⟨s.image Prod.fst, Finset.card_image_le.trans hs, fun i hi h ↦ ?_⟩
    obtain ⟨m, hm, hm'⟩ := mem_iUnion₂.mp h
    rcases lt_trichotomy n m with hlt | rfl | hgt
    · exact (hu m hm k ⟨(r, k), mem_iUnion₂.mpr ⟨_, ⟨n, hlt, rfl⟩, hnk⟩, rfl⟩ i hi hm').elim
    · exact Finset.mem_image_of_mem _ (he hm')
    exact (hu n hn k ⟨(i, k), mem_iUnion₂.mpr ⟨_, ⟨m, hgt, rfl⟩, hm'⟩, rfl⟩ r hr hnk).elim
  refine ⟨∅, Nat.zero_le _, fun r hr h' ↦ ?_⟩
  obtain ⟨n, hn, he⟩ := mem_iUnion₂.mp h'
  exact (h ⟨n, hn, r, hr, he⟩).elim

end TopologyByExample.OpenProblems.Resolved.Masks
