/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Bases
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Metrizable.Urysohn
public import Mathlib.Topology.Separation.Regular
public import TopologyByExample.Axioms.ConsolidatedPart02
public import TopologyByExample.Theorems.ClubGuessingStarLevels
public import TopologyByExample.Theorems.CoherentOpenUnion
public import TopologyByExample.Theorems.CountablyMetacompactDecreasing
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.SeparatedRealSubsets

/-!
# Good's ordinal Dowker space

Consolidated module combining the ordinal foundation of Good's Dowker construction
(`GoodDowkerBasis`, `GoodDowkerTopology`, `GoodDowkerClosure`, `GoodDowkerInitial`,
`GoodDowkerNormal`, `GoodDowkerNonhereditary`, `GoodDowkerOrdinal`).

This file was written by Codex (OpenAI's AI model) and Gemini (Google's AI model) working under
the direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

/-! ## The rigid ordinal neighbourhoods in Good's construction -/

noncomputable section
open Set Order Filter Topology

namespace TopologyByExample.GoodDowker

open OrdinalCombinatorics

variable (G : ClubGuessingStarSequence) (level : OmegaOne → ℕ)

/-- The first neighbourhood contained above a specified ordinal, if one exists. -/
def trimIndex (B : ℕ → Set OmegaOne) (b : OmegaOne) : ℕ := by
  classical
  exact if h : ∃ k, B k ⊆ Ioi b then Nat.find h else 0

/-- Trimming succeeds whenever the neighbourhood family refines the order topology. -/
theorem trimIndex_spec {B : ℕ → Set OmegaOne} {b : OmegaOne}
    (h : ∃ k, B k ⊆ Ioi b) : B (trimIndex B b) ⊆ Ioi b := by
  classical
  simpa only [trimIndex, dite_eq_left h] using Nat.find_spec h

/-- The recursion step: successive compact pieces occupy separate ordinal intervals. -/
def baseStep (a : OmegaOne) (old : ∀ b, b < a → ℕ → Set OmegaOne) (k : ℕ) :
    Set OmegaOne := by
  classical
  exact if ha : IsSuccLimit a then
    insert a (⋃ j ≥ k, ⋃ (_ : level ((G.ladder ⟨a, ha⟩).point (j + 1)) + 1 = level a),
      old _ ((G.ladder ⟨a, ha⟩).below (j + 1))
        (trimIndex (old _ ((G.ladder ⟨a, ha⟩).below (j + 1)))
          ((G.ladder ⟨a, ha⟩).point j)))
  else {a}

/-- The actual recursively constructed basic neighbourhoods. -/
def basic : OmegaOne → ℕ → Set OmegaOne :=
  wellFounded_lt.fix (baseStep G level)

/-- Unfolding one step of the ordinal recursion. -/
theorem basic_eq (a : OmegaOne) :
    basic G level a = baseStep G level a (fun b _ ↦ basic G level b) := by
  exact wellFounded_lt.fix_eq _ a

/-- The compact piece attached at one position of a limit ladder. -/
def piece (a : LimitStage) (j : ℕ) : Set OmegaOne :=
  basic G level ((G.ladder a).point (j + 1))
    (trimIndex (basic G level ((G.ladder a).point (j + 1))) ((G.ladder a).point j))

/-- The basic neighbourhood at a limit stage is a tail of the retained pieces. -/
theorem basic_limit (a : LimitStage) (k : ℕ) :
    basic G level a k = insert a.val (⋃ j ≥ k,
      ⋃ (_ : level ((G.ladder a).point (j + 1)) + 1 = level a), piece G level a j) := by
  classical
  rw [basic_eq]
  simp only [baseStep, dite_eq_left a.property, piece]

/-- Membership in a limit-stage basic set. -/
theorem mem_basic_limit_iff (a : LimitStage) (k : ℕ) (x : OmegaOne) :
    x ∈ basic G level a k ↔ x = a.val ∨ ∃ j, k ≤ j ∧
      level ((G.ladder a).point (j + 1)) + 1 = level a ∧ x ∈ piece G level a j := by
  rw [basic_limit]
  simp only [mem_insert_iff, mem_iUnion, exists_prop]

/-- Nonlimit ordinals are isolated by the construction. -/
theorem basic_nonlimit {a : OmegaOne} (ha : ¬IsSuccLimit a) (k : ℕ) :
    basic G level a k = {a} := by
  rw [basic_eq]
  simp only [baseStep, dite_eq_right ha]

/-- Every basic neighbourhood contains its centre. -/
theorem mem_basic (a : OmegaOne) (k : ℕ) : a ∈ basic G level a k := by
  by_cases ha : IsSuccLimit a
  · rw [basic_limit G level ⟨a, ha⟩]
    exact mem_insert _ _
  · rw [basic_nonlimit G level ha]
    exact mem_singleton a

/-- Increasing the tail index shrinks a basic neighbourhood. -/
theorem basic_antitone (a : OmegaOne) : Antitone (basic G level a) := by
  intro k m hkm
  by_cases ha : IsSuccLimit a
  · rw [basic_limit G level ⟨a, ha⟩, basic_limit G level ⟨a, ha⟩]
    refine insert_subset_insert ?_
    intro x hx
    simp only [mem_iUnion] at hx
    obtain ⟨j, hj, hlev, hx⟩ := hx
    exact mem_iUnion.2 ⟨j, mem_iUnion.2 ⟨hkm.trans hj,
      mem_iUnion.2 ⟨hlev, hx⟩⟩⟩
  · simp only [basic_nonlimit G level ha, subset_refl]

/-- Basic sets stay below their centre, never increase level, and shrink above
any earlier ordinal. -/
theorem basic_support_and_shrink (a : OmegaOne) :
    (∀ k x, x ∈ basic G level a k → x ≤ a ∧ level x ≤ level a) ∧
      ∀ b < a, ∃ k, basic G level a k ⊆ Ioi b := by
  induction a using (wellFounded_lt (α := OmegaOne)).induction with
  | h a ih =>
    by_cases ha : IsSuccLimit a
    · let aa : LimitStage := ⟨a, ha⟩
      have hp (j : ℕ) : piece G level aa j ⊆ Ioi ((G.ladder aa).point j) := by
        exact trimIndex_spec ((ih _ ((G.ladder aa).below (j + 1))).2 _
          ((G.ladder aa).strictMono (Nat.lt_succ_self j)))
      constructor
      · intro k x hx
        rw [basic_limit G level aa] at hx
        rcases hx with rfl | hx
        · exact ⟨le_rfl, le_rfl⟩
        · simp only [mem_iUnion] at hx
          obtain ⟨j, _, hlev, hx⟩ := hx
          have hx' := (ih _ ((G.ladder aa).below (j + 1))).1 _ x hx
          exact ⟨hx'.1.trans ((G.ladder aa).below (j + 1)).le,
            hx'.2.trans (hlev ▸ Nat.le_succ _)⟩
      · intro b hb
        obtain ⟨k, hk⟩ := (G.ladder aa).cofinal b hb
        refine ⟨k, ?_⟩
        intro x hx
        rw [basic_limit G level aa] at hx
        rcases hx with rfl | hx
        · exact hb
        · simp only [mem_iUnion] at hx
          obtain ⟨j, hj, _, hx⟩ := hx
          exact hk.trans_le ((G.ladder aa).strictMono.monotone hj) |>.trans (hp j hx)
    · constructor
      · intro k x hx
        rw [basic_nonlimit G level ha] at hx
        rcases hx with rfl
        exact ⟨le_rfl, le_rfl⟩
      · intro b hb
        exact ⟨0, by simpa only [basic_nonlimit G level ha, singleton_subset_iff, mem_Ioi]⟩

/-- A basic set lies at or below its centre. -/
theorem basic_le {a x : OmegaOne} {k : ℕ} (hx : x ∈ basic G level a k) : x ≤ a :=
  ((basic_support_and_shrink G level a).1 k x hx).1

/-- The finite level does not increase inside a basic set. -/
theorem basic_level_le {a x : OmegaOne} {k : ℕ} (hx : x ∈ basic G level a k) :
    level x ≤ level a := ((basic_support_and_shrink G level a).1 k x hx).2

/-- Away from its centre, a basic neighbourhood strictly lowers the finite level. -/
theorem eq_or_level_lt_of_mem_basic {a x : OmegaOne} {k : ℕ}
    (hx : x ∈ basic G level a k) : x = a ∨ level x < level a := by
  by_cases ha : IsSuccLimit a
  · rcases (mem_basic_limit_iff G level ⟨a, ha⟩ k x).1 hx with h | ⟨j, _, hlev, hx⟩
    · exact Or.inl h
    · right
      have hh := basic_level_le G level hx
      exact hlev ▸ Nat.lt_succ_of_le hh
  · rw [basic_nonlimit G level ha] at hx
    exact Or.inl hx

/-- Basic neighbourhoods refine left-hand order intervals. -/
theorem basic_shrink {a b : OmegaOne} (hb : b < a) :
    ∃ k, basic G level a k ⊆ Ioi b := (basic_support_and_shrink G level a).2 b hb

/-- Every point of a basic set has a basic neighbourhood contained in it. -/
theorem basic_refine (a : OmegaOne) :
    ∀ k x, x ∈ basic G level a k → ∃ m, basic G level x m ⊆ basic G level a k := by
  induction a using (wellFounded_lt (α := OmegaOne)).induction with
  | h a ih =>
    intro k x hx
    by_cases ha : IsSuccLimit a
    · rw [basic_limit G level ⟨a, ha⟩] at hx
      rcases hx with rfl | hx
      · exact ⟨k, Subset.rfl⟩
      · simp only [mem_iUnion] at hx
        obtain ⟨j, hj, hlev, hx⟩ := hx
        obtain ⟨m, hm⟩ := ih _ ((G.ladder ⟨a, ha⟩).below (j + 1)) _ x hx
        refine ⟨m, ?_⟩
        intro y hy
        rw [basic_limit G level ⟨a, ha⟩]
        exact Or.inr (mem_iUnion.2 ⟨j, mem_iUnion.2 ⟨hj,
          mem_iUnion.2 ⟨hlev, hm hy⟩⟩⟩)
    · rw [basic_nonlimit G level ha] at hx
      rcases hx with rfl
      exact ⟨k, Subset.rfl⟩

end TopologyByExample.GoodDowker
end

/-! ## The topology generated by Good's rigid ordinal neighbourhoods -/

noncomputable section
open Set Order Filter Topology

namespace TopologyByExample.GoodDowker

open OrdinalCombinatorics

variable (G : ClubGuessingStarSequence) (level : OmegaOne → ℕ)

/-- The carrier of Good's ordinal construction, with a separate topology. -/
def Space (_G : ClubGuessingStarSequence) (_level : OmegaOne → ℕ) := OmegaOne

instance : LinearOrder (Space G level) := inferInstanceAs (LinearOrder OmegaOne)

instance : WellFoundedLT (Space G level) := inferInstanceAs (WellFoundedLT OmegaOne)

instance : Nonempty (Space G level) := inferInstanceAs (Nonempty OmegaOne)

instance : Nontrivial (Space G level) := by
  obtain ⟨a⟩ := (inferInstance : Nonempty OmegaOne)
  obtain ⟨b, hab⟩ := exists_gt a
  exact ⟨⟨a, b, ne_of_lt hab⟩⟩

/-- The point of the constructed space corresponding to an ordinal. -/
def ofOrdinal (a : OmegaOne) : Space G level := a

/-- The recursively defined sets, viewed in the constructed space. -/
def basicSet (a : Space G level) (k : ℕ) : Set (Space G level) := basic G level a k

/-- One of the rigid pieces, in the constructed carrier. -/
def pieceSet (a : LimitStage) (j : ℕ) : Set (Space G level) := piece G level a j

/-- Membership in a limit-stage neighbourhood, in the constructed carrier. -/
theorem mem_basicSet_limit_iff (a : LimitStage) (k : ℕ) (x : Space G level) :
    x ∈ basicSet G level a.val k ↔ x = a.val ∨ ∃ j, k ≤ j ∧
      level ((G.ladder a).point (j + 1)) + 1 = level a ∧ x ∈ pieceSet G level a j :=
  mem_basic_limit_iff G level a k x

instance : TopologicalSpace (Space G level) where
  IsOpen U := ∀ a ∈ U, ∃ k, basicSet G level a k ⊆ U
  isOpen_univ := fun _ _ ↦ ⟨0, subset_univ _⟩
  isOpen_inter U V hU hV := by
    intro a ha
    obtain ⟨k, hk⟩ := hU a ha.1
    obtain ⟨m, hm⟩ := hV a ha.2
    exact ⟨max k m, subset_inter
      ((basic_antitone G level a (le_max_left _ _)).trans hk)
      ((basic_antitone G level a (le_max_right _ _)).trans hm)⟩
  isOpen_sUnion S hS := by
    intro a ha
    obtain ⟨U, hUS, haU⟩ := ha
    obtain ⟨k, hk⟩ := hS U hUS a haU
    exact ⟨k, hk.trans (subset_sUnion_of_mem hUS)⟩

/-- The defining open-set criterion. -/
theorem isOpen_iff (U : Set (Space G level)) :
    IsOpen U ↔ ∀ a ∈ U, ∃ k, basicSet G level a k ⊆ U := Iff.rfl

/-- Every recursive basic neighbourhood is open. -/
theorem isOpen_basicSet (a : Space G level) (k : ℕ) : IsOpen (basicSet G level a k) :=
  basic_refine G level a k

/-- Every recursive basic set is a neighbourhood of its centre. -/
theorem basicSet_mem_nhds (a : Space G level) (k : ℕ) : basicSet G level a k ∈ 𝓝 a :=
  (isOpen_basicSet G level a k).mem_nhds (mem_basic G level a k)

/-- The specified tail sets are exactly a countable neighbourhood basis. -/
theorem hasBasis_basicSet (a : Space G level) :
    (𝓝 a).HasBasis (fun _ : ℕ ↦ True) (basicSet G level a) := by
  rw [hasBasis_iff]
  intro U
  constructor
  · intro hU
    obtain ⟨V, hVU, hV, haV⟩ := mem_nhds_iff.1 hU
    obtain ⟨k, hk⟩ := hV a haV
    exact ⟨k, trivial, hk.trans hVU⟩
  · rintro ⟨k, _, hk⟩
    exact mem_of_superset (basicSet_mem_nhds G level a k) hk

instance : FirstCountableTopology (Space G level) where
  nhds_generated_countable a := (hasBasis_basicSet G level a).isCountablyGenerated

/-- A left ordinal initial segment is open in the finer topology. -/
theorem isOpen_initial (b : OmegaOne) : IsOpen {a : Space G level | (a : OmegaOne) ≤ b} := by
  intro a ha
  exact ⟨0, fun x hx ↦ (basic_le G level hx).trans ha⟩

/-- The complementary ordinal tail is also open. -/
theorem isOpen_tail (b : OmegaOne) : IsOpen {a : Space G level | b < (a : OmegaOne)} := by
  intro a ha
  exact basic_shrink G level ha

/-- Ordinal cuts separate distinct points of the constructed space. -/
instance : T2Space (Space G level) := by
  constructor
  intro a b hab
  rcases lt_or_gt_of_ne (show (a : OmegaOne) ≠ b from hab) with h | h
  · exact ⟨_, _, isOpen_initial G level a, isOpen_tail G level a,
      (show (a : OmegaOne) ≤ a from le_rfl), h,
      disjoint_left.2 (fun x hx hy ↦ (not_lt_of_ge (show x ≤ a from hx))
        (show a < x from hy))⟩
  · exact ⟨_, _, isOpen_tail G level b, isOpen_initial G level b, h,
      (show (b : OmegaOne) ≤ b from le_rfl),
      disjoint_left.2 (fun x hx hy ↦ (not_lt_of_ge (show x ≤ b from hy))
        (show b < x from hx))⟩

/-- Every proper ordinal initial segment is countable and clopen. -/
theorem isClopen_initial (b : OmegaOne) :
    IsClopen {a : Space G level | (a : OmegaOne) ≤ b} := by
  refine ⟨?_, isOpen_initial G level b⟩
  rw [← isOpen_compl_iff]
  convert isOpen_tail G level b using 1
  ext a
  change ¬(a : OmegaOne) ≤ b ↔ b < a
  exact not_le

/-- Finite lower levels are open. -/
theorem isOpen_level_lt (n : ℕ) : IsOpen {a : Space G level | level a < n} := by
  intro a ha
  exact ⟨0, fun x hx ↦ (basic_level_le G level hx).trans_lt ha⟩

/-- Each basic neighbourhood is compact, by induction on its ordinal centre. -/
theorem isCompact_basicSet (a : OmegaOne) : ∀ k, IsCompact (basicSet G level a k) := by
  classical
  induction a using (wellFounded_lt (α := OmegaOne)).induction with
  | h a ih =>
    intro k
    by_cases ha : IsSuccLimit a
    · let aa : LimitStage := ⟨a, ha⟩
      apply isCompact_of_finite_subcover
      intro ι U hUo hU
      obtain ⟨i, hi⟩ := mem_iUnion.1 (hU (mem_basic G level a k))
      obtain ⟨m, hm⟩ := hUo i a hi
      let K : Set (Space G level) := ⋃ j ∈ Finset.range m,
        if k ≤ j ∧ level ((G.ladder aa).point (j + 1)) + 1 = level a
        then pieceSet G level aa j else ∅
      have hK : IsCompact K := by
        apply (Finset.range m).isCompact_biUnion
        intro j _
        split_ifs
        · exact ih _ ((G.ladder aa).below (j + 1)) _
        · exact isCompact_empty
      have hKB : K ⊆ basicSet G level a k := by
        intro x hx
        simp only [K, mem_iUnion] at hx
        obtain ⟨j, _, hx⟩ := hx
        split_ifs at hx with hj
        · exact (mem_basicSet_limit_iff G level aa k x).2 (Or.inr ⟨j, hj.1, hj.2, hx⟩)
        · exact hx.elim
      obtain ⟨t, ht⟩ := hK.elim_finite_subcover U hUo (hKB.trans hU)
      refine ⟨insert i t, ?_⟩
      intro x hx
      rw [mem_basicSet_limit_iff G level aa] at hx
      by_cases hxm : x ∈ basicSet G level a m
      · exact mem_biUnion (Finset.mem_insert_self i t) (hm hxm)
      · have hxK : x ∈ K := by
          rcases hx with rfl | hx
          · exact (hxm (mem_basic G level x m)).elim
          · obtain ⟨j, hj, hlev, hx⟩ := hx
            have hjm : j < m := by
              by_contra h
              apply hxm
              exact (mem_basicSet_limit_iff G level aa m x).2
                (Or.inr ⟨j, le_of_not_gt h, hlev, hx⟩)
            have hact : k ≤ j ∧ level ((G.ladder aa).point (j + 1)) + 1 = level a :=
              ⟨hj, hlev⟩
            exact mem_iUnion.2 ⟨j, mem_iUnion.2 ⟨Finset.mem_range.2 hjm,
              by simpa only [ite_eq_left hact] using hx⟩⟩
        obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.1 (ht hxK)
        exact mem_biUnion (Finset.mem_insert_of_mem hj) hxj
    · have he : basicSet G level a k = {a} := basic_nonlimit G level ha k
      rw [he]
      exact isCompact_singleton

/-- Each of the recursive basic neighbourhoods is clopen. -/
theorem isClopen_basicSet (a : Space G level) (k : ℕ) : IsClopen (basicSet G level a k) :=
  ⟨(isCompact_basicSet G level a k).isClosed, isOpen_basicSet G level a k⟩

instance : WeaklyLocallyCompactSpace (Space G level) where
  exists_compact_mem_nhds a :=
    ⟨basicSet G level a 0, isCompact_basicSet G level a 0, basicSet_mem_nhds G level a 0⟩

instance : LocallyCompactSpace (Space G level) := inferInstance

instance : ZeroDimensionalSpace (Space G level) := by
  rw [zeroDimensionalSpace_iff_nhds_hasBasis_isClopen]
  intro a
  apply (hasBasis_basicSet G level a).to_hasBasis
  · intro k _
    exact ⟨basicSet G level a k, ⟨isClopen_basicSet G level a k, mem_basic G level a k⟩,
      Subset.rfl⟩
  · intro U hU
    obtain ⟨k, _, hk⟩ := (hasBasis_basicSet G level a).mem_iff.1 (hU.1.isOpen.mem_nhds hU.2)
    exact ⟨k, trivial, hk⟩

instance : ScatteredSpace (Space G level) :=
  scatteredSpace_of_isOpen_Iic (isOpen_initial G level)

end TopologyByExample.GoodDowker
end

/-! ## Uncountable closed sets in Good's ordinal space -/

noncomputable section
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
end

/-! ## Countable metrizable initial stages -/

noncomputable section
open Set Filter Topology TopologicalSpace

namespace TopologyByExample.GoodDowker

open OrdinalCombinatorics

variable (G : ClubGuessingStarSequence) (level : OmegaOne → ℕ)

/-- The closed ordinal initial segment, with its induced constructed topology. -/
abbrev Initial (b : OmegaOne) := {a : Space G level // a ≤ ofOrdinal G level b}

instance countable_initial (b : OmegaOne) : Countable (Initial G level b) := by
  obtain ⟨c, hbc⟩ := exists_gt b
  let f : Initial G level b → Iio c := fun a ↦ ⟨a.val,
    (show (a.val : OmegaOne) ≤ b from a.property).trans_lt hbc⟩
  have hf : Function.Injective f := fun x y h ↦
    Subtype.ext (congrArg (fun z : Iio c ↦ z.val) h)
  exact hf.countable

/-- An initial segment embeds as a clopen subspace with the stated topology. -/
theorem isOpenEmbedding_initial (b : OmegaOne) :
    IsOpenEmbedding (Subtype.val : Initial G level b → Space G level) :=
  (isOpen_initial G level b).isOpenEmbedding_subtypeVal

instance (b : OmegaOne) : SecondCountableTopology (Initial G level b) := by
  let : Countable (Initial G level b) := countable_initial G level b
  let : FirstCountableTopology (Initial G level b) :=
    (isOpenEmbedding_initial G level b).isInducing.firstCountableTopology
  infer_instance

instance (b : OmegaOne) : MetrizableSpace (Initial G level b) := inferInstance

/-- Every point has a countable open neighbourhood. -/
theorem exists_countable_open_neighbourhood (a : Space G level) :
    ∃ U : Set (Space G level), U.Countable ∧ IsOpen U ∧ a ∈ U := by
  let U : Set (Space G level) := {x | x ≤ a}
  let : Countable U := countable_initial G level a
  exact ⟨U, to_countable _, isOpen_initial G level a, (show a ≤ a from le_rfl)⟩

end TopologyByExample.GoodDowker
end

/-! ## Normality of Good's ordinal Dowker space -/

noncomputable section
open Set Order Filter Topology

namespace TopologyByExample.GoodDowker

open OrdinalCombinatorics

variable (G : ClubGuessingStarSequence) (S : StationaryLevels)

/-- A countable closed set can be separated from every disjoint closed set. -/
theorem separatedNhds_of_countable {A B : Set (Space G S.level)}
    (hAc : IsClosed A) (hBc : IsClosed B) (hAB : Disjoint A B) (hA : A.Countable) :
    SeparatedNhds A B := by
  obtain ⟨b, hb⟩ := exists_bound_of_countable hA
  let H : Set (Space G S.level) := {a | (a : OmegaOne) ≤ b}
  have hH : IsClopen H := isClopen_initial G S.level b
  obtain ⟨c, hbc⟩ := exists_gt b
  let f : H → Iio c := fun a ↦ ⟨a.val,
    (show (a.val : OmegaOne) ≤ b from a.property).trans_lt hbc⟩
  have hf : Function.Injective f := fun x y h ↦ Subtype.ext (congrArg (fun z : Iio c ↦ z.val) h)
  let : Countable H := hf.countable
  have hAH : A ⊆ H := fun x hx ↦ (show (x : OmegaOne) < b from hb hx).le
  obtain ⟨U, V, hUo, hVo, hAU, hBV, hUV⟩ :=
    normal_separation (hAc.preimage (continuous_subtypeVal (p := (· ∈ H))))
      (hBc.preimage continuous_subtypeVal) (hAB.preimage Subtype.val)
  refine ⟨Subtype.val '' U, (Subtype.val '' V) ∪ Hᶜ,
    hH.isOpen.isOpenMap_subtypeVal U hUo,
    (hH.isOpen.isOpenMap_subtypeVal V hVo).union hH.isClosed.isOpen_compl, ?_, ?_, ?_⟩
  · intro x hx
    exact ⟨⟨x, hAH hx⟩, hAU hx, rfl⟩
  · intro x hx
    by_cases hxH : x ∈ H
    · exact Or.inl ⟨⟨x, hxH⟩, hBV hx, rfl⟩
    · exact Or.inr hxH
  · apply disjoint_union_right.2
    refine ⟨hUV.image Subtype.val_injective.injOn (subset_univ _) (subset_univ _), ?_⟩
    apply disjoint_left.2
    rintro x ⟨y, _, rfl⟩ hx
    exact hx y.property

/-- The ordinal construction is normal. -/
instance : NormalSpace (Space G S.level) where
  normal A B hAc hBc hAB := by
    by_cases hA : A.Countable
    · exact separatedNhds_of_countable G S hAc hBc hAB hA
    · have hB : B.Countable := by
        by_contra hB
        obtain ⟨x, hxA, hxB⟩ := closed_inter_nonempty G S hAc hBc hA hB
        exact disjoint_left.1 hAB hxA hxB
      exact (separatedNhds_of_countable G S hBc hAc hAB.symm hB).symm

/-- Good's ordinal Dowker space using the fixed ZFC stationary partition. -/
abbrev OrdinalSpace (G : ClubGuessingStarSequence) := Space G stationaryLevels.level

end TopologyByExample.GoodDowker
end

/-! ## The two stationary subsets obstruct complete normality -/

noncomputable section
open Set Order Filter Topology

namespace TopologyByExample.GoodDowker

open OrdinalCombinatorics

variable (G : ClubGuessingStarSequence) (S : StationaryLevels)

/-- Disjoint subsets of a single level are separated sets in the whole space. -/
theorem disjoint_closure_of_level {H K : Set (Space G S.level)} (n : ℕ)
    (hH : ∀ x ∈ H, S.level x = n) (hK : ∀ x ∈ K, S.level x = n)
    (hd : Disjoint H K) : Disjoint (closure H) K := by
  apply disjoint_left.2
  intro x hx hKx
  obtain ⟨y, hyB, hyH⟩ := mem_closure_iff.1 hx (basicSet G S.level x 0)
    (isOpen_basicSet G S.level x 0) (mem_basic G S.level x 0)
  rcases eq_or_level_lt_of_mem_basic G S.level hyB with h | h
  · subst y
    exact disjoint_left.1 hd hyH hKx
  · rw [hH y hyH, hK x hKx] at h
    exact h.false

/-- An open neighbourhood of a stationary part of level one meets level zero uncountably. -/
theorem uncountable_open_trace {H : Set OmegaOne} (hH : IsStationary H)
    (hHlev : ∀ a ∈ H, S.level a = 1) {U : Set (Space G S.level)} (hU : IsOpen U)
    (hHU : ∀ a ∈ H, ofOrdinal G S.level a ∈ U) :
    ¬{x ∈ U | S.level x = 0}.Countable := by
  intro hc
  obtain ⟨b, hb⟩ := exists_bound_of_countable hc
  obtain ⟨C, hC, hCS⟩ := G.guesses {a | S.level a = 0}
    (uncountable_of_isStationary (S.stationary 0))
  obtain ⟨a, haH, haC, hba⟩ := hH (hC.inter omegaOne_cof_ne_aleph0 (isClub_Ioi b))
  obtain ⟨halim, hh⟩ := hCS a haC
  have hcl : ofOrdinal G S.level a ∈ closure {x : Space G S.level | S.level x = 0} :=
    mem_closure_of_hits G S ⟨a, halim⟩ 0 (hHlev a haH) (fun _ hx ↦ hx) hh
  obtain ⟨x, hx, hx0⟩ := mem_closure_iff.1 hcl
    (U ∩ {x : Space G S.level | b < x}) (hU.inter (isOpen_tail G S.level b))
      ⟨hHU a haH, hba⟩
  exact (not_lt_of_ge (show b ≤ (x : OmegaOne) from hx.2.le))
    (show (x : OmegaOne) < b from hb ⟨hx.1, hx0⟩)

/-- Open neighbourhoods of two stationary subsets of level one must intersect. -/
theorem open_neighbourhoods_intersect {H K : Set OmegaOne}
    (hH : IsStationary H) (hK : IsStationary K)
    (hHlev : ∀ a ∈ H, S.level a = 1) (hKlev : ∀ a ∈ K, S.level a = 1)
    {U V : Set (Space G S.level)} (hU : IsOpen U) (hV : IsOpen V)
    (hHU : ∀ a ∈ H, ofOrdinal G S.level a ∈ U)
    (hKV : ∀ a ∈ K, ofOrdinal G S.level a ∈ V) : (U ∩ V).Nonempty := by
  have hA := uncountable_open_trace G S hH hHlev hU hHU
  obtain ⟨C, hC, hCA⟩ := G.guesses {x ∈ U | S.level x = 0} hA
  obtain ⟨a, haK, haC⟩ := hK hC
  obtain ⟨halim, hh⟩ := hCA a haC
  have hcl := mem_closure_of_hits G S (A := {x ∈ U | S.level x = 0})
    ⟨a, halim⟩ 0 (hKlev a haK) (fun _ hx ↦ hx.2) hh
  obtain ⟨x, hxV, hxU, _⟩ := mem_closure_iff.1 hcl V hV (hKV a haK)
  exact ⟨x, hxU, hxV⟩

/-- Good's ordinal Dowker space is not completely normal. -/
theorem not_completelyNormalSpace : ¬CompletelyNormalSpace (Space G S.level) := by
  intro h
  let := h
  obtain ⟨T, hT, hdis⟩ := exists_stationary_sequence (S.stationary 1)
  let H : Set (Space G S.level) := T 0
  let K : Set (Space G S.level) := T 1
  have hHlev : ∀ x ∈ H, S.level x = 1 := (hT 0).2
  have hKlev : ∀ x ∈ K, S.level x = 1 := (hT 1).2
  have hd : Disjoint H K := hdis (by decide : (0 : ℕ) ≠ 1)
  have hsep : SeparatedNhds H K := separatedNhds_iff_disjoint.2
    (completely_normal (disjoint_closure_of_level G S 1 hHlev hKlev hd)
      (disjoint_closure_of_level G S 1 hKlev hHlev hd.symm).symm)
  obtain ⟨U, V, hU, hV, hHU, hKV, hUV⟩ := hsep
  obtain ⟨x, hxU, hxV⟩ := open_neighbourhoods_intersect G S (hT 0).1 (hT 1).1
    (hT 0).2 (hT 1).2 hU hV hHU hKV
  exact disjoint_left.1 hUV hxU hxV

end TopologyByExample.GoodDowker
end

/-! ## The ordinal foundation of Good's Dowker manifold -/

noncomputable section
open Set Filter Topology TopologicalSpace

namespace TopologyByExample.GoodDowker

open OrdinalCombinatorics

/-- Good's ordinal Dowker space, with the guessing hypothesis explicit. -/
abbrev OrdinalDowker (h : ClubGuessingStar) := OrdinalSpace (Classical.choice h)

/-- Compact clopen local bases in the explicit ordinal construction. -/
theorem ordinal_compact_bases (h : ClubGuessingStar) :
    ∀ a : OrdinalDowker h,
      (𝓝 a).HasBasis (fun _ : ℕ ↦ True)
        (basicSet (Classical.choice h) stationaryLevels.level a) ∧
      ∀ k, IsCompact (basicSet (Classical.choice h) stationaryLevels.level a k) ∧
        IsClopen (basicSet (Classical.choice h) stationaryLevels.level a k) := by
  intro a
  exact ⟨hasBasis_basicSet _ _ a, fun k ↦
    ⟨isCompact_basicSet _ _ a k, isClopen_basicSet _ _ a k⟩⟩

/-- The proper ordinal initial stages are countable metrizable clopen subspaces. -/
theorem ordinal_initial_segments (h : ClubGuessingStar) (b : OmegaOne) :
    Countable (Initial (Classical.choice h) stationaryLevels.level b) ∧
    MetrizableSpace (Initial (Classical.choice h) stationaryLevels.level b) ∧
    IsClopen {a : OrdinalDowker h | a ≤ ofOrdinal (Classical.choice h) stationaryLevels.level b} ∧
    IsOpenEmbedding (Subtype.val : Initial (Classical.choice h) stationaryLevels.level b →
      OrdinalDowker h) :=
  ⟨inferInstance, inferInstance, isClopen_initial _ _ b, isOpenEmbedding_initial _ _ b⟩

/-- The proved ordinal-space properties used by the surface construction. -/
theorem ordinal_properties (h : ClubGuessingStar) :
    T2Space (OrdinalDowker h) ∧ FirstCountableTopology (OrdinalDowker h) ∧
    LocallyCompactSpace (OrdinalDowker h) ∧ ZeroDimensionalSpace (OrdinalDowker h) ∧
    ScatteredSpace (OrdinalDowker h) ∧ NormalSpace (OrdinalDowker h) ∧
    ¬CountablyMetacompactSpace (OrdinalDowker h) ∧
    ¬CompletelyNormalSpace (OrdinalDowker h) :=
  ⟨inferInstance, inferInstance, inferInstance, inferInstance, inferInstance, inferInstance,
    not_countablyMetacompactSpace _ _, not_completelyNormalSpace _ _⟩

end TopologyByExample.GoodDowker
end

