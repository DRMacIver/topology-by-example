/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GoodDowkerTopology
public import TopologyByExample.Theorems.ClubGuessingStarLevels
public import TopologyByExample.Theorems.CountablyMetacompactDecreasing

/-!
# Uncountable closed sets in Good's ordinal space

Club guessing propagates an uncountable closed set from one stationary level to
every higher level. Two uncountable closed sets must intersect. The decreasing
closed upper levels then obstruct countable metacompactness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Order Filter Topology

namespace TopologyByExample.GoodDowker

open OrdinalCombinatorics

variable (G : ClubGuessingStarSequence) (S : StationaryLevels)

/-- A cofinal ladder intersection in the preceding level converges to its centre. -/
theorem mem_closure_of_hits {A : Set (Space G S.level)} (a : LimitStage) (n : ℕ)
    (ha : S.level a = n + 1) (hA : ∀ x ∈ A, S.level x = n)
    (hh : (G.ladder a).HitsCofinally A) : ofOrdinal G S.level a.val ∈ closure A := by
  rw [mem_closure_iff]
  intro U hU haU
  obtain ⟨k, hk⟩ := hU (ofOrdinal G S.level a.val) haU
  obtain ⟨j, hj, hjA⟩ := hh ((G.ladder a).point k) ((G.ladder a).below k)
  have hkj : k < j := (G.ladder a).strictMono.lt_iff_lt.1 hj
  obtain ⟨i, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : j ≠ 0)
  refine ⟨(G.ladder a).point (i + 1), hk ?_, hjA⟩
  exact (mem_basicSet_limit_iff G S.level a k _).2
    (Or.inr ⟨i, by omega, by rw [hA _ hjA, ha], mem_basic G S.level _ _⟩)

/-- Uncountability on a level forces a club of points of the next level into a closed set. -/
theorem club_next_level {A : Set (Space G S.level)} (hAc : IsClosed A) (n : ℕ)
    (hAn : ¬{x ∈ A | S.level x = n}.Countable) :
    ∃ C : Set OmegaOne, IsClub C ∧ ∀ a ∈ C, S.level a = n + 1 → ofOrdinal G S.level a ∈ A := by
  obtain ⟨C, hC, hCA⟩ := G.guesses {x ∈ A | S.level x = n} hAn
  refine ⟨C, hC, ?_⟩
  intro a ha hlev
  obtain ⟨halim, hh⟩ := hCA a ha
  apply hAc.closure_subset
  apply closure_mono (s := {x ∈ A | S.level x = n}) (t := A) (fun _ hx ↦ hx.1)
  exact mem_closure_of_hits G S (A := {x ∈ A | S.level x = n})
    ⟨a, halim⟩ n hlev (fun _ hx ↦ hx.2) hh

/-- A closed set uncountable on one level is uncountable on the next. -/
theorem uncountable_next_level {A : Set (Space G S.level)} (hAc : IsClosed A) (n : ℕ)
    (hAn : ¬{x ∈ A | S.level x = n}.Countable) :
    ¬{x ∈ A | S.level x = n + 1}.Countable := by
  obtain ⟨C, hC, hCA⟩ := club_next_level G S hAc n hAn
  apply uncountable_of_isStationary
  exact (isStationary_inter_club (S.stationary (n + 1)) hC).mono
    (fun a ha ↦ ⟨hCA a ha.2 ha.1, ha.1⟩)

/-- Uncountability propagates through all later finite levels. -/
theorem uncountable_later_level {A : Set (Space G S.level)} (hAc : IsClosed A)
    {n m : ℕ} (hnm : n ≤ m) (hAn : ¬{x ∈ A | S.level x = n}.Countable) :
    ¬{x ∈ A | S.level x = m}.Countable := by
  induction m, hnm using Nat.le_induction with
  | base => exact hAn
  | succ m _ ih => exact uncountable_next_level G S hAc m ih

/-- An uncountable set has an uncountable intersection with one finite level. -/
theorem exists_uncountable_level {A : Set (Space G S.level)} (hA : ¬A.Countable) :
    ∃ n, ¬{x ∈ A | S.level x = n}.Countable := by
  by_contra! hc
  apply hA
  apply (countable_iUnion hc).mono
  intro x hx
  exact mem_iUnion.2 ⟨S.level x, hx, rfl⟩

/-- Two uncountable closed subsets of Good's ordinal space intersect. -/
theorem closed_inter_nonempty {A B : Set (Space G S.level)}
    (hAc : IsClosed A) (hBc : IsClosed B) (hA : ¬A.Countable) (hB : ¬B.Countable) :
    (A ∩ B).Nonempty := by
  obtain ⟨n, hn⟩ := exists_uncountable_level G S hA
  obtain ⟨m, hm⟩ := exists_uncountable_level G S hB
  let k := max n m
  have hAk := uncountable_later_level G S hAc (le_max_left n m) hn
  have hBk := uncountable_later_level G S hBc (le_max_right n m) hm
  obtain ⟨C, hC, hCA⟩ := club_next_level G S hAc k hAk
  obtain ⟨D, hD, hDB⟩ := club_next_level G S hBc k hBk
  obtain ⟨a, ha, haC, haD⟩ := S.stationary (k + 1)
    (hC.inter omegaOne_cof_ne_aleph0 hD)
  exact ⟨a, hCA a haC ha, hDB a haD ha⟩

/-- A closed set confined to finitely many lower levels is countable. -/
theorem countable_closed_below {A : Set (Space G S.level)} (hAc : IsClosed A) (n : ℕ)
    (hAn : A ⊆ {x | S.level x < n}) : A.Countable := by
  by_contra hA
  obtain ⟨m, hm⟩ := exists_uncountable_level G S hA
  have hu := uncountable_later_level G S hAc (le_max_left m n) hm
  apply hu
  have he : {x ∈ A | S.level x = max m n} = ∅ := by
    apply eq_empty_iff_forall_notMem.2
    rintro x ⟨hx, he⟩
    have hh := hAn hx
    change S.level x < n at hh
    rw [he] at hh
    exact (not_lt_of_ge (le_max_right m n)) hh
  rw [he]
  exact countable_empty

/-- Good's ordinal space is not countably metacompact. -/
theorem not_countablyMetacompactSpace : ¬CountablyMetacompactSpace (Space G S.level) := by
  intro h
  let := h
  let F (n : ℕ) : Set (Space G S.level) := {x | n ≤ S.level x}
  have hFc (n : ℕ) : IsClosed (F n) := by
    convert (isOpen_level_lt G S.level n).isClosed_compl using 1
    ext x
    change n ≤ S.level x ↔ ¬S.level x < n
    exact not_lt.symm
  have hFm : Antitone F := fun _ _ h _ hx ↦ h.trans hx
  have hFe : ⋂ n, F n = ∅ := by
    apply eq_empty_iff_forall_notMem.2
    intro x hx
    exact Nat.not_succ_le_self _ (mem_iInter.1 hx (S.level x + 1))
  obtain ⟨U, hUo, hFU, hUe⟩ :=
    exists_open_supersets_of_countablyMetacompactSpace F hFc hFm hFe
  have hc (n : ℕ) : (U n)ᶜ.Countable := by
    apply countable_closed_below G S (hUo n).isClosed_compl n
    intro x hx
    change S.level x < n
    exact lt_of_not_ge (fun hn ↦ hx (hFU n hn))
  have hu : (univ : Set (Space G S.level)).Countable := by
    have hcU := countable_iUnion hc
    rwa [← compl_iInter, hUe, compl_empty] at hcU
  exact uncountable_of_isStationary IsStationary.univ hu

end TopologyByExample.GoodDowker
