/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteTestSeparation
public import TopologyByExample.Spaces.FiniteTestSamples

/-!
# Conflicting finite prescriptions with countable column ranges

In a family with a fixed number of tests, remove one common test
where all labels agree. This gives an induction on the number of tests.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FiniteTests.Data

open Set Topology TopologicalSpace

variable (D : Data)

open Space

/-- For countable column ranges every family of pairwise conflicting
finite prescriptions is countable. -/
theorem conflicts_countable (hc : D.SmallColumns) (h : D.Y → Finset D.I)
    (A : Set D.Y) (ha : ∀ y ∈ A, ∀ z ∈ A, y ≠ z → D.Conflict y z (h y) (h z)) :
    A.Countable := by
  classical
  suffices aux : ∀ (n : ℕ) (f : D.Y → Finset D.I) (S : Set D.Y),
      (∀ y ∈ S, (f y).card = n) →
      (∀ y ∈ S, ∀ z ∈ S, y ≠ z → D.Conflict y z (f y) (f z)) → S.Countable by
    have hc (n : ℕ) : {y ∈ A | (h y).card = n}.Countable :=
      aux n h _ (fun _ hy ↦ hy.2) fun y hy z hz ↦ ha y hy.1 z hz.1
    refine (countable_iUnion hc).mono fun y hy ↦ ?_
    rw [mem_iUnion]
    exact ⟨_, hy, rfl⟩
  intro n
  induction n with
  | zero =>
    intro f S hsize hp
    apply Set.Subsingleton.countable
    intro y hy z hz
    by_contra hn
    obtain ⟨i, hi, -⟩ := hp y hy z hz hn
    exact Finset.notMem_empty i (Finset.card_eq_zero.mp (hsize y hy) ▸ hi)
  | succ n ih =>
    intro f S hsize hp
    rcases S.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
    · exact countable_empty
    let F (i : D.I) (v : D.K) := {y ∈ S | i ∈ f y ∧ D.label i y = v}
    have hF (i : D.I) (v : D.K) : (F i v).Countable := by
      refine ih (fun y ↦ (f y).erase i) _ (fun y hy ↦ ?_) fun y hy z hz hn ↦ ?_
      · rw [Finset.card_erase_of_mem hy.2.1, hsize y hy.1, Nat.add_sub_cancel]
      obtain ⟨j, hj, hk, he⟩ := hp y hy.1 z hz.1 hn
      have hne : j ≠ i := by
        rintro rfl
        exact he (hy.2.2.trans hz.2.2.symm)
      exact ⟨j, Finset.mem_erase.mpr ⟨hne, hj⟩, Finset.mem_erase.mpr ⟨hne, hk⟩, he⟩
    refine (((f x).finite_toSet.countable.biUnion
      (fun i _ ↦ (hc i).biUnion fun v _ ↦ hF i v)).insert x).mono fun y hy ↦ ?_
    rcases eq_or_ne y x with rfl | hn
    · exact Or.inl rfl
    obtain ⟨i, hi, hj, -⟩ := hp x hx y hy hn.symm
    exact Or.inr (mem_iUnion₂.mpr ⟨i, hi,
      mem_iUnion₂.mpr ⟨D.label i y, mem_range_self y, hy, hj, rfl⟩⟩)

theorem separates_iff_small (hc : D.SmallColumns) : D.Separates ↔ Countable D.Y := by
  refine ⟨?_, D.separates_of_countable⟩
  rintro ⟨h, hh⟩
  exact countable_univ_iff.mp (D.conflicts_countable hc h univ fun y _ z _ ↦ hh y z)

theorem small_of_countable [Countable D.K] : D.SmallColumns :=
  fun _ ↦ Set.to_countable _

theorem separates_iff_countable [Countable D.K] : D.Separates ↔ Countable D.Y :=
  D.separates_iff_small D.small_of_countable

end TopologyByExample.FiniteTests.Data
