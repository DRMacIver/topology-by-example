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
public import TopologyByExample.Axioms.ClubGuessingStar
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Theorems.ClubGuessingStarLevels
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.SparseTwin004
public import TopologyByExample.Theorems.SparseTwin044
public import TopologyByExample.Theorems.SparseTwin048

/-!
# `TopologyByExample.Spaces.GoodManifoldPart01`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.GoodDowker
section _Consolidated_001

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
local notation "OmegaOne" => OrdinalCombinatorics.OmegaOne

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
local notation "OmegaOne" => OrdinalCombinatorics.OmegaOne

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
local notation "OmegaOne" => OrdinalCombinatorics.OmegaOne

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
local notation "OmegaOne" => OrdinalCombinatorics.OmegaOne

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
local notation "OmegaOne" => OrdinalCombinatorics.OmegaOne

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
local notation "OmegaOne" => OrdinalCombinatorics.OmegaOne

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
local notation "OmegaOne" => OrdinalCombinatorics.OmegaOne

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

end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.GoodManifoldPart01
section _Consolidated_002

/-!
# Good's manifold and Prüfer-attached spaces (part 1)

Consolidated module combining the initial manifold carrier, long-ray collar, and plane stage
(`GoodManifoldCarrier`, `GoodManifoldCollar`, `GoodManifoldInitial`).

This file was written by Codex (OpenAI's AI model) and Gemini (Google's AI model) working under
the direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

/-! ## The carrier and filtration for Good's surface -/

noncomputable section
open Set Order Topology

namespace TopologyByExample.GoodManifold

/-- The ordinal index used by the combinatorial construction. -/
abbrev Index := OrdinalCombinatorics.OmegaOne

/-- The order identification with the index used by the long ray. -/
def indexEquiv : Index ≃o TopologyByExample.OmegaOne :=
  (Ordinal.ToType.mk.symm.trans (Set.orderIsoOfEq _ _ (by
    show Iio (Ordinal.omega ((0 : ℕ) + 1)) = Iio (Ordinal.omega 1)
    norm_num))).trans TopologyByExample.OmegaOne.mk

/-- The least countable ordinal. -/
def zero : Index := indexEquiv.symm ⊥

/-- The specified zero precedes every index. -/
theorem zero_le (a : Index) : zero ≤ a := by
  simpa only [zero, OrderIso.symm_apply_apply] using
    indexEquiv.symm.monotone (bot_le : ⊥ ≤ indexEquiv a)

/-- The positive indices, which are exactly those receiving attached intervals. -/
abbrev PositiveIndex := {a : Index // zero < a}

/-- Successor in the common ordinal indexing. -/
def next (a : Index) : Index := indexEquiv.symm (Order.succ (indexEquiv a))

/-- Every index is strictly below its successor. -/
theorem lt_next (a : Index) : a < next a := by
  simpa only [next, OrderIso.symm_apply_apply] using
    indexEquiv.symm.strictMono (Order.lt_succ (indexEquiv a))

/-- Strict inequality at the successor is ordinary weak inequality. -/
theorem lt_next_iff (a b : Index) : a < next b ↔ a ≤ b := by
  rw [← indexEquiv.lt_iff_lt, next, OrderIso.apply_symm_apply, Order.lt_succ_iff,
    indexEquiv.le_iff_le]

/-- The long-ray cut at an ordinal. -/
def cut (a : Index) : LongRay := LongRay.ofOmegaOne (indexEquiv a)

/-- The ordinal cuts preserve strict order. -/
theorem strictMono_cut : StrictMono cut := LongRay.strictMono_ofOmegaOne.comp indexEquiv.strictMono

/-- The zeroth cut is the endpoint deleted from the open long ray. -/
theorem cut_zero : cut zero = ⊥ := by
  simp only [cut, zero, OrderIso.apply_symm_apply]
  rfl

/-- A positive ordinal cut lies in the open long ray. -/
def positiveCut (a : PositiveIndex) : OpenLongRay :=
  ⟨cut a.val, by
    change (⊥ : LongRay) < cut a.val
    simpa only [cut_zero] using strictMono_cut a.property⟩

/-- The open long strip. -/
abbrev Strip := OpenLongRay × Ioo (0 : ℝ) 1

/-- The interval attached at each positive index. -/
abbrev Fibre := Ico (0 : ℝ) 1

/-- The eventual carrier, before any surface topology is specified. -/
def Carrier := Strip ⊕ (PositiveIndex × Fibre)

/-- A point of the original strip in the eventual carrier. -/
def stripPoint (p : Strip) : Carrier := Sum.inl p

/-- A point of an attached interval in the eventual carrier. -/
def fibrePoint (a : PositiveIndex) (t : Fibre) : Carrier := Sum.inr (a, t)

/-- The origin of an attached interval. -/
def origin (a : PositiveIndex) : Carrier := fibrePoint a icoZero

/-- Everything strictly before an ordinal cut. -/
def prior (a : Index) : Set Carrier := {p | match (show Strip ⊕ (PositiveIndex × Fibre) from p) with
  | Sum.inl p => p.1.val < cut a
  | Sum.inr p => p.1.val < a}

/-- The old part of a successor attachment, including its new strip band. -/
def old (a : Index) : Set Carrier := {p | match (show Strip ⊕ (PositiveIndex × Fibre) from p) with
  | Sum.inl p => p.1.val < cut (next a)
  | Sum.inr p => p.1.val < a}

/-- A completed stage, up to and including the interval indexed by its cut. -/
def stage (a : Index) : Set Carrier := {p | match (show Strip ⊕ (PositiveIndex × Fibre) from p) with
  | Sum.inl p => p.1.val < cut (next a)
  | Sum.inr p => p.1.val ≤ a}

/-- The old part is contained in the completed stage. -/
theorem old_subset_stage (a : Index) : old a ⊆ stage a := by
  intro p hp
  cases p with
  | inl p => exact hp
  | inr p => exact le_of_lt (show p.1.val < a from hp)

/-- Earlier stages lie in later old parts. -/
theorem stage_subset_old {a b : Index} (h : a < b) : stage a ⊆ old b := by
  intro p hp
  cases p with
  | inl p =>
    exact lt_of_lt_of_le hp (strictMono_cut.monotone (by
      apply indexEquiv.le_iff_le.1
      simp only [next, OrderIso.apply_symm_apply]
      exact Order.succ_le_succ (indexEquiv.monotone h.le)))
  | inr p => exact lt_of_le_of_lt hp h

/-- The completed stages increase. -/
theorem monotone_stage : Monotone stage := by
  intro a b hab
  rcases hab.eq_or_lt with rfl | hab
  · exact subset_rfl
  · exact (stage_subset_old hab).trans (old_subset_stage b)

/-- Every strip point and every attached point belongs to a stage. -/
theorem cover_stage : ⋃ a, stage a = univ := by
  apply eq_univ_of_forall
  intro p
  cases p with
  | inl p =>
    let a := indexEquiv.symm (ofLex p.1.val).1
    refine mem_iUnion.2 ⟨a, ?_⟩
    change p.1.val < LongRay.ofOmegaOne (indexEquiv (next a))
    simpa only [next, a, OrderIso.apply_symm_apply, LongRay.ofOmegaOne] using
      LongRay.lt_toLex_succ p.1.val
  | inr p => exact mem_iUnion.2 ⟨p.1.val, (show p.1.val ≤ p.1.val from le_rfl)⟩

/-- The inserted interval is precisely what a positive attachment adds. -/
theorem stage_diff_old (a : PositiveIndex) :
    stage a.val \ old a.val = range (fibrePoint a) := by
  ext p
  cases p with
  | inl p =>
    change (p.1.val < cut (next a.val) ∧ ¬p.1.val < cut (next a.val)) ↔
      ∃ t, Sum.inr (a, t) = Sum.inl p
    simp
  | inr p =>
    change (p.1.val ≤ a.val ∧ ¬p.1.val < a.val) ↔ ∃ t, Sum.inr (a, t) = Sum.inr p
    simp only [Sum.inr.injEq]
    constructor
    · rintro ⟨hle, hnlt⟩
      have he : p.1 = a := Subtype.ext (le_antisymm hle (le_of_not_gt hnlt))
      exact ⟨p.2, Prod.ext he.symm rfl⟩
    · rintro ⟨t, he⟩
      have ha : a = p.1 := congrArg Prod.fst he
      rw [← ha]
      exact ⟨le_rfl, lt_irrefl _⟩

/-- There is no attached interval in the zero stage. -/
theorem not_fibre_mem_stage_zero (a : PositiveIndex) (t : Fibre) :
    fibrePoint a t ∉ stage zero := not_le_of_gt a.property

/-- Collapse each attached interval to height one at its ordinal cut. -/
def blowdown (p : Carrier) : LongRay × Ioc (0 : ℝ) 1 :=
  match p with
  | Sum.inl p => (p.1.val, ⟨p.2.val, p.2.property.1, p.2.property.2.le⟩)
  | Sum.inr p => (cut p.1.val, ⟨1, zero_lt_one, le_rfl⟩)

/-- The long coordinate of a strip point or attached interval. -/
def longitude (p : Carrier) : LongRay := (blowdown p).1

/-- The height is one along every attached interval. -/
def height (p : Carrier) : ℝ := (blowdown p).2.val

/-- The fixed completed stage is a strict longitude cut. -/
theorem stage_eq_longitude (a : Index) :
    stage a = {p : Carrier | longitude p < cut (next a)} := by
  ext p
  cases p with
  | inl p => rfl
  | inr p =>
    change p.1.val ≤ a ↔ cut p.1.val < cut (next a)
    rw [strictMono_cut.lt_iff_lt, lt_next_iff]

/-- A closed longitude cut fits inside a completed stage. -/
theorem longitude_le_subset_stage (a : Index) :
    {p : Carrier | longitude p ≤ cut a} ⊆ stage a := by
  rw [stage_eq_longitude]
  exact fun _ hp ↦ hp.trans_lt (strictMono_cut (lt_next a))

/-- Points below height one are exactly points of the original strip. -/
theorem height_lt_one_iff (p : Carrier) : height p < 1 ↔ p ∈ range stripPoint := by
  cases p with
  | inl p => exact ⟨fun _ ↦ ⟨p, rfl⟩, fun _ ↦ p.2.property.2⟩
  | inr p =>
    change (1 : ℝ) < 1 ↔ ∃ q, Sum.inl q = Sum.inr p
    simp

end TopologyByExample.GoodManifold
end

/-! ## Stretching a bounded long-ray collar -/

noncomputable section
open Set Order Topology

namespace TopologyByExample.GoodManifold

/-- Closed bounded long-ray intervals of positive length have the same order type. -/
theorem nonempty_orderIso_longRay_Icc {c b d : LongRay} (hcb : c < b) (hcd : c < d) :
    Nonempty (Icc c b ≃o Icc c d) := by
  have interval (v : LongRay) (hcv : c < v) : Nonempty (Icc c v ≃o Icc (0 : ℝ) 1) := by
    let a := Order.succ (ofLex v).1
    apply nonempty_orderIso_Icc_of_countable_dense hcv (LongRay.countable_denseSet a)
    intro x y _ hxy hyv
    apply LongRay.exists_mem_denseSet hxy
    exact hyv.trans (LongRay.lt_toLex_succ v).le
  obtain ⟨e⟩ := interval b hcb
  obtain ⟨f⟩ := interval d hcd
  exact ⟨e.trans f.symm⟩

/-- An isomorphism of closed intervals preserves their common left endpoint. -/
theorem intervalIso_left {c b d : LongRay} (hcb : c ≤ b) (hcd : c ≤ d)
    (e : Icc c b ≃o Icc c d) : (e ⟨c, le_rfl, hcb⟩).val = c := by
  apply le_antisymm
  · have h := e.monotone (show (⟨c, le_rfl, hcb⟩ : Icc c b) ≤ e.symm ⟨c, le_rfl, hcd⟩
      from (e.symm _).property.1)
    change (e ⟨c, le_rfl, hcb⟩).val ≤ (e (e.symm ⟨c, le_rfl, hcd⟩)).val at h
    simpa only [OrderIso.apply_symm_apply] using h
  · exact (e _).property.1

/-- An isomorphism of closed intervals preserves their right endpoints. -/
theorem intervalIso_right {c b d : LongRay} (hcb : c ≤ b) (hcd : c ≤ d)
    (e : Icc c b ≃o Icc c d) : (e ⟨b, hcb, le_rfl⟩).val = d := by
  apply le_antisymm
  · exact (e _).property.2
  · have h := e.monotone (show e.symm ⟨d, hcd, le_rfl⟩ ≤ (⟨b, hcb, le_rfl⟩ : Icc c b)
      from (e.symm _).property.2)
    change (e (e.symm ⟨d, hcd, le_rfl⟩)).val ≤ (e ⟨b, hcb, le_rfl⟩).val at h
    simpa only [OrderIso.apply_symm_apply] using h

/-- Extend a closed terminal-interval isomorphism by the identity below its left endpoint. -/
def collarMap {c b d : LongRay} (hc : ⊥ < c) (hcb : c < b) (hcd : c < d)
    (e : Icc c b ≃o Icc c d) (p : Ioo (⊥ : LongRay) b) : Ioo (⊥ : LongRay) d :=
  if h : p.val ≤ c then ⟨p.val, p.property.1, h.trans_lt hcd⟩ else
    ⟨e ⟨p.val, (lt_of_not_ge h).le, p.property.2.le⟩,
      hc.trans_le (e _).property.1, by
        have ht := e.strictMono (show (⟨p.val, (lt_of_not_ge h).le, p.property.2.le⟩ : Icc c b) <
          ⟨b, hcb.le, le_rfl⟩ from p.property.2)
        change (e ⟨p.val, (lt_of_not_ge h).le, p.property.2.le⟩).val <
          (e ⟨b, hcb.le, le_rfl⟩).val at ht
        simpa only [intervalIso_right hcb.le hcd.le e] using ht⟩

/-- The collar map fixes all points below the chosen collar. -/
theorem collarMap_of_le {c b d : LongRay} (hc : ⊥ < c) (hcb : c < b) (hcd : c < d)
    (e : Icc c b ≃o Icc c d) (p : Ioo (⊥ : LongRay) b) (hp : p.val ≤ c) :
    (collarMap hc hcb hcd e p).val = p.val := by simp [collarMap, hp]

/-- A point strictly inside the changed collar stays strictly above its left endpoint. -/
theorem collarMap_gt {c b d : LongRay} (hc : ⊥ < c) (hcb : c < b) (hcd : c < d)
    (e : Icc c b ≃o Icc c d) (p : Ioo (⊥ : LongRay) b) (hp : c < p.val) :
    c < (collarMap hc hcb hcd e p).val := by
  simp only [collarMap, not_le.mpr hp, dite_false]
  have h := e.strictMono (show (⟨c, le_rfl, hcb.le⟩ : Icc c b) <
    ⟨p.val, hp.le, p.property.2.le⟩ from hp)
  change (e ⟨c, le_rfl, hcb.le⟩).val < (e ⟨p.val, hp.le, p.property.2.le⟩).val at h
  simpa only [intervalIso_left hcb.le hcd.le e] using h

/-- The extended map is strictly increasing across the unchanged and changed pieces. -/
theorem strictMono_collarMap {c b d : LongRay} (hc : ⊥ < c) (hcb : c < b) (hcd : c < d)
    (e : Icc c b ≃o Icc c d) : StrictMono (collarMap hc hcb hcd e) := by
  intro p q hpq
  change (collarMap hc hcb hcd e p).val < (collarMap hc hcb hcd e q).val
  by_cases hp : p.val ≤ c
  · rw [collarMap_of_le hc hcb hcd e p hp]
    by_cases hq : q.val ≤ c
    · rw [collarMap_of_le hc hcb hcd e q hq]
      exact hpq
    · exact hp.trans_lt (collarMap_gt hc hcb hcd e q (lt_of_not_ge hq))
  · have hq : ¬q.val ≤ c := not_le.mpr ((lt_of_not_ge hp).trans hpq)
    simp only [collarMap, hp, hq, dite_false]
    exact e.strictMono hpq

/-- The collar map reaches the entire enlarged open initial interval. -/
theorem surjective_collarMap {c b d : LongRay} (hc : ⊥ < c) (hcb : c < b) (hcd : c < d)
    (e : Icc c b ≃o Icc c d) : Function.Surjective (collarMap hc hcb hcd e) := by
  intro q
  by_cases hq : q.val ≤ c
  · refine ⟨⟨q.val, q.property.1, hq.trans_lt hcb⟩, ?_⟩
    apply Subtype.ext
    exact collarMap_of_le hc hcb hcd e _ hq
  · let r : Icc c b := e.symm ⟨q.val, (lt_of_not_ge hq).le, q.property.2.le⟩
    have hcr : c < r.val := by
      have h := e.symm.strictMono (show (⟨c, le_rfl, hcd.le⟩ : Icc c d) <
        ⟨q.val, (lt_of_not_ge hq).le, q.property.2.le⟩ from lt_of_not_ge hq)
      change (e.symm ⟨c, le_rfl, hcd.le⟩).val < r.val at h
      simpa only [intervalIso_left hcd.le hcb.le e.symm] using h
    have hrb : r.val < b := by
      have h := e.symm.strictMono (show (⟨q.val, (lt_of_not_ge hq).le, q.property.2.le⟩ :
        Icc c d) < ⟨d, hcd.le, le_rfl⟩ from q.property.2)
      change r.val < (e.symm ⟨d, hcd.le, le_rfl⟩).val at h
      simpa only [intervalIso_right hcd.le hcb.le e.symm] using h
    refine ⟨⟨r.val, hc.trans hcr, hrb⟩, ?_⟩
    apply Subtype.ext
    simp only [collarMap, not_le.mpr hcr, dite_false]
    exact congrArg Subtype.val (e.apply_symm_apply _)

/-- The collar stretch as an order isomorphism of open initial intervals. -/
def collarOrderIso {c b d : LongRay} (hc : ⊥ < c) (hcb : c < b) (hcd : c < d)
    (e : Icc c b ≃o Icc c d) : Ioo (⊥ : LongRay) b ≃o Ioo (⊥ : LongRay) d :=
  StrictMono.orderIsoOfSurjective (collarMap hc hcb hcd e)
    (strictMono_collarMap hc hcb hcd e) (surjective_collarMap hc hcb hcd e)

end TopologyByExample.GoodManifold
end

/-! ## The actual initial plane stage -/

noncomputable section
open Set Order Topology TopologicalSpace Prod.Lex

namespace TopologyByExample.GoodManifold

/-- The horizontal interval of the zero stage. -/
abbrev InitialHorizontal := Ioo (⊥ : LongRay) (cut (next zero))

/-- The upper cut of the zero stage is the first successor ordinal. -/
theorem cut_next_zero : cut (next zero) = toLex (Order.succ (⊥ : TopologyByExample.OmegaOne),
    icoZero) := by
  simp only [cut, next, zero, OrderIso.apply_symm_apply, LongRay.ofOmegaOne]

/-- The usual unit interval inserted horizontally into the first long-ray band. -/
def initialHorizontalMap (t : Ioo (0 : ℝ) 1) : InitialHorizontal :=
  ⟨toLex (⊥, ⟨t.val, t.property.1.le, t.property.2⟩),
    toLex_lt_toLex.2 (Or.inr ⟨rfl, t.property.1⟩), by
      rw [cut_next_zero]
      exact toLex_lt_toLex.2 (Or.inl (Order.lt_succ _))⟩

/-- The horizontal insertion is strictly increasing. -/
theorem strictMono_initialHorizontalMap : StrictMono initialHorizontalMap := by
  intro s t hst
  exact toLex_lt_toLex.2 (Or.inr ⟨rfl, hst⟩)

/-- Every point in the first long-ray band has zeroth ordinal coordinate. -/
theorem initialHorizontal_first (p : InitialHorizontal) : (ofLex p.val).1 = ⊥ := by
  have hp : p.val < toLex (Order.succ (⊥ : TopologyByExample.OmegaOne), icoZero) := by
    simpa only [cut_next_zero] using p.property.2
  obtain ⟨⟨a, t⟩, he⟩ := toLex.surjective p.val
  rw [← he] at hp ⊢
  rcases toLex_lt_toLex.1 hp with ha | ⟨_, ht⟩
  · exact le_antisymm (Order.lt_succ_iff.1 ha) bot_le
  · exact (not_lt_of_ge (icoZero_le t) ht).elim

/-- The first long-ray band is order-isomorphic to the open unit interval. -/
def initialHorizontalIso : Ioo (0 : ℝ) 1 ≃o InitialHorizontal :=
  StrictMono.orderIsoOfSurjective initialHorizontalMap strictMono_initialHorizontalMap (by
    intro p
    have hp0 : 0 < ((ofLex p.val).2 : ℝ) := by
      have hp := p.property.1
      obtain ⟨⟨a, t⟩, he⟩ := toLex.surjective p.val
      have ha : a = ⊥ := by simpa only [← he, ofLex_toLex] using initialHorizontal_first p
      rw [← he, ha] at hp ⊢
      rcases toLex_lt_toLex.1 hp with h | ⟨_, h⟩
      · exact (lt_irrefl _ h).elim
      · exact h
    refine ⟨⟨((ofLex p.val).2 : ℝ), hp0, (ofLex p.val).2.property.2⟩, ?_⟩
    apply Subtype.ext
    apply ofLex.injective
    apply Prod.ext
    · exact (initialHorizontal_first p).symm
    · exact Subtype.ext rfl)

/-- The open unit interval identified with the real line. -/
def openUnitHomeomorph : Ioo (0 : ℝ) 1 ≃ₜ ℝ :=
  SeparatedRealSubsets.intervalReal 0 1 zero_lt_one

/-- The initial carrier with its explicitly specified topology. -/
def InitialStage := stage zero

/-- The initial carrier is exactly the product of its two open intervals. -/
def initialStageEquiv : InitialStage ≃ (InitialHorizontal × Ioo (0 : ℝ) 1) where
  toFun p := by
    obtain ⟨p, hp⟩ := p
    cases p with
    | inl p => exact (⟨p.1.val, p.1.property, hp⟩, p.2)
    | inr p => exact (not_le_of_gt p.1.property hp).elim
  invFun p := ⟨stripPoint (⟨p.1.val, p.1.property.1⟩, p.2), p.1.property.2⟩
  left_inv p := by
    obtain ⟨p, hp⟩ := p
    cases p with
    | inl p => rfl
    | inr p => exact (not_le_of_gt p.1.property hp).elim
  right_inv p := rfl

instance : TopologicalSpace InitialStage :=
  TopologicalSpace.induced initialStageEquiv inferInstance

/-- The actual plane chart for the zero stage. -/
def initialChart : InitialStage ≃ₜ (ℝ × ℝ) :=
  (initialStageEquiv.toHomeomorphOfIsInducing ⟨rfl⟩).trans
    ((initialHorizontalIso.symm.toHomeomorph.trans openUnitHomeomorph).prodCongr openUnitHomeomorph)

/-- The horizontal first band as an open subspace of the open long ray. -/
def initialHorizontalInRay (p : InitialHorizontal) : OpenLongRay :=
  ⟨p.val, p.property.1⟩

/-- The initial horizontal topology is the existing long-ray topology. -/
theorem isOpenEmbedding_initialHorizontalInRay : IsOpenEmbedding initialHorizontalInRay :=
  IsOpenEmbedding.of_comp _ isOpen_Ioi.isOpenEmbedding_subtypeVal
    (show IsOpenEmbedding (Subtype.val : InitialHorizontal → LongRay) from
      isOpen_Ioo.isOpenEmbedding_subtypeVal)

/-- The initial stage's inclusion in the original strip. -/
def initialToStrip (p : InitialStage) : Strip :=
  (initialHorizontalInRay (initialStageEquiv p).1, (initialStageEquiv p).2)

/-- The specified initial topology agrees with the original open strip. -/
theorem isOpenEmbedding_initialToStrip : IsOpenEmbedding initialToStrip :=
  (isOpenEmbedding_initialHorizontalInRay.prodMap IsOpenEmbedding.id).comp
    (initialStageEquiv.toHomeomorphOfIsInducing ⟨rfl⟩).isOpenEmbedding

/-- The initial strip inclusion is the identity on the original carrier. -/
theorem stripPoint_initialToStrip (p : InitialStage) : stripPoint (initialToStrip p) = p.val := by
  obtain ⟨p, hp⟩ := p
  cases p with
  | inl p => rfl
  | inr p => exact (not_le_of_gt p.1.property hp).elim

/-- The collapse map is continuous on the explicitly constructed initial stage. -/
theorem continuous_initialBlowdown : Continuous (fun p : InitialStage ↦ blowdown p.val) := by
  let f : Strip → LongRay × Ioc (0 : ℝ) 1 := fun p ↦
    (p.1.val, ⟨p.2.val, p.2.property.1, p.2.property.2.le⟩)
  have hf : Continuous f := (continuous_subtypeVal.comp continuous_fst).prodMk
    ((continuous_subtypeVal.comp continuous_snd).subtype_mk _)
  convert hf.comp isOpenEmbedding_initialToStrip.continuous using 1
  funext p
  rw [← stripPoint_initialToStrip p]
  rfl

end TopologyByExample.GoodManifold
end

end
end _Consolidated_002
