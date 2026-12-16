/-
Copyright (c) 2026 David R. MacIver, Lucas Wiman, Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Lucas Wiman, Evgenii Pavlov
-/
module

import Mathlib.Data.Rat.Denumerable
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Finset.Nat
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Bases
public import Mathlib.Topology.Compactness.CompactlyCoherentSpace
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Compactness.Paracompact
public import Mathlib.Topology.Compactness.SigmaCompact
public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Topology.Metrizable.Urysohn
public import Mathlib.Topology.Separation.Regular
public import TopologyByExample.Axioms.ConsolidatedPart02
public import TopologyByExample.Spaces.DomainTheory.Bundle03
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle09
public import TopologyByExample.Spaces.RudinPart03
public import TopologyByExample.Spaces.SetTheoretic.Bundle02
public import TopologyByExample.Spaces.SetTheoretic.Bundle04
public import TopologyByExample.Theorems.CompactHausdorff.Bundle02
public import TopologyByExample.Theorems.CompactHausdorff.Bundle04
public import TopologyByExample.Theorems.Compactness.Bundle01
public import TopologyByExample.Theorems.Compactness.Bundle04
public import TopologyByExample.Theorems.Connectedness.Bundle06
public import TopologyByExample.Theorems.Connectedness.Bundle07
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.General.Bundle01
import TopologyByExample.Theorems.General.Bundle02
public import TopologyByExample.Theorems.General.Bundle10
public import TopologyByExample.Theorems.MetricAndDimension.Bundle01
public import TopologyByExample.Theorems.MetricAndDimension.Bundle04
public import TopologyByExample.Theorems.Polish.Bundle02
public import TopologyByExample.Theorems.Separation.Bundle01
public import TopologyByExample.Theorems.Separation.Bundle02
public import TopologyByExample.Theorems.SetTheoretic.Bundle02

/-!
# `TopologyByExample.Spaces.SetTheoretic.Bundle05`

Consolidated from 9 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.BaloghSpaces
section _Consolidated_001

/-!
# Balogh's Dowker space and three connected spaces over it

The diagonal transformation is chosen from its existence theorem. Its layered space
and its complete arc, complete Bernstein and Knaster–Kuratowski constructions all contain
a closed copy of the same space failing countable metacompactness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Balogh

/-- Balogh's continuum-sized layered Dowker space. -/
abbrev Space := Layers exists_diagonal.choose

/-- The complete arc space with Balogh's space as its vertex set. -/
abbrev Arcs := CompleteArcSpace Space

/-- The complete Bernstein space with Balogh's space as its vertex set. -/
abbrev Bernstein := CompleteBernsteinSpace Space

/-- The Knaster–Kuratowski bouquet indexed by Balogh's space. -/
abbrev Bouquet := KnasterDowkerBouquet Space

/-- Some countable open cover of Balogh's space has no point-finite open refinement. -/
theorem not_countablyMetacompactSpace : ¬CountablyMetacompactSpace Space :=
  not_countablyMetacompactSpace_of_diagonal _ exists_diagonal.choose_spec

/-- The closed vertex space obstructs countable metacompactness of the arc space. -/
theorem not_countablyMetacompactArcs : ¬CountablyMetacompactSpace Arcs :=
  CompleteArcSpace.not_countablyMetacompactSpace_of_not not_countablyMetacompactSpace

/-- The closed vertex space obstructs countable metacompactness of the Bernstein space. -/
theorem not_countablyMetacompactBernstein : ¬CountablyMetacompactSpace Bernstein :=
  CompleteBernsteinSpace.not_countablyMetacompactSpace_of_not not_countablyMetacompactSpace

/-- The closed subspace of feet obstructs countable metacompactness of the bouquet. -/
theorem not_countablyMetacompactBouquet : ¬CountablyMetacompactSpace Bouquet :=
  KnasterDowkerBouquet.not_countablyMetacompactSpace_of_not not_countablyMetacompactSpace

end TopologyByExample.Balogh

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.CHScatteredQuotients
section _Consolidated_002

/-!
# Quotients of the scattered refinement of the plane

Collapsing one vertical line yields a totally separated space without a clopen base.
Collapsing two lines separately gives a pair of points with no clopen separator.
Both quotients are scattered, Hausdorff and perfectly normal under CH.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.CHScattered

open Conj3ScatteredNormalZD

variable (h : 𝔠 = ℵ₁)

/-- A vertical line in the refined plane. -/
def line (r : ℝ) : Set (Space h) := {x | (toPlane h x).1 = r}

/-- Each vertical line is closed in the refinement. -/
theorem isClosed_line (r : ℝ) : IsClosed (line h r) :=
  isClosed_eq (continuous_fst.comp (continuous_toPlane h)) continuous_const

/-- Every vertical line is nonempty. -/
theorem nonempty_line (r : ℝ) : (line h r).Nonempty := by
  obtain ⟨p, hp⟩ := (toPlane_bijective h).surjective (r, 0)
  exact ⟨p, congrArg Prod.fst hp⟩

/-- The lines at zero and one are disjoint. -/
theorem disjoint_lines : Disjoint (line h 0) (line h 1) :=
  disjoint_left.mpr fun _ hx hy ↦ zero_ne_one (hx.symm.trans hy)

/-- The distinguished vertical lines have no clopen separator. -/
theorem no_separator : ¬ ∃ C, IsClopen C ∧ line h 0 ⊆ C ∧ Disjoint C (line h 1) :=
  no_clopen_between_lines _ (toPlane_bijective h) (fun _ hF ↦ countable_closure_sdiff_image h hF)

/-- Collapse the vertical line at zero. -/
abbrev Single := CollapseOne (Space h) (line h 0)

/-- Collapse each of the two distinguished vertical lines to a separate point. -/
abbrev Double := CollapseTwo (Space h) (line h 0) (line h 1)

namespace Single

instance instNonempty : Nonempty (Single h) := ⟨.pt⟩

instance instNontrivial : Nontrivial (Single h) := by
  obtain ⟨p, hp1⟩ := nonempty_line h 1
  have hp0 : p ∉ line h 0 := Set.disjoint_right.1 (disjoint_lines h) hp1
  exact ⟨⟨.pt, .of ⟨p, hp0⟩, by intro heq; cases heq⟩⟩

instance instT2Space : T2Space (Single h) :=
  t2Space_collapseOne (isClosed_line h 0) (nonempty_line h 0)

instance instPerfectlyNormalSpace : PerfectlyNormalSpace (Single h) :=
  perfectlyNormalSpace_collapseOne (isClosed_line h 0) (nonempty_line h 0)

instance instScatteredSpace : ScatteredSpace (Single h) :=
  scatteredSpace_collapseOne (isClosed_line h 0)

instance instTotallySeparatedSpace : TotallySeparatedSpace (Single h) :=
  totallySeparatedSpace_collapseOne (isClosed_line h 0)

/-- The collapsed line has no clopen neighbourhood missing the other line. -/
theorem not_zeroDimensionalSpace : ¬ ZeroDimensionalSpace (Single h) :=
  not_zeroDimensionalSpace_collapseOne (isClosed_line h 1) (disjoint_lines h) (no_separator h)

end Single

namespace Double

instance instNonempty : Nonempty (Double h) := ⟨.ptA⟩

instance instNontrivial : Nontrivial (Double h) :=
  ⟨⟨.ptA, .ptB, by intro heq; cases heq⟩⟩

instance instT2Space : T2Space (Double h) :=
  t2Space_collapseTwo (isClosed_line h 0) (isClosed_line h 1)
    (disjoint_lines h) (nonempty_line h 0) (nonempty_line h 1)

instance instPerfectlyNormalSpace : PerfectlyNormalSpace (Double h) :=
  perfectlyNormalSpace_collapseTwo (isClosed_line h 0) (isClosed_line h 1)
    (disjoint_lines h) (nonempty_line h 0) (nonempty_line h 1)

instance instScatteredSpace : ScatteredSpace (Double h) :=
  scatteredSpace_collapseTwo (isClosed_line h 0) (isClosed_line h 1)
    (disjoint_lines h) (nonempty_line h 0) (nonempty_line h 1)

/-- No clopen set separates the images of the two collapsed lines. -/
theorem not_totallySeparatedSpace : ¬ TotallySeparatedSpace (Double h) :=
  not_totallySeparatedSpace_collapseTwo (disjoint_lines h) (no_separator h)

end Double

end TopologyByExample.CHScattered

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.GoodDowker
section _Consolidated_003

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

end _Consolidated_003

-- Source: TopologyByExample.Spaces.LiphamLocallyConnectedWitnesses
section _Consolidated_004

/-!
# Six ZFC locally connected Lipham spaces

We construct six ZFC hyperconnected (hence locally connected), non-Hausdorff, $T_1$, nondegenerate,
biconnected, dispersion-free spaces completing every non-Baire, non-homogeneous pattern in the
locally connected sector of the Lipham-space classification:

1. `CompactUniformUltrafilterOmegaOne`: `(ω₁ × ℕ) ⊔ {∞}` with `∞`-neighbourhoods cofinite in
   `ω₁ × ℕ` — compact, paracompact, Lindelöf, $\sigma$-compact, non-separable, non-Baire,
   non-homogeneous, no countable dispersion set.
2. `LindelofUniformUltrafilterOmegaOne`: `(ω₁ × ℕ) ⊔ {∞}` with `∞`-neighbourhoods cocountable in
   `ω₁ × ℕ` — Lindelöf, non-paracompact, non-$\sigma$-compact, non-separable, non-Baire,
   non-homogeneous, no countable dispersion set.
3. `SigmaCompactUniformUltrafilterOmegaOne`: `(ω₁ × ℕ) ⊔ ℕ` with `k`-neighbourhoods cofinite in
   `ω₁ × {k}` — Lindelöf, $\sigma$-compact, non-compact, non-paracompact, non-separable, non-Baire,
   non-homogeneous, no countable dispersion set.
4. `NonHomogeneousUniformUltrafilterOmegaOne`: `(ω₁ × ℕ) ⊔ {∞}` with `∞`-neighbourhoods cofinite in
   `ω₁ × {0}` — non-Lindelöf, non-paracompact, non-$\sigma$-compact, non-separable, non-Baire,
   non-homogeneous, no countable dispersion set.
5. `UltrafilterBaireExtension`: `ℕ ⊔ (ℕ → ℕ)` with `hyperfilter ℕ` on `ℕ` and the product topology
   on `ℕ → ℕ` — separable, Lindelöf, non-paracompact, non-$\sigma$-compact, non-Baire,
   non-homogeneous, countable dispersion set.
6. `UltrafilterHalfCompactExtension`: `ℕ ⊔ {∞}` with `hyperfilter ℕ` on `ℕ` and `∞`-neighbourhoods
   cofinite on one infinite half of the complement of a fixed `hyperfilter ℕ`-set — separable,
   Lindelöf, $\sigma$-compact, non-compact, non-paracompact, non-Baire, non-homogeneous, countable
   dispersion set.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample

private theorem not_countable_omegaOne : ¬Countable OmegaOne := by
  intro hcnt
  have hlt : ℵ₀ < #OmegaOne := by
    rw [OrdinalCardinalities.omegaOne]; exact aleph0_lt_aleph_one
  exact hlt.not_ge (Cardinal.mk_le_aleph0_iff.mpr hcnt)

/-- Every hyperconnected space (`PreirreducibleSpace`) is locally connected. -/
private theorem locallyConnectedSpace_of_preirreducible {X : Type*} [TopologicalSpace X]
    [PreirreducibleSpace X] : LocallyConnectedSpace X := by
  refine locallyConnectedSpace_iff_connected_subsets.mpr fun x U hU ↦ ?_
  obtain ⟨V, hVU, hVo, hxV⟩ := mem_nhds_iff.mp hU
  refine ⟨V, hVo.mem_nhds hxV, fun A B hAo hBo _ ⟨a, haV, haA⟩ ⟨b, hbV, hbB⟩ ↦ ?_, hVU⟩
  obtain ⟨z, _, ⟨hzV, hzA⟩, ⟨_, hzB⟩⟩ :=
    PreirreducibleSpace.isPreirreducible_univ (V ∩ A) (V ∩ B) (hVo.inter hAo) (hVo.inter hBo)
      ⟨a, trivial, haV, haA⟩ ⟨b, trivial, hbV, hbB⟩
  exact ⟨z, hzV, hzA, hzB⟩

/-- Every hyperconnected space with at least two points is not Hausdorff. -/
private theorem not_t2Space_of_preirreducible {X : Type*} [TopologicalSpace X]
    [PreirreducibleSpace X] [Nontrivial X] : ¬T2Space X := by
  intro _
  obtain ⟨x, y, hxy⟩ := exists_pair_ne X
  obtain ⟨U, V, hUo, hVo, hxU, hyV, hdisj⟩ := t2_separation hxy
  obtain ⟨z, _, hzU, hzV⟩ := PreirreducibleSpace.isPreirreducible_univ U V hUo hVo
    ⟨x, trivial, hxU⟩ ⟨y, trivial, hyV⟩
  exact disjoint_left.mp hdisj hzU hzV

/-! ### 1. `CompactUniformUltrafilterOmegaOne` -/

/-- `(ω₁ × ℕ) ⊔ {∞}` with `∞`-neighbourhoods cofinite in `ω₁ × ℕ`. -/
inductive CompactUniformUltrafilterOmegaOne : Type
  | core (x : UniformUltrafilterOmegaOne)
  | infty

namespace CompactUniformUltrafilterOmegaOne

/-- The uniform ultrafilter on `ω₁ × ℕ`. -/
abbrev F : Ultrafilter UniformUltrafilterOmegaOne := UniformUltrafilterOmegaOne.ultra

theorem core_injective : Function.Injective core := fun _ _ h ↦ by cases h; rfl

instance instTopologicalSpace : TopologicalSpace CompactUniformUltrafilterOmegaOne where
  IsOpen U :=
    U = ∅ ∨ (core ⁻¹' U ∈ (F : Filter UniformUltrafilterOmegaOne) ∧
      (infty ∈ U → (core ⁻¹' U)ᶜ.Finite))
  isOpen_univ := Or.inr ⟨Filter.univ_mem, fun _ ↦ by simp⟩
  isOpen_inter U₁ U₂ h₁ h₂ := by
    by_cases hemp : U₁ ∩ U₂ = ∅
    · exact Or.inl hemp
    · rcases h₁ with rfl | ⟨hu₁, hf₁⟩
      · simp at hemp
      · rcases h₂ with rfl | ⟨hu₂, hf₂⟩
        · simp at hemp
        · refine Or.inr ⟨Filter.inter_mem hu₁ hu₂, fun hinf ↦ ?_⟩
          rw [preimage_inter, compl_inter]
          exact (hf₁ hinf.1).union (hf₂ hinf.2)
  isOpen_sUnion S hS := by
    by_cases hemp : ⋃₀ S = ∅
    · exact Or.inl hemp
    · obtain ⟨x, U, hUS, hxU⟩ := ne_empty_iff_nonempty.mp hemp
      rcases hS U hUS with rfl | ⟨huU, _⟩
      · exact hxU.elim
      · refine Or.inr ⟨Filter.mem_of_superset huU fun y hy ↦ ⟨U, hUS, hy⟩, fun ⟨V, hVS, hinfV⟩ ↦ ?_⟩
        rcases hS V hVS with rfl | ⟨_, hfV⟩
        · exact hinfV.elim
        · exact (hfV hinfV).subset (compl_subset_compl.mpr fun y hy ↦ ⟨V, hVS, hy⟩)

instance : Nonempty CompactUniformUltrafilterOmegaOne := ⟨infty⟩
instance nontrivial : Nontrivial CompactUniformUltrafilterOmegaOne :=
  ⟨⟨core (⊥, 0), infty, fun h ↦ by cases h⟩⟩

instance t1Space : T1Space CompactUniformUltrafilterOmegaOne := by
  refine ⟨fun x ↦ isOpen_compl_iff.mp ?_⟩
  cases x with
  | infty =>
    refine Or.inr ⟨Filter.mem_of_superset Filter.univ_mem (fun _ _ h ↦ by cases h),
      fun h ↦ (h rfl).elim⟩
  | core p =>
    have hpre : core ⁻¹' ({core p}ᶜ : Set CompactUniformUltrafilterOmegaOne) = {p}ᶜ := by
      ext q; simp
    exact Or.inr ⟨hpre ▸ UniformUltrafilterOmegaOne.mem_ultra_of_countable_compl
      (by rw [compl_compl]; exact countable_singleton p),
      fun _ ↦ by rw [hpre, compl_compl]; exact finite_singleton p⟩

instance preirreducibleSpace : PreirreducibleSpace CompactUniformUltrafilterOmegaOne := by
  refine ⟨fun U V hUo hVo ⟨_, _, hxU⟩ ⟨_, _, hyV⟩ ↦ ?_⟩
  rcases hUo with rfl | ⟨hU, _⟩
  · exact hxU.elim
  · rcases hVo with rfl | ⟨hV, _⟩
    · exact hyV.elim
    · obtain ⟨p, hpU, hpV⟩ := Filter.nonempty_of_mem (Filter.inter_mem hU hV)
      exact ⟨core p, trivial, hpU, hpV⟩

theorem locallyConnectedSpace : LocallyConnectedSpace CompactUniformUltrafilterOmegaOne :=
  locallyConnectedSpace_of_preirreducible

theorem not_t2Space : ¬T2Space CompactUniformUltrafilterOmegaOne :=
  not_t2Space_of_preirreducible

theorem biconnectedSpace : BiconnectedSpace CompactUniformUltrafilterOmegaOne := by
  refine ⟨fun S T hS hT hdisj _ ↦ ?_⟩
  by_contra hnot; push Not at hnot
  have hmem {P : Set CompactUniformUltrafilterOmegaOne} (hP : IsPreconnected P)
      (hPn : P.Nontrivial) : core ⁻¹' P ∈ (F : Filter UniformUltrafilterOmegaOne) := by
    by_contra hnotmem
    have hA : core ⁻¹' Pᶜ ∈ (F : Filter UniformUltrafilterOmegaOne) :=
      (Ultrafilter.mem_or_compl_mem F (core ⁻¹' P)).resolve_left hnotmem
    have hPn' := hPn
    obtain ⟨x, hxP, y, hyP, hxy⟩ := hPn
    -- Pick a point of `P` that is not `infty` if possible, else both can't be `infty`.
    have hex : ∃ z ∈ P, z ≠ infty := by
      by_cases hxi : x = infty
      · exact ⟨y, hyP, fun hyi ↦ hxy (hxi.trans hyi.symm)⟩
      · exact ⟨x, hxP, hxi⟩
    obtain ⟨z, hzP, hzi⟩ := hex
    obtain ⟨w, hwP, hwz⟩ := Set.Nontrivial.exists_ne hPn' z
    let U : Set CompactUniformUltrafilterOmegaOne := insert z (core '' (core ⁻¹' Pᶜ))
    let V : Set CompactUniformUltrafilterOmegaOne := {z}ᶜ
    have hUo : IsOpen U := Or.inr ⟨Filter.mem_of_superset hA fun p hp ↦ Or.inr ⟨p, hp, rfl⟩,
      fun hinf ↦ match hinf with | Or.inl h => (hzi h.symm).elim | Or.inr ⟨_, _, h⟩ => by cases h⟩
    have hVo : IsOpen V := isClosed_singleton.isOpen_compl
    have hcov : P ⊆ U ∪ V := fun u _ ↦ by
      by_cases huz : u = z
      · exact Or.inl (huz ▸ mem_insert z _)
      · exact Or.inr huz
    obtain ⟨u, huP, huU, huz⟩ := hP U V hUo hVo hcov ⟨z, hzP, mem_insert z _⟩ ⟨w, hwP, hwz⟩
    rcases huU with rfl | ⟨p, hpPc, rfl⟩
    · exact huz rfl
    · exact hpPc huP
  obtain ⟨p, hpS, hpT⟩ :=
    Filter.nonempty_of_mem (Filter.inter_mem (hmem hS hnot.1) (hmem hT hnot.2))
  exact disjoint_left.mp hdisj hpS hpT

theorem not_hasCountableDispersionSet :
    ¬HasCountableDispersionSet CompactUniformUltrafilterOmegaOne := by
  rintro ⟨D, hDcnt, hDtd⟩
  have hDc : core ⁻¹' Dᶜ ∈ (F : Filter UniformUltrafilterOmegaOne) :=
    UniformUltrafilterOmegaOne.mem_ultra_of_countable_compl
      (by simpa [preimage_compl] using hDcnt.preimage core_injective)
  have hpc : IsPreconnected (range core \ D) := by
    intro U V hUo hVo _ ⟨_, _, hxU⟩ ⟨_, _, hyV⟩
    rcases hUo with rfl | ⟨hU, _⟩
    · exact hxU.elim
    · rcases hVo with rfl | ⟨hV, _⟩
      · exact hyV.elim
      · obtain ⟨p, ⟨hpU, hpV⟩, hpDc⟩ :=
          Filter.nonempty_of_mem (Filter.inter_mem (Filter.inter_mem hU hV) hDc)
        exact ⟨core p, ⟨⟨p, rfl⟩, hpDc⟩, hpU, hpV⟩
  obtain ⟨p, hp⟩ := Filter.nonempty_of_mem hDc
  have hDc' : core ⁻¹' (insert (core p) D)ᶜ ∈ (F : Filter UniformUltrafilterOmegaOne) :=
    UniformUltrafilterOmegaOne.mem_ultra_of_countable_compl
      (by simpa [preimage_compl] using (hDcnt.insert (core p)).preimage core_injective)
  obtain ⟨q, hq⟩ := Filter.nonempty_of_mem hDc'
  have hss := hDtd (range core \ D) (fun _ hx ↦ hx.2) hpc
  exact hq (Or.inl (hss ⟨⟨p, rfl⟩, hp⟩ ⟨⟨q, rfl⟩, fun h ↦ hq (Or.inr h)⟩).symm)

theorem not_hasDispersionPoint : ¬HasDispersionPoint CompactUniformUltrafilterOmegaOne := by
  rintro ⟨p, hp⟩; exact not_hasCountableDispersionSet ⟨{p}, countable_singleton p, hp⟩

theorem compactSpace : CompactSpace CompactUniformUltrafilterOmegaOne := by
  refine isCompact_univ_iff.mp (isCompact_iff_finite_subcover.mpr fun {ι} U hUo hcov ↦ ?_)
  obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hcov (mem_univ infty))
  rcases hUo i₀ with hEmpty | ⟨_, hfin⟩
  · exact (hEmpty ▸ hi₀).elim
  · have hmiss : (U i₀)ᶜ.Finite := by
      have hsub : (U i₀)ᶜ ⊆ core '' (core ⁻¹' U i₀)ᶜ := by
        intro x hx
        cases x with
        | infty => exact (hx hi₀).elim
        | core p => exact ⟨p, hx, rfl⟩
      exact (hfin hi₀).image core |>.subset hsub
    classical
    have hch : ∀ x ∈ (U i₀)ᶜ, ∃ i : ι, x ∈ U i := fun x _ ↦ mem_iUnion.mp (hcov (mem_univ x))
    choose f hf using hch
    refine ⟨insert i₀ (hmiss.toFinset.image fun x ↦ if hx : x ∈ (U i₀)ᶜ then f x hx else i₀), ?_⟩
    intro x _
    by_cases hx : x ∈ U i₀
    · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hx⟩
    · refine mem_iUnion₂.mpr ⟨f x hx, Finset.mem_insert_of_mem ?_, hf x hx⟩
      exact Finset.mem_image.mpr ⟨x, hmiss.mem_toFinset.mpr hx, by simp [hx]⟩

theorem not_separableSpace : ¬SeparableSpace CompactUniformUltrafilterOmegaOne := by
  rintro ⟨D, hDcnt, hDdense⟩
  have hDc : core ⁻¹' Dᶜ ∈ (F : Filter UniformUltrafilterOmegaOne) :=
    UniformUltrafilterOmegaOne.mem_ultra_of_countable_compl
      (by simpa [preimage_compl] using hDcnt.preimage core_injective)
  have hUo : IsOpen (core '' (core ⁻¹' Dᶜ)) :=
    Or.inr ⟨Filter.mem_of_superset hDc fun p hp ↦ ⟨p, hp, rfl⟩, fun ⟨_, _, h⟩ ↦ by cases h⟩
  obtain ⟨p, hp⟩ := Filter.nonempty_of_mem hDc
  obtain ⟨_, hxD, ⟨q, hqDc, rfl⟩⟩ := hDdense.exists_mem_open hUo ⟨core p, p, hp, rfl⟩
  exact hqDc hxD

theorem not_baireSpace : ¬BaireSpace CompactUniformUltrafilterOmegaOne := by
  intro hb
  let D : ℕ → Set CompactUniformUltrafilterOmegaOne :=
    fun n ↦ core '' {x : UniformUltrafilterOmegaOne | n ≤ x.2}
  have hDo : ∀ n, IsOpen (D n) := fun n ↦
    Or.inr ⟨Filter.mem_of_superset (UniformUltrafilterOmegaOne.tail_mem_ultra n)
      fun p hp ↦ ⟨p, hp, rfl⟩, fun ⟨_, _, h⟩ ↦ by cases h⟩
  have hDd : ∀ n, Dense (D n) := fun n ↦ by
    rw [dense_iff_inter_open]
    intro U hUo ⟨x, hxU⟩
    rcases hUo with rfl | ⟨hU, _⟩
    · exact hxU.elim
    · obtain ⟨p, hpU, hpn⟩ :=
        Filter.nonempty_of_mem (Filter.inter_mem hU (UniformUltrafilterOmegaOne.tail_mem_ultra n))
      exact ⟨core p, hpU, p, hpn, rfl⟩
  have hdense := hb.baire_property D hDo hDd
  obtain ⟨z, hzI, -⟩ := hdense.exists_mem_open isOpen_univ ⟨infty, trivial⟩
  obtain ⟨p, -, rfl⟩ := mem_iInter.mp hzI 0
  obtain ⟨q, hq, hqp⟩ := mem_iInter.mp hzI (p.2 + 1)
  have heq := congrArg Prod.snd (core_injective hqp)
  dsimp at hq heq; omega

theorem not_homogeneousSpace : ¬HomogeneousSpace CompactUniformUltrafilterOmegaOne := by
  intro hhom
  obtain ⟨h, hh⟩ := hhom.out (core (⊥, 0)) infty
  let U : Set CompactUniformUltrafilterOmegaOne :=
    core '' {x : UniformUltrafilterOmegaOne | 1 ≤ x.2} ∪ {core (⊥, 0)}
  have hUo : IsOpen U :=
    Or.inr ⟨Filter.mem_of_superset (UniformUltrafilterOmegaOne.tail_mem_ultra 1)
    fun p hp ↦ Or.inl ⟨p, hp, rfl⟩, fun hinf ↦ by rcases hinf with ⟨_, _, h⟩ | h <;> cases h⟩
  have hVo : IsOpen (h '' U) := h.isOpenMap _ hUo
  have hinfV : infty ∈ h '' U := ⟨core (⊥, 0), Or.inr rfl, hh⟩
  rcases hVo with hEmpty | ⟨_, hfin⟩
  · exact (hEmpty ▸ hinfV).elim
  · have hUc_fin : Uᶜ.Finite := by
      have hVc_fin : (h '' U)ᶜ.Finite := by
        have hsub : (h '' U)ᶜ ⊆ core '' (core ⁻¹' (h '' U))ᶜ := by
          intro x hx
          cases x with
          | infty => exact (hx hinfV).elim
          | core p => exact ⟨p, hx, rfl⟩
        exact ((hfin hinfV).image core).subset hsub
      have heq : Uᶜ = h.symm '' (h '' U)ᶜ := by
        ext x
        refine ⟨fun hx ↦ ⟨h x, fun ⟨y, hy, hyx⟩ ↦ hx (h.injective hyx ▸ hy),
          h.symm_apply_apply x⟩,
          fun ⟨y, hy, hyx⟩ hx ↦ hy ⟨x, hx, by rw [← hyx, h.apply_symm_apply]⟩⟩
      rw [heq]; exact hVc_fin.image h.symm
    have hsub : (fun α : OmegaOne ↦ core (α, 0)) '' ({⊥}ᶜ : Set OmegaOne) ⊆ Uᶜ := by
      rintro _ ⟨α, hα, rfl⟩ (⟨p, hp, hpeq⟩ | h0)
      · have h2 := congrArg Prod.snd (core_injective hpeq); dsimp at hp h2; omega
      · exact hα (congrArg Prod.fst (core_injective h0))
    have hcnt : ({⊥}ᶜ : Set OmegaOne).Countable := by
      have hinj : Function.Injective (fun α : OmegaOne ↦ core (α, 0)) :=
        fun _ _ h ↦ congrArg Prod.fst (core_injective h)
      exact ((hUc_fin.subset hsub).preimage hinj.injOn).countable.mono (subset_preimage_image _ _)
    exact not_countable_omegaOne (Set.countable_univ_iff.mp (by
      rw [← union_compl_self ({⊥} : Set OmegaOne)]; exact (countable_singleton _).union hcnt))

end CompactUniformUltrafilterOmegaOne

/-! ### 2. `LindelofUniformUltrafilterOmegaOne` -/

/-- `(ω₁ × ℕ) ⊔ {∞}` with `∞`-neighbourhoods cocountable in `ω₁ × ℕ`. -/
inductive LindelofUniformUltrafilterOmegaOne : Type
  | core (x : UniformUltrafilterOmegaOne)
  | infty

namespace LindelofUniformUltrafilterOmegaOne

/-- The uniform ultrafilter on `ω₁ × ℕ`. -/
abbrev F : Ultrafilter UniformUltrafilterOmegaOne := UniformUltrafilterOmegaOne.ultra

theorem core_injective : Function.Injective core := fun _ _ h ↦ by cases h; rfl

instance instTopologicalSpace : TopologicalSpace LindelofUniformUltrafilterOmegaOne where
  IsOpen U :=
    U = ∅ ∨ (core ⁻¹' U ∈ (F : Filter UniformUltrafilterOmegaOne) ∧
      (infty ∈ U → (core ⁻¹' U)ᶜ.Countable))
  isOpen_univ := Or.inr ⟨Filter.univ_mem, fun _ ↦ by simp⟩
  isOpen_inter U₁ U₂ h₁ h₂ := by
    by_cases hemp : U₁ ∩ U₂ = ∅
    · exact Or.inl hemp
    · rcases h₁ with rfl | ⟨hu₁, hc₁⟩
      · simp at hemp
      · rcases h₂ with rfl | ⟨hu₂, hc₂⟩
        · simp at hemp
        · refine Or.inr ⟨Filter.inter_mem hu₁ hu₂, fun hinf ↦ ?_⟩
          rw [preimage_inter, compl_inter]
          exact (hc₁ hinf.1).union (hc₂ hinf.2)
  isOpen_sUnion S hS := by
    by_cases hemp : ⋃₀ S = ∅
    · exact Or.inl hemp
    · obtain ⟨x, U, hUS, hxU⟩ := ne_empty_iff_nonempty.mp hemp
      rcases hS U hUS with rfl | ⟨huU, _⟩
      · exact hxU.elim
      · refine Or.inr ⟨Filter.mem_of_superset huU fun y hy ↦ ⟨U, hUS, hy⟩, fun ⟨V, hVS, hinfV⟩ ↦ ?_⟩
        rcases hS V hVS with rfl | ⟨_, hcV⟩
        · exact hinfV.elim
        · exact (hcV hinfV).mono (compl_subset_compl.mpr fun y hy ↦ ⟨V, hVS, hy⟩)

instance : Nonempty LindelofUniformUltrafilterOmegaOne := ⟨infty⟩
instance nontrivial : Nontrivial LindelofUniformUltrafilterOmegaOne :=
  ⟨⟨core (⊥, 0), infty, fun h ↦ by cases h⟩⟩

instance t1Space : T1Space LindelofUniformUltrafilterOmegaOne := by
  refine ⟨fun x ↦ isOpen_compl_iff.mp ?_⟩
  cases x with
  | infty =>
    refine Or.inr ⟨Filter.mem_of_superset Filter.univ_mem (fun _ _ h ↦ by cases h),
      fun h ↦ (h rfl).elim⟩
  | core p =>
    have hpre : core ⁻¹' ({core p}ᶜ : Set LindelofUniformUltrafilterOmegaOne) = {p}ᶜ := by
      ext q; simp
    exact Or.inr ⟨hpre ▸ UniformUltrafilterOmegaOne.mem_ultra_of_countable_compl
      (by rw [compl_compl]; exact countable_singleton p),
      fun _ ↦ by rw [hpre, compl_compl]; exact countable_singleton p⟩

instance preirreducibleSpace : PreirreducibleSpace LindelofUniformUltrafilterOmegaOne := by
  refine ⟨fun U V hUo hVo ⟨_, _, hxU⟩ ⟨_, _, hyV⟩ ↦ ?_⟩
  rcases hUo with rfl | ⟨hU, _⟩
  · exact hxU.elim
  · rcases hVo with rfl | ⟨hV, _⟩
    · exact hyV.elim
    · obtain ⟨p, hpU, hpV⟩ := Filter.nonempty_of_mem (Filter.inter_mem hU hV)
      exact ⟨core p, trivial, hpU, hpV⟩

theorem locallyConnectedSpace : LocallyConnectedSpace LindelofUniformUltrafilterOmegaOne :=
  locallyConnectedSpace_of_preirreducible

theorem not_t2Space : ¬T2Space LindelofUniformUltrafilterOmegaOne :=
  not_t2Space_of_preirreducible

theorem biconnectedSpace : BiconnectedSpace LindelofUniformUltrafilterOmegaOne := by
  refine ⟨fun S T hS hT hdisj _ ↦ ?_⟩
  by_contra hnot; push Not at hnot
  have hmem {P : Set LindelofUniformUltrafilterOmegaOne} (hP : IsPreconnected P)
      (hPn : P.Nontrivial) : core ⁻¹' P ∈ (F : Filter UniformUltrafilterOmegaOne) := by
    by_contra hnotmem
    have hA : core ⁻¹' Pᶜ ∈ (F : Filter UniformUltrafilterOmegaOne) :=
      (Ultrafilter.mem_or_compl_mem F (core ⁻¹' P)).resolve_left hnotmem
    have hPn' := hPn
    obtain ⟨x, hxP, y, hyP, hxy⟩ := hPn
    have hex : ∃ z ∈ P, z ≠ infty := by
      by_cases hxi : x = infty
      · exact ⟨y, hyP, fun hyi ↦ hxy (hxi.trans hyi.symm)⟩
      · exact ⟨x, hxP, hxi⟩
    obtain ⟨z, hzP, hzi⟩ := hex
    obtain ⟨w, hwP, hwz⟩ := Set.Nontrivial.exists_ne hPn' z
    let U : Set LindelofUniformUltrafilterOmegaOne := insert z (core '' (core ⁻¹' Pᶜ))
    let V : Set LindelofUniformUltrafilterOmegaOne := {z}ᶜ
    have hUo : IsOpen U := Or.inr ⟨Filter.mem_of_superset hA fun p hp ↦ Or.inr ⟨p, hp, rfl⟩,
      fun hinf ↦ match hinf with | Or.inl h => (hzi h.symm).elim | Or.inr ⟨_, _, h⟩ => by cases h⟩
    have hVo : IsOpen V := isClosed_singleton.isOpen_compl
    have hcov : P ⊆ U ∪ V := fun u _ ↦ by
      by_cases huz : u = z
      · exact Or.inl (huz ▸ mem_insert z _)
      · exact Or.inr huz
    obtain ⟨u, huP, huU, huz⟩ := hP U V hUo hVo hcov ⟨z, hzP, mem_insert z _⟩ ⟨w, hwP, hwz⟩
    rcases huU with rfl | ⟨p, hpPc, rfl⟩
    · exact huz rfl
    · exact hpPc huP
  obtain ⟨p, hpS, hpT⟩ :=
    Filter.nonempty_of_mem (Filter.inter_mem (hmem hS hnot.1) (hmem hT hnot.2))
  exact disjoint_left.mp hdisj hpS hpT

theorem not_hasCountableDispersionSet :
    ¬HasCountableDispersionSet LindelofUniformUltrafilterOmegaOne := by
  rintro ⟨D, hDcnt, hDtd⟩
  have hDc : core ⁻¹' Dᶜ ∈ (F : Filter UniformUltrafilterOmegaOne) :=
    UniformUltrafilterOmegaOne.mem_ultra_of_countable_compl
      (by simpa [preimage_compl] using hDcnt.preimage core_injective)
  have hpc : IsPreconnected (range core \ D) := by
    intro U V hUo hVo _ ⟨_, _, hxU⟩ ⟨_, _, hyV⟩
    rcases hUo with rfl | ⟨hU, _⟩
    · exact hxU.elim
    · rcases hVo with rfl | ⟨hV, _⟩
      · exact hyV.elim
      · obtain ⟨p, ⟨hpU, hpV⟩, hpDc⟩ :=
          Filter.nonempty_of_mem (Filter.inter_mem (Filter.inter_mem hU hV) hDc)
        exact ⟨core p, ⟨⟨p, rfl⟩, hpDc⟩, hpU, hpV⟩
  obtain ⟨p, hp⟩ := Filter.nonempty_of_mem hDc
  have hDc' : core ⁻¹' (insert (core p) D)ᶜ ∈ (F : Filter UniformUltrafilterOmegaOne) :=
    UniformUltrafilterOmegaOne.mem_ultra_of_countable_compl
      (by simpa [preimage_compl] using (hDcnt.insert (core p)).preimage core_injective)
  obtain ⟨q, hq⟩ := Filter.nonempty_of_mem hDc'
  have hss := hDtd (range core \ D) (fun _ hx ↦ hx.2) hpc
  exact hq (Or.inl (hss ⟨⟨p, rfl⟩, hp⟩ ⟨⟨q, rfl⟩, fun h ↦ hq (Or.inr h)⟩).symm)

theorem not_hasDispersionPoint : ¬HasDispersionPoint LindelofUniformUltrafilterOmegaOne := by
  rintro ⟨p, hp⟩; exact not_hasCountableDispersionSet ⟨{p}, countable_singleton p, hp⟩

theorem lindelofSpace : LindelofSpace LindelofUniformUltrafilterOmegaOne := by
  refine ⟨isLindelof_iff_countable_subcover.mpr fun {ι} U hUo hcov ↦ ?_⟩
  obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hcov (mem_univ infty))
  rcases hUo i₀ with hEmpty | ⟨_, hcnt⟩
  · exact (hEmpty ▸ hi₀).elim
  · have hmiss : (U i₀)ᶜ.Countable := by
      have hsub : (U i₀)ᶜ ⊆ core '' (core ⁻¹' U i₀)ᶜ := by
        intro x hx
        cases x with
        | infty => exact (hx hi₀).elim
        | core p => exact ⟨p, hx, rfl⟩
      exact ((hcnt hi₀).image core).mono hsub
    have hch : ∀ x : ↥((U i₀)ᶜ), ∃ i : ι, (x : LindelofUniformUltrafilterOmegaOne) ∈ U i :=
      fun x ↦ mem_iUnion.mp (hcov (mem_univ x.val))
    choose f hf using hch
    have : Countable ↥((U i₀)ᶜ) := hmiss.to_subtype
    refine ⟨insert i₀ (range f), (countable_range f).insert i₀, fun x _ ↦ ?_⟩
    by_cases hx : x ∈ U i₀
    · exact mem_iUnion₂.mpr ⟨i₀, mem_insert _ _, hx⟩
    · exact mem_iUnion₂.mpr ⟨f ⟨x, hx⟩, mem_insert_of_mem _ (mem_range_self _), hf ⟨x, hx⟩⟩

theorem not_separableSpace : ¬SeparableSpace LindelofUniformUltrafilterOmegaOne := by
  rintro ⟨D, hDcnt, hDdense⟩
  have hDc : core ⁻¹' Dᶜ ∈ (F : Filter UniformUltrafilterOmegaOne) :=
    UniformUltrafilterOmegaOne.mem_ultra_of_countable_compl
      (by simpa [preimage_compl] using hDcnt.preimage core_injective)
  have hUo : IsOpen (core '' (core ⁻¹' Dᶜ)) :=
    Or.inr ⟨Filter.mem_of_superset hDc fun p hp ↦ ⟨p, hp, rfl⟩, fun ⟨_, _, h⟩ ↦ by cases h⟩
  obtain ⟨p, hp⟩ := Filter.nonempty_of_mem hDc
  obtain ⟨_, hxD, ⟨q, hqDc, rfl⟩⟩ := hDdense.exists_mem_open hUo ⟨core p, p, hp, rfl⟩
  exact hqDc hxD

theorem not_baireSpace : ¬BaireSpace LindelofUniformUltrafilterOmegaOne := by
  intro hb
  let D : ℕ → Set LindelofUniformUltrafilterOmegaOne :=
    fun n ↦ core '' {x : UniformUltrafilterOmegaOne | n ≤ x.2}
  have hDo : ∀ n, IsOpen (D n) := fun n ↦
    Or.inr ⟨Filter.mem_of_superset (UniformUltrafilterOmegaOne.tail_mem_ultra n)
      fun p hp ↦ ⟨p, hp, rfl⟩, fun ⟨_, _, h⟩ ↦ by cases h⟩
  have hDd : ∀ n, Dense (D n) := fun n ↦ by
    rw [dense_iff_inter_open]
    intro U hUo ⟨x, hxU⟩
    rcases hUo with rfl | ⟨hU, _⟩
    · exact hxU.elim
    · obtain ⟨p, hpU, hpn⟩ :=
        Filter.nonempty_of_mem (Filter.inter_mem hU (UniformUltrafilterOmegaOne.tail_mem_ultra n))
      exact ⟨core p, hpU, p, hpn, rfl⟩
  have hdense := hb.baire_property D hDo hDd
  obtain ⟨z, hzI, -⟩ := hdense.exists_mem_open isOpen_univ ⟨infty, trivial⟩
  obtain ⟨p, -, rfl⟩ := mem_iInter.mp hzI 0
  obtain ⟨q, hq, hqp⟩ := mem_iInter.mp hzI (p.2 + 1)
  have heq := congrArg Prod.snd (core_injective hqp)
  dsimp at hq heq; omega

theorem not_sigmaCompactSpace : ¬SigmaCompactSpace LindelofUniformUltrafilterOmegaOne := by
  intro hsc
  -- Every compact subset is finite: any countably infinite subset of `range core` is closed
  -- discrete (its complement is cocountable and contains `infty`, hence open).
  have hfin : ∀ K : Set LindelofUniformUltrafilterOmegaOne, IsCompact K → K.Finite := by
    intro K hK
    by_contra hinf
    have hKcore_inf : (K ∩ range core).Infinite := by
      intro hf
      have hsub : K ⊆ (K ∩ range core) ∪ {infty} := by
        intro x hx; cases x with
        | core p => exact Or.inl ⟨hx, p, rfl⟩
        | infty => exact Or.inr rfl
      exact hinf ((hf.union (finite_singleton infty)).subset hsub)
    have : Infinite (K ∩ range core : Set _) := hKcore_inf.to_subtype
    let e : ℕ → LindelofUniformUltrafilterOmegaOne :=
      fun n ↦ (Infinite.natEmbedding (K ∩ range core : Set _) n).val
    have he_inj : Function.Injective e := fun _ _ h ↦
      (Infinite.natEmbedding (K ∩ range core : Set _)).injective (Subtype.ext h)
    have heK : ∀ n, e n ∈ K := fun n ↦
      (Infinite.natEmbedding (K ∩ range core : Set _) n).property.1
    let U : ℕ → Set LindelofUniformUltrafilterOmegaOne :=
      fun n ↦ (range e)ᶜ ∪ {e n}
    have hUo : ∀ n, IsOpen (U n) := fun n ↦ by
      have hpre_cnt : (core ⁻¹' U n)ᶜ.Countable := by
        have hsub : (core ⁻¹' U n)ᶜ ⊆ core ⁻¹' range e := fun p hp ↦ by
          by_contra hnot; exact hp (Or.inl hnot)
        exact ((countable_range e).preimage core_injective).mono hsub
      exact Or.inr ⟨UniformUltrafilterOmegaOne.mem_ultra_of_countable_compl hpre_cnt,
        fun _ ↦ hpre_cnt⟩
    have hcov : K ⊆ ⋃ n : ℕ, U n := fun x _ ↦ by
      by_cases hx : x ∈ range e
      · obtain ⟨n, rfl⟩ := hx; exact mem_iUnion.mpr ⟨n, Or.inr rfl⟩
      · exact mem_iUnion.mpr ⟨0, Or.inl hx⟩
    obtain ⟨t, ht⟩ := hK.elim_finite_subcover U hUo hcov
    let N : ℕ := t.sup id + 1
    have hN : N ∉ t := fun h ↦ by
      have := Finset.le_sup (f := id) h; dsimp [id] at this; omega
    have hmem := ht (heK N)
    simp only [mem_iUnion, exists_prop] at hmem
    obtain ⟨n, hnt, hnU⟩ := hmem
    rcases hnU with hnot | heq
    · exact hnot (mem_range_self N)
    · exact hN (he_inj heq ▸ hnt)
  have hcnt : (Set.univ : Set LindelofUniformUltrafilterOmegaOne).Countable := by
    rw [← iUnion_compactCovering]
    exact countable_iUnion fun n ↦ (hfin _ (isCompact_compactCovering _ n)).countable
  exact not_countable_omegaOne (Set.countable_univ_iff.mp
    (by
      have hinj : Function.Injective (fun α : OmegaOne ↦ core (α, 0)) :=
        fun _ _ h ↦ congrArg Prod.fst (core_injective h)
      simpa using hcnt.preimage hinj))

theorem not_homogeneousSpace : ¬HomogeneousSpace LindelofUniformUltrafilterOmegaOne := by
  intro hhom
  obtain ⟨h, hh⟩ := hhom.out (core (⊥, 0)) infty
  let U : Set LindelofUniformUltrafilterOmegaOne :=
    core '' {x : UniformUltrafilterOmegaOne | 1 ≤ x.2} ∪ {core (⊥, 0)}
  have hUo : IsOpen U :=
    Or.inr ⟨Filter.mem_of_superset (UniformUltrafilterOmegaOne.tail_mem_ultra 1)
    fun p hp ↦ Or.inl ⟨p, hp, rfl⟩, fun hinf ↦ by rcases hinf with ⟨_, _, h⟩ | h <;> cases h⟩
  have hVo : IsOpen (h '' U) := h.isOpenMap _ hUo
  have hinfV : infty ∈ h '' U := ⟨core (⊥, 0), Or.inr rfl, hh⟩
  rcases hVo with hEmpty | ⟨_, hcnt⟩
  · exact (hEmpty ▸ hinfV).elim
  · have hUc_cnt : Uᶜ.Countable := by
      have hVc_cnt : (h '' U)ᶜ.Countable := by
        have hsub : (h '' U)ᶜ ⊆ core '' (core ⁻¹' (h '' U))ᶜ := by
          intro x hx
          cases x with
          | infty => exact (hx hinfV).elim
          | core p => exact ⟨p, hx, rfl⟩
        exact ((hcnt hinfV).image core).mono hsub
      have heq : Uᶜ = h.symm '' (h '' U)ᶜ := by
        ext x
        refine ⟨fun hx ↦ ⟨h x, fun ⟨y, hy, hyx⟩ ↦ hx (h.injective hyx ▸ hy),
          h.symm_apply_apply x⟩,
          fun ⟨y, hy, hyx⟩ hx ↦ hy ⟨x, hx, by rw [← hyx, h.apply_symm_apply]⟩⟩
      rw [heq]; exact hVc_cnt.image h.symm
    have hsub : (fun α : OmegaOne ↦ core (α, 0)) '' ({⊥}ᶜ : Set OmegaOne) ⊆ Uᶜ := by
      rintro _ ⟨α, hα, rfl⟩ (⟨p, hp, hpeq⟩ | h0)
      · have h2 := congrArg Prod.snd (core_injective hpeq); dsimp at hp h2; omega
      · exact hα (congrArg Prod.fst (core_injective h0))
    have hcnt' : ({⊥}ᶜ : Set OmegaOne).Countable := by
      have hinj : Function.Injective (fun α : OmegaOne ↦ core (α, 0)) :=
        fun _ _ h ↦ congrArg Prod.fst (core_injective h)
      exact ((hUc_cnt.mono hsub).preimage hinj).mono (subset_preimage_image _ _)
    exact not_countable_omegaOne (Set.countable_univ_iff.mp (by
      rw [← union_compl_self ({⊥} : Set OmegaOne)]; exact (countable_singleton _).union hcnt'))

end LindelofUniformUltrafilterOmegaOne

/-! ### 3. `SigmaCompactUniformUltrafilterOmegaOne` -/

/-- `(ω₁ × ℕ) ⊔ ℕ` where `k`-neighbourhoods are cofinite on `ω₁ × {k}`. -/
inductive SigmaCompactUniformUltrafilterOmegaOne : Type
  | core (x : UniformUltrafilterOmegaOne)
  | tip (k : ℕ)

namespace SigmaCompactUniformUltrafilterOmegaOne

/-- The uniform ultrafilter on `ω₁ × ℕ`. -/
abbrev F : Ultrafilter UniformUltrafilterOmegaOne := UniformUltrafilterOmegaOne.ultra

theorem core_injective : Function.Injective core := fun _ _ h ↦ by cases h; rfl
theorem tip_injective : Function.Injective tip := fun _ _ h ↦ by cases h; rfl

instance instTopologicalSpace : TopologicalSpace SigmaCompactUniformUltrafilterOmegaOne where
  IsOpen U :=
    U = ∅ ∨ (core ⁻¹' U ∈ (F : Filter UniformUltrafilterOmegaOne) ∧
      ∀ k : ℕ, tip k ∈ U → {α : OmegaOne | core (α, k) ∉ U}.Finite)
  isOpen_univ := Or.inr ⟨Filter.univ_mem, fun _ _ ↦ by simp⟩
  isOpen_inter U₁ U₂ h₁ h₂ := by
    by_cases hemp : U₁ ∩ U₂ = ∅
    · exact Or.inl hemp
    · rcases h₁ with rfl | ⟨hu₁, hf₁⟩
      · simp at hemp
      · rcases h₂ with rfl | ⟨hu₂, hf₂⟩
        · simp at hemp
        · refine Or.inr ⟨Filter.inter_mem hu₁ hu₂, fun k hk ↦ ?_⟩
          have hsub : {α : OmegaOne | core (α, k) ∉ U₁ ∩ U₂} ⊆
              {α : OmegaOne | core (α, k) ∉ U₁} ∪ {α : OmegaOne | core (α, k) ∉ U₂} :=
            fun α hα ↦ by
              by_cases h1 : core (α, k) ∈ U₁
              · exact Or.inr fun h2 ↦ hα ⟨h1, h2⟩
              · exact Or.inl h1
          exact ((hf₁ k hk.1).union (hf₂ k hk.2)).subset hsub
  isOpen_sUnion S hS := by
    by_cases hemp : ⋃₀ S = ∅
    · exact Or.inl hemp
    · obtain ⟨x, U, hUS, hxU⟩ := ne_empty_iff_nonempty.mp hemp
      rcases hS U hUS with rfl | ⟨huU, _⟩
      · exact hxU.elim
      · refine Or.inr ⟨Filter.mem_of_superset huU fun y hy ↦ ⟨U, hUS, hy⟩,
          fun k ⟨V, hVS, hkV⟩ ↦ ?_⟩
        rcases hS V hVS with rfl | ⟨_, hfV⟩
        · exact hkV.elim
        · exact (hfV k hkV).subset fun α hα hαV ↦ hα ⟨V, hVS, hαV⟩

instance : Nonempty SigmaCompactUniformUltrafilterOmegaOne := ⟨tip 0⟩
instance nontrivial : Nontrivial SigmaCompactUniformUltrafilterOmegaOne :=
  ⟨⟨core (⊥, 0), tip 0, fun h ↦ by cases h⟩⟩

instance t1Space : T1Space SigmaCompactUniformUltrafilterOmegaOne := by
  refine ⟨fun x ↦ isOpen_compl_iff.mp ?_⟩
  cases x with
  | tip m =>
    refine Or.inr ⟨Filter.mem_of_superset Filter.univ_mem (fun _ _ h ↦ by cases h),
      fun k _ ↦ by
        have : {α : OmegaOne | core (α, k) ∉ ({tip m}ᶜ : Set _)} = ∅ := by ext α; simp
        rw [this]; exact finite_empty⟩
  | core p =>
    have hpre : core ⁻¹' ({core p}ᶜ : Set SigmaCompactUniformUltrafilterOmegaOne) = {p}ᶜ := by
      ext q; simp
    refine Or.inr ⟨hpre ▸ UniformUltrafilterOmegaOne.mem_ultra_of_countable_compl
      (by rw [compl_compl]; exact countable_singleton p), fun k _ ↦ ?_⟩
    exact (finite_singleton p.1).subset fun α hα ↦ by
      simp only [mem_ofPred_eq, mem_compl_iff, mem_singleton_iff, not_not] at hα
      exact congrArg Prod.fst (core_injective hα)

instance preirreducibleSpace : PreirreducibleSpace SigmaCompactUniformUltrafilterOmegaOne := by
  refine ⟨fun U V hUo hVo ⟨_, _, hxU⟩ ⟨_, _, hyV⟩ ↦ ?_⟩
  rcases hUo with rfl | ⟨hU, _⟩
  · exact hxU.elim
  · rcases hVo with rfl | ⟨hV, _⟩
    · exact hyV.elim
    · obtain ⟨p, hpU, hpV⟩ := Filter.nonempty_of_mem (Filter.inter_mem hU hV)
      exact ⟨core p, trivial, hpU, hpV⟩

theorem locallyConnectedSpace : LocallyConnectedSpace SigmaCompactUniformUltrafilterOmegaOne :=
  locallyConnectedSpace_of_preirreducible

theorem not_t2Space : ¬T2Space SigmaCompactUniformUltrafilterOmegaOne :=
  not_t2Space_of_preirreducible

theorem biconnectedSpace : BiconnectedSpace SigmaCompactUniformUltrafilterOmegaOne := by
  refine ⟨fun S T hS hT hdisj _ ↦ ?_⟩
  by_contra hnot; push Not at hnot
  have hmem {P : Set SigmaCompactUniformUltrafilterOmegaOne} (hP : IsPreconnected P)
      (hPn : P.Nontrivial) : core ⁻¹' P ∈ (F : Filter UniformUltrafilterOmegaOne) := by
    by_contra hnotmem
    have hA : core ⁻¹' Pᶜ ∈ (F : Filter UniformUltrafilterOmegaOne) :=
      (Ultrafilter.mem_or_compl_mem F (core ⁻¹' P)).resolve_left hnotmem
    have hPn' := hPn
    obtain ⟨x, hxP, y, hyP, hxy⟩ := hPn
    -- Separate `x` from `y` if `x = core p`; if `P ⊆ range tip`, `range tip` is discrete!
    by_cases hcore : ∃ p, core p ∈ P
    · obtain ⟨p, hpP⟩ := hcore
      obtain ⟨w, hwP, hwp⟩ := Set.Nontrivial.exists_ne hPn' (core p)
      let U : Set SigmaCompactUniformUltrafilterOmegaOne := insert (core p) (core '' (core ⁻¹' Pᶜ))
      let V : Set SigmaCompactUniformUltrafilterOmegaOne := {core p}ᶜ
      have hUo : IsOpen U := Or.inr ⟨Filter.mem_of_superset hA fun q hq ↦ Or.inr ⟨q, hq, rfl⟩,
        fun k hk ↦ by rcases hk with h | ⟨_, _, h⟩ <;> cases h⟩
      have hVo : IsOpen V := isClosed_singleton.isOpen_compl
      have hcov : P ⊆ U ∪ V := fun u _ ↦ by
        by_cases hup : u = core p
        · exact Or.inl (hup ▸ mem_insert _ _)
        · exact Or.inr hup
      obtain ⟨u, huP, huU, hup⟩ := hP U V hUo hVo hcov ⟨core p, hpP, mem_insert _ _⟩ ⟨w, hwP, hwp⟩
      rcases huU with rfl | ⟨q, hqPc, rfl⟩
      · exact hup rfl
      · exact hqPc huP
    · push Not at hcore
      cases x with
      | core p => exact (hcore p hxP).elim
      | tip k =>
        let U : Set SigmaCompactUniformUltrafilterOmegaOne := insert (tip k) (range core)
        let V : Set SigmaCompactUniformUltrafilterOmegaOne := {tip k}ᶜ
        have hUo : IsOpen U := Or.inr ⟨Filter.mem_of_superset Filter.univ_mem
          fun q _ ↦ Or.inr ⟨q, rfl⟩, fun j _ ↦ by
            have : {α : OmegaOne | core (α, j) ∉ U} = ∅ := by
              ext α
              simp only [U, mem_ofPred_eq, mem_empty_iff_false, iff_false, not_not]
              exact Or.inr ⟨(α, j), rfl⟩
            rw [this]; exact finite_empty⟩
        have hVo : IsOpen V := isClosed_singleton.isOpen_compl
        have hcov : P ⊆ U ∪ V := fun u _ ↦ by
          by_cases huk : u = tip k
          · exact Or.inl (huk ▸ mem_insert _ _)
          · exact Or.inr huk
        obtain ⟨u, huP, huU, huk⟩ :=
          hP U V hUo hVo hcov ⟨tip k, hxP, mem_insert _ _⟩ ⟨y, hyP, hxy.symm⟩
        rcases huU with rfl | ⟨q, rfl⟩
        · exact huk rfl
        · exact hcore q huP
  obtain ⟨p, hpS, hpT⟩ :=
    Filter.nonempty_of_mem (Filter.inter_mem (hmem hS hnot.1) (hmem hT hnot.2))
  exact disjoint_left.mp hdisj hpS hpT

theorem not_hasCountableDispersionSet :
    ¬HasCountableDispersionSet SigmaCompactUniformUltrafilterOmegaOne := by
  rintro ⟨D, hDcnt, hDtd⟩
  have hDc : core ⁻¹' Dᶜ ∈ (F : Filter UniformUltrafilterOmegaOne) :=
    UniformUltrafilterOmegaOne.mem_ultra_of_countable_compl
      (by simpa [preimage_compl] using hDcnt.preimage core_injective)
  have hpc : IsPreconnected (range core \ D) := by
    intro U V hUo hVo _ ⟨_, _, hxU⟩ ⟨_, _, hyV⟩
    rcases hUo with rfl | ⟨hU, _⟩
    · exact hxU.elim
    · rcases hVo with rfl | ⟨hV, _⟩
      · exact hyV.elim
      · obtain ⟨p, ⟨hpU, hpV⟩, hpDc⟩ :=
          Filter.nonempty_of_mem (Filter.inter_mem (Filter.inter_mem hU hV) hDc)
        exact ⟨core p, ⟨⟨p, rfl⟩, hpDc⟩, hpU, hpV⟩
  obtain ⟨p, hp⟩ := Filter.nonempty_of_mem hDc
  have hDc' : core ⁻¹' (insert (core p) D)ᶜ ∈ (F : Filter UniformUltrafilterOmegaOne) :=
    UniformUltrafilterOmegaOne.mem_ultra_of_countable_compl
      (by simpa [preimage_compl] using (hDcnt.insert (core p)).preimage core_injective)
  obtain ⟨q, hq⟩ := Filter.nonempty_of_mem hDc'
  have hss := hDtd (range core \ D) (fun _ hx ↦ hx.2) hpc
  exact hq (Or.inl (hss ⟨⟨p, rfl⟩, hp⟩ ⟨⟨q, rfl⟩, fun h ↦ hq (Or.inr h)⟩).symm)

theorem not_hasDispersionPoint : ¬HasDispersionPoint SigmaCompactUniformUltrafilterOmegaOne := by
  rintro ⟨p, hp⟩; exact not_hasCountableDispersionSet ⟨{p}, countable_singleton p, hp⟩

theorem sigmaCompactSpace : SigmaCompactSpace SigmaCompactUniformUltrafilterOmegaOne := by
  refine ⟨fun k ↦ insert (tip k) (range fun α : OmegaOne ↦ core (α, k)), fun k ↦ ?_, ?_⟩
  · refine isCompact_iff_finite_subcover.mpr fun {ι} U hUo hcov ↦ ?_
    obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hcov (mem_insert (tip k) _))
    rcases hUo i₀ with hEmpty | ⟨_, hfin⟩
    · exact (hEmpty ▸ hi₀).elim
    · have hmiss : {α : OmegaOne | core (α, k) ∉ U i₀}.Finite := hfin k hi₀
      classical
      have hch : ∀ α ∈ {α : OmegaOne | core (α, k) ∉ U i₀}, ∃ i : ι, core (α, k) ∈ U i :=
        fun α _ ↦ mem_iUnion.mp (hcov (Or.inr ⟨α, rfl⟩))
      choose f hf using hch
      refine ⟨insert i₀ (hmiss.toFinset.image fun α ↦
        if hα : core (α, k) ∉ U i₀ then f α hα else i₀), ?_⟩
      rintro x (rfl | ⟨α, rfl⟩)
      · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hi₀⟩
      · by_cases hα : core (α, k) ∈ U i₀
        · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hα⟩
        · refine mem_iUnion₂.mpr ⟨f α hα, Finset.mem_insert_of_mem ?_, hf α hα⟩
          exact Finset.mem_image.mpr ⟨α, hmiss.mem_toFinset.mpr hα, by simp [hα]⟩
  · ext x
    simp only [mem_iUnion, mem_insert_iff, mem_range, mem_univ, iff_true]
    cases x with
    | tip k => exact ⟨k, Or.inl rfl⟩
    | core p => exact ⟨p.2, Or.inr ⟨p.1, rfl⟩⟩

theorem not_compactSpace : ¬CompactSpace SigmaCompactUniformUltrafilterOmegaOne := by
  intro hc
  let U : ℕ → Set SigmaCompactUniformUltrafilterOmegaOne := fun k ↦ insert (tip k) (range core)
  have hUo : ∀ k, IsOpen (U k) := fun k ↦ Or.inr ⟨Filter.mem_of_superset Filter.univ_mem
    fun q _ ↦ Or.inr ⟨q, rfl⟩, fun j _ ↦ by
      have : {α : OmegaOne | core (α, j) ∉ U k} = ∅ := by
        ext α
        simp only [U, mem_ofPred_eq, mem_empty_iff_false, iff_false, not_not]
        exact Or.inr ⟨(α, j), rfl⟩
      rw [this]; exact finite_empty⟩
  have hcov : Set.univ ⊆ ⋃ k : ℕ, U k := fun x _ ↦ by
    cases x with
    | tip k => exact mem_iUnion.mpr ⟨k, Or.inl rfl⟩
    | core p => exact mem_iUnion.mpr ⟨0, Or.inr ⟨p, rfl⟩⟩
  obtain ⟨t, ht⟩ := hc.isCompact_univ.elim_finite_subcover U hUo hcov
  let N : ℕ := t.sup id + 1
  have hN : N ∉ t := fun h ↦ by
    have := Finset.le_sup (f := id) h; dsimp [id] at this; omega
  have hmem := ht (mem_univ (tip N))
  simp only [mem_iUnion, exists_prop] at hmem
  obtain ⟨k, hkt, hkU⟩ := hmem
  rcases hkU with hEq | ⟨_, h⟩
  · exact hN (tip_injective hEq ▸ hkt)
  · cases h

theorem not_separableSpace : ¬SeparableSpace SigmaCompactUniformUltrafilterOmegaOne := by
  rintro ⟨D, hDcnt, hDdense⟩
  have hDc : core ⁻¹' Dᶜ ∈ (F : Filter UniformUltrafilterOmegaOne) :=
    UniformUltrafilterOmegaOne.mem_ultra_of_countable_compl
      (by simpa [preimage_compl] using hDcnt.preimage core_injective)
  have hUo : IsOpen (core '' (core ⁻¹' Dᶜ)) :=
    Or.inr ⟨Filter.mem_of_superset hDc fun p hp ↦ ⟨p, hp, rfl⟩, fun _ ⟨_, _, h⟩ ↦ by cases h⟩
  obtain ⟨p, hp⟩ := Filter.nonempty_of_mem hDc
  obtain ⟨_, hxD, ⟨q, hqDc, rfl⟩⟩ := hDdense.exists_mem_open hUo ⟨core p, p, hp, rfl⟩
  exact hqDc hxD

theorem not_baireSpace : ¬BaireSpace SigmaCompactUniformUltrafilterOmegaOne := by
  intro hb
  let D : ℕ → Set SigmaCompactUniformUltrafilterOmegaOne :=
    fun n ↦ core '' {x : UniformUltrafilterOmegaOne | n ≤ x.2}
  have hDo : ∀ n, IsOpen (D n) := fun n ↦
    Or.inr ⟨Filter.mem_of_superset (UniformUltrafilterOmegaOne.tail_mem_ultra n)
      fun p hp ↦ ⟨p, hp, rfl⟩, fun _ ⟨_, _, h⟩ ↦ by cases h⟩
  have hDd : ∀ n, Dense (D n) := fun n ↦ by
    rw [dense_iff_inter_open]
    intro U hUo ⟨x, hxU⟩
    rcases hUo with rfl | ⟨hU, _⟩
    · exact hxU.elim
    · obtain ⟨p, hpU, hpn⟩ :=
        Filter.nonempty_of_mem (Filter.inter_mem hU (UniformUltrafilterOmegaOne.tail_mem_ultra n))
      exact ⟨core p, hpU, p, hpn, rfl⟩
  have hdense := hb.baire_property D hDo hDd
  obtain ⟨z, hzI, -⟩ := hdense.exists_mem_open isOpen_univ ⟨tip 0, trivial⟩
  obtain ⟨p, -, rfl⟩ := mem_iInter.mp hzI 0
  obtain ⟨q, hq, hqp⟩ := mem_iInter.mp hzI (p.2 + 1)
  have heq := congrArg Prod.snd (core_injective hqp)
  dsimp at hq heq; omega

theorem not_homogeneousSpace : ¬HomogeneousSpace SigmaCompactUniformUltrafilterOmegaOne := by
  intro hhom
  obtain ⟨h, hh⟩ := hhom.out (core (⊥, 0)) (tip 0)
  let U : Set SigmaCompactUniformUltrafilterOmegaOne :=
    core '' {x : UniformUltrafilterOmegaOne | 1 ≤ x.2} ∪ {core (⊥, 0)}
  have hUo : IsOpen U :=
    Or.inr ⟨Filter.mem_of_superset (UniformUltrafilterOmegaOne.tail_mem_ultra 1)
    fun p hp ↦ Or.inl ⟨p, hp, rfl⟩, fun _ hk ↦ by rcases hk with ⟨_, _, h⟩ | h <;> cases h⟩
  have hVo : IsOpen (h '' U) := h.isOpenMap _ hUo
  have h0V : tip 0 ∈ h '' U := ⟨core (⊥, 0), Or.inr rfl, hh⟩
  -- Every point of `range core` has an open neighborhood whose complement is uncountable;
  -- Wait: here `h '' U` misses only finitely many `core (α, 0)`! So `core (α, 0) ∈ h '' U` for
  -- uncountably many `α`, yet `U` meets `range (fun α ↦ core (α, 0))` in only 1 point — no, `h`
  -- can map `core (α, 1)` to `core (α, 0)`! Instead use `K = insert (tip 0) {core (α, 0)}`:
  -- `tip 0` belongs to an uncountable compact set? No, even simpler: in `X`, `range core` is
  -- open and `range tip` is closed discrete; does `core (⊥, 0)` have a neighborhood whose
  -- intersection with EVERY compact set is finite? No!
  -- Actually, EVERY open neighborhood of `tip 0` contains all but finitely many `core (α, 0)`!
  -- Wait: we can just use that `tip 0` is a cluster point of `{core (α, 0) | α}` while NO
  -- `core p` is? No, `core p` might not be, let's check: `{core (α, 0) | α}` is CLOSED in
  -- `range core` (its complement in `range core` is `{x | 1 ≤ x.2} ∈ F`, which is open!), and
  -- its closure in `X` is `{core (α, 0) | α} ∪ {tip 0}` (1 extra point!).
  -- Better: `{tip k | k : ℕ}`? No, even simpler: `tip 0` has NO open neighborhood `W` such that
  -- every compact subset of `W` is finite? Wait: if `W` is open containing `tip 0`, then
  -- `insert (tip 0) (W ∩ {core (α, 0)})` IS an uncountable compact subset of `W`!
  -- Whereas `range core` is an open neighborhood of `core (⊥, 0)` in which EVERY compact subset
  -- is FINITE!!
  -- YES!! CHECK THAT:
  -- 1. In `range core`, every compact subset `K ⊆ range core` is FINITE (same proof: any
  --    countably infinite subset `E ⊆ K` has `(range core \ E) ∪ {e_n}` open, covering `K`!).
  -- 2. Every open neighborhood `V` of `tip 0` contains `insert (tip 0) {core (α, 0) | core (α, 0)
  --    which is UNCOUNTABLE and COMPACT!
  -- Therefore NO homeomorphism can map `core (⊥, 0)` to `tip 0`!!
  have hcomp_core_fin : ∀ K : Set SigmaCompactUniformUltrafilterOmegaOne,
      IsCompact K → K ⊆ range core → K.Finite := by
    intro K hK hKsub
    by_contra hinf
    have hKinf : K.Infinite := hinf
    have : Infinite K := hKinf.to_subtype
    let e : ℕ → SigmaCompactUniformUltrafilterOmegaOne := fun n ↦ (Infinite.natEmbedding K n).val
    have he_inj : Function.Injective e := fun _ _ h ↦
      (Infinite.natEmbedding K).injective (Subtype.ext h)
    have heK : ∀ n, e n ∈ K := fun n ↦ (Infinite.natEmbedding K n).property
    let W : ℕ → Set SigmaCompactUniformUltrafilterOmegaOne :=
      fun n ↦ (range core \ range e) ∪ {e n}
    have hWo : ∀ n, IsOpen (W n) := fun n ↦ by
      have hcnt : (core ⁻¹' range e).Countable := (countable_range e).preimage core_injective
      have hmem : core ⁻¹' W n ∈ (F : Filter UniformUltrafilterOmegaOne) :=
        Filter.mem_of_superset (UniformUltrafilterOmegaOne.mem_ultra_of_countable_compl
          (by rw [compl_compl]; exact hcnt)) fun p hp ↦ Or.inl ⟨⟨p, rfl⟩, hp⟩
      exact Or.inr ⟨hmem, fun k hk ↦ by
        rcases hk with ⟨⟨_, h⟩, _⟩ | h
        · cases h
        · obtain ⟨_, h'⟩ := hKsub (heK n); exact (h'.trans h.symm |> fun h'' ↦ by cases h'')⟩
    have hcov : K ⊆ ⋃ n : ℕ, W n := fun x hxK ↦ by
      by_cases hx : x ∈ range e
      · obtain ⟨n, rfl⟩ := hx; exact mem_iUnion.mpr ⟨n, Or.inr rfl⟩
      · exact mem_iUnion.mpr ⟨0, Or.inl ⟨hKsub hxK, hx⟩⟩
    obtain ⟨t, ht⟩ := hK.elim_finite_subcover W hWo hcov
    let N : ℕ := t.sup id + 1
    have hN : N ∉ t := fun h ↦ by
      have := Finset.le_sup (f := id) h; dsimp [id] at this; omega
    obtain ⟨n, hnt, hnW⟩ := by
      have := ht (heK N); simp only [mem_iUnion, exists_prop] at this; exact this
    rcases hnW with ⟨_, hnot⟩ | heq
    · exact hnot (mem_range_self N)
    · exact hN (he_inj heq ▸ hnt)
  -- Now `V = h '' range core` is an open neighborhood of `tip 0`.
  have hrco : IsOpen (range core) := Or.inr ⟨Filter.mem_of_superset Filter.univ_mem
    fun p _ ↦ ⟨p, rfl⟩, fun _ ⟨_, h⟩ ↦ by cases h⟩
  have hV'o : IsOpen (h '' range core) := h.isOpenMap _ hrco
  have h0V' : tip 0 ∈ h '' range core := ⟨core (⊥, 0), ⟨_, rfl⟩, hh⟩
  rcases hV'o with hEmpty | ⟨_, hfin0⟩
  · exact (hEmpty ▸ h0V').elim
  · let K : Set SigmaCompactUniformUltrafilterOmegaOne :=
      insert (tip 0) {x | ∃ α : OmegaOne, x = core (α, 0) ∧ core (α, 0) ∈ h '' range core}
    have hKsub : K ⊆ h '' range core := by
      rintro x (rfl | ⟨α, rfl, hmem⟩)
      · exact h0V'
      · exact hmem
    have hKcomp : IsCompact K := by
      refine isCompact_iff_finite_subcover.mpr fun {ι} W hWo hcov ↦ ?_
      obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hcov (mem_insert (tip 0) _))
      rcases hWo i₀ with hE | ⟨_, hfW⟩
      · exact (hE ▸ hi₀).elim
      · have hmiss : {α : OmegaOne | core (α, 0) ∈ K ∧ core (α, 0) ∉ W i₀}.Finite :=
          (hfW 0 hi₀).subset fun _ h ↦ h.2
        classical
        have hch : ∀ α ∈ {α : OmegaOne | core (α, 0) ∈ K ∧ core (α, 0) ∉ W i₀},
            ∃ i : ι, core (α, 0) ∈ W i := fun α hα ↦ mem_iUnion.mp (hcov hα.1)
        choose f hf using hch
        refine ⟨insert i₀ (hmiss.toFinset.image fun α ↦
          if hα : core (α, 0) ∈ K ∧ core (α, 0) ∉ W i₀ then f α hα else i₀), ?_⟩
        rintro x (rfl | ⟨α, rfl, hmem⟩)
        · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hi₀⟩
        · by_cases hα : core (α, 0) ∈ W i₀
          · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hα⟩
          · have hαK : core (α, 0) ∈ K := Or.inr ⟨α, rfl, hmem⟩
            refine mem_iUnion₂.mpr ⟨f α ⟨hαK, hα⟩, Finset.mem_insert_of_mem ?_, hf α ⟨hαK, hα⟩⟩
            exact Finset.mem_image.mpr ⟨α, hmiss.mem_toFinset.mpr ⟨hαK, hα⟩, by simp [hαK, hα]⟩
    have hKfin : K.Finite := by
      have hpre_comp : IsCompact (h.symm '' K) := hKcomp.image h.symm.continuous
      have hpre_sub : h.symm '' K ⊆ range core := by
        rintro _ ⟨x, hxK, rfl⟩
        obtain ⟨y, hy, rfl⟩ := hKsub hxK
        simpa using hy
      have hpre_fin := hcomp_core_fin _ hpre_comp hpre_sub
      have heq : K = h '' (h.symm '' K) := by ext x; simp
      rw [heq]; exact hpre_fin.image h
    have hgood_fin : {α : OmegaOne | core (α, 0) ∈ h '' range core}.Finite := by
      have hinj : Function.Injective (fun α : OmegaOne ↦ core (α, 0)) :=
        fun _ _ h ↦ congrArg Prod.fst (core_injective h)
      refine (hKfin.subset (fun x hx ↦ Or.inr hx)).preimage hinj.injOn |>.subset ?_
      intro α hα; exact ⟨α, rfl, hα⟩
    have huniv_fin : (Set.univ : Set OmegaOne).Finite := by
      have hsub : (Set.univ : Set OmegaOne) ⊆
          {α : OmegaOne | core (α, 0) ∈ h '' range core} ∪
          {α : OmegaOne | core (α, 0) ∉ h '' range core} := fun α _ ↦ em _
      exact (hgood_fin.union (hfin0 0 h0V')).subset hsub
    exact not_countable_omegaOne (Set.countable_univ_iff.mp huniv_fin.countable)

end SigmaCompactUniformUltrafilterOmegaOne

/-! ### 4. `NonHomogeneousUniformUltrafilterOmegaOne` -/

/-- `(ω₁ × ℕ) ⊔ {∞}` where `∞`-neighbourhoods are cofinite on `ω₁ × {0}` (and unconstrained on
`ω₁ × {1}`). -/
inductive NonHomogeneousUniformUltrafilterOmegaOne : Type
  | core (x : UniformUltrafilterOmegaOne)
  | infty

namespace NonHomogeneousUniformUltrafilterOmegaOne

/-- The uniform ultrafilter on `ω₁ × ℕ`. -/
abbrev F : Ultrafilter UniformUltrafilterOmegaOne := UniformUltrafilterOmegaOne.ultra

theorem core_injective : Function.Injective core := fun _ _ h ↦ by cases h; rfl

instance instTopologicalSpace : TopologicalSpace NonHomogeneousUniformUltrafilterOmegaOne where
  IsOpen U :=
    U = ∅ ∨ (core ⁻¹' U ∈ (F : Filter UniformUltrafilterOmegaOne) ∧
      (infty ∈ U → {α : OmegaOne | core (α, 0) ∉ U}.Finite))
  isOpen_univ := Or.inr ⟨Filter.univ_mem, fun _ ↦ by simp⟩
  isOpen_inter U₁ U₂ h₁ h₂ := by
    by_cases hemp : U₁ ∩ U₂ = ∅
    · exact Or.inl hemp
    · rcases h₁ with rfl | ⟨hu₁, hf₁⟩
      · simp at hemp
      · rcases h₂ with rfl | ⟨hu₂, hf₂⟩
        · simp at hemp
        · refine Or.inr ⟨Filter.inter_mem hu₁ hu₂, fun hinf ↦ ?_⟩
          have hsub : {α : OmegaOne | core (α, 0) ∉ U₁ ∩ U₂} ⊆
              {α : OmegaOne | core (α, 0) ∉ U₁} ∪ {α : OmegaOne | core (α, 0) ∉ U₂} :=
            fun α hα ↦ by
              by_cases h1 : core (α, 0) ∈ U₁
              · exact Or.inr fun h2 ↦ hα ⟨h1, h2⟩
              · exact Or.inl h1
          exact ((hf₁ hinf.1).union (hf₂ hinf.2)).subset hsub
  isOpen_sUnion S hS := by
    by_cases hemp : ⋃₀ S = ∅
    · exact Or.inl hemp
    · obtain ⟨x, U, hUS, hxU⟩ := ne_empty_iff_nonempty.mp hemp
      rcases hS U hUS with rfl | ⟨huU, _⟩
      · exact hxU.elim
      · refine Or.inr ⟨Filter.mem_of_superset huU fun y hy ↦ ⟨U, hUS, hy⟩,
          fun ⟨V, hVS, hinfV⟩ ↦ ?_⟩
        rcases hS V hVS with rfl | ⟨_, hfV⟩
        · exact hinfV.elim
        · exact (hfV hinfV).subset fun α hα hαV ↦ hα ⟨V, hVS, hαV⟩

instance : Nonempty NonHomogeneousUniformUltrafilterOmegaOne := ⟨infty⟩
instance nontrivial : Nontrivial NonHomogeneousUniformUltrafilterOmegaOne :=
  ⟨⟨core (⊥, 0), infty, fun h ↦ by cases h⟩⟩

instance t1Space : T1Space NonHomogeneousUniformUltrafilterOmegaOne := by
  refine ⟨fun x ↦ isOpen_compl_iff.mp ?_⟩
  cases x with
  | infty =>
    refine Or.inr ⟨Filter.mem_of_superset Filter.univ_mem (fun _ _ h ↦ by cases h),
      fun h ↦ (h rfl).elim⟩
  | core p =>
    have hpre : core ⁻¹' ({core p}ᶜ : Set NonHomogeneousUniformUltrafilterOmegaOne) = {p}ᶜ := by
      ext q; simp
    refine Or.inr ⟨hpre ▸ UniformUltrafilterOmegaOne.mem_ultra_of_countable_compl
      (by rw [compl_compl]; exact countable_singleton p), fun _ ↦ ?_⟩
    exact (finite_singleton p.1).subset fun α hα ↦ by
      simp only [mem_ofPred_eq, mem_compl_iff, mem_singleton_iff, not_not] at hα
      exact congrArg Prod.fst (core_injective hα)

instance preirreducibleSpace : PreirreducibleSpace NonHomogeneousUniformUltrafilterOmegaOne := by
  refine ⟨fun U V hUo hVo ⟨_, _, hxU⟩ ⟨_, _, hyV⟩ ↦ ?_⟩
  rcases hUo with rfl | ⟨hU, _⟩
  · exact hxU.elim
  · rcases hVo with rfl | ⟨hV, _⟩
    · exact hyV.elim
    · obtain ⟨p, hpU, hpV⟩ := Filter.nonempty_of_mem (Filter.inter_mem hU hV)
      exact ⟨core p, trivial, hpU, hpV⟩

theorem locallyConnectedSpace : LocallyConnectedSpace NonHomogeneousUniformUltrafilterOmegaOne :=
  locallyConnectedSpace_of_preirreducible

theorem not_t2Space : ¬T2Space NonHomogeneousUniformUltrafilterOmegaOne :=
  not_t2Space_of_preirreducible

theorem biconnectedSpace : BiconnectedSpace NonHomogeneousUniformUltrafilterOmegaOne := by
  refine ⟨fun S T hS hT hdisj _ ↦ ?_⟩
  by_contra hnot; push Not at hnot
  have hmem {P : Set NonHomogeneousUniformUltrafilterOmegaOne} (hP : IsPreconnected P)
      (hPn : P.Nontrivial) : core ⁻¹' P ∈ (F : Filter UniformUltrafilterOmegaOne) := by
    by_contra hnotmem
    have hA : core ⁻¹' Pᶜ ∈ (F : Filter UniformUltrafilterOmegaOne) :=
      (Ultrafilter.mem_or_compl_mem F (core ⁻¹' P)).resolve_left hnotmem
    have hPn' := hPn
    obtain ⟨x, hxP, y, hyP, hxy⟩ := hPn
    have hex : ∃ z ∈ P, z ≠ infty := by
      by_cases hxi : x = infty
      · exact ⟨y, hyP, fun hyi ↦ hxy (hxi.trans hyi.symm)⟩
      · exact ⟨x, hxP, hxi⟩
    obtain ⟨z, hzP, hzi⟩ := hex
    obtain ⟨w, hwP, hwz⟩ := Set.Nontrivial.exists_ne hPn' z
    let U : Set NonHomogeneousUniformUltrafilterOmegaOne := insert z (core '' (core ⁻¹' Pᶜ))
    let V : Set NonHomogeneousUniformUltrafilterOmegaOne := {z}ᶜ
    have hUo : IsOpen U := Or.inr ⟨Filter.mem_of_superset hA fun p hp ↦ Or.inr ⟨p, hp, rfl⟩,
      fun hinf ↦ match hinf with | Or.inl h => (hzi h.symm).elim | Or.inr ⟨_, _, h⟩ => by cases h⟩
    have hVo : IsOpen V := isClosed_singleton.isOpen_compl
    have hcov : P ⊆ U ∪ V := fun u _ ↦ by
      by_cases huz : u = z
      · exact Or.inl (huz ▸ mem_insert z _)
      · exact Or.inr huz
    obtain ⟨u, huP, huU, huz⟩ := hP U V hUo hVo hcov ⟨z, hzP, mem_insert z _⟩ ⟨w, hwP, hwz⟩
    rcases huU with rfl | ⟨p, hpPc, rfl⟩
    · exact huz rfl
    · exact hpPc huP
  obtain ⟨p, hpS, hpT⟩ :=
    Filter.nonempty_of_mem (Filter.inter_mem (hmem hS hnot.1) (hmem hT hnot.2))
  exact disjoint_left.mp hdisj hpS hpT

theorem not_hasCountableDispersionSet :
    ¬HasCountableDispersionSet NonHomogeneousUniformUltrafilterOmegaOne := by
  rintro ⟨D, hDcnt, hDtd⟩
  have hDc : core ⁻¹' Dᶜ ∈ (F : Filter UniformUltrafilterOmegaOne) :=
    UniformUltrafilterOmegaOne.mem_ultra_of_countable_compl
      (by simpa [preimage_compl] using hDcnt.preimage core_injective)
  have hpc : IsPreconnected (range core \ D) := by
    intro U V hUo hVo _ ⟨_, _, hxU⟩ ⟨_, _, hyV⟩
    rcases hUo with rfl | ⟨hU, _⟩
    · exact hxU.elim
    · rcases hVo with rfl | ⟨hV, _⟩
      · exact hyV.elim
      · obtain ⟨p, ⟨hpU, hpV⟩, hpDc⟩ :=
          Filter.nonempty_of_mem (Filter.inter_mem (Filter.inter_mem hU hV) hDc)
        exact ⟨core p, ⟨⟨p, rfl⟩, hpDc⟩, hpU, hpV⟩
  obtain ⟨p, hp⟩ := Filter.nonempty_of_mem hDc
  have hDc' : core ⁻¹' (insert (core p) D)ᶜ ∈ (F : Filter UniformUltrafilterOmegaOne) :=
    UniformUltrafilterOmegaOne.mem_ultra_of_countable_compl
      (by simpa [preimage_compl] using (hDcnt.insert (core p)).preimage core_injective)
  obtain ⟨q, hq⟩ := Filter.nonempty_of_mem hDc'
  have hss := hDtd (range core \ D) (fun _ hx ↦ hx.2) hpc
  exact hq (Or.inl (hss ⟨⟨p, rfl⟩, hp⟩ ⟨⟨q, rfl⟩, fun h ↦ hq (Or.inr h)⟩).symm)

theorem not_hasDispersionPoint : ¬HasDispersionPoint NonHomogeneousUniformUltrafilterOmegaOne := by
  rintro ⟨p, hp⟩; exact not_hasCountableDispersionSet ⟨{p}, countable_singleton p, hp⟩

theorem not_lindelofSpace : ¬LindelofSpace NonHomogeneousUniformUltrafilterOmegaOne := by
  intro hl
  let U : OmegaOne → Set NonHomogeneousUniformUltrafilterOmegaOne := fun α ↦
    insert (core (α, 1)) (insert infty (core '' {x : UniformUltrafilterOmegaOne | x.2 ≠ 1}))
  have hUo : ∀ α, IsOpen (U α) := fun α ↦ by
    have hcore : core ⁻¹' U α ∈ (F : Filter UniformUltrafilterOmegaOne) :=
      Filter.mem_of_superset (UniformUltrafilterOmegaOne.tail_mem_ultra 2) fun p hp ↦
        Or.inr (Or.inr ⟨p, show p.2 ≠ 1 by simp only [mem_ofPred_eq] at hp; omega, rfl⟩)
    refine Or.inr ⟨hcore, fun _ ↦ ?_⟩
    have : {β : OmegaOne | core (β, 0) ∉ U α} = ∅ := by
      ext β
      simp only [U, mem_ofPred_eq, mem_empty_iff_false, iff_false, not_not]
      exact Or.inr (Or.inr ⟨(β, 0), show (0 : ℕ) ≠ 1 by decide, rfl⟩)
    rw [this]; exact finite_empty
  have hcov : Set.univ ⊆ ⋃ α : OmegaOne, U α := fun x _ ↦ by
    cases x with
    | infty => exact mem_iUnion.mpr ⟨⊥, Or.inr (Or.inl rfl)⟩
    | core p =>
      by_cases h1 : p.2 = 1
      · exact mem_iUnion.mpr ⟨p.1, Or.inl (by cases p; dsimp at h1; subst h1; rfl)⟩
      · exact mem_iUnion.mpr ⟨⊥, Or.inr (Or.inr ⟨p, h1, rfl⟩)⟩
  obtain ⟨t, htcnt, htcov⟩ := hl.isLindelof_univ.elim_countable_subcover U hUo hcov
  have huniv : t = Set.univ := by
    ext α; simp only [mem_univ, iff_true]
    have hmem := htcov (mem_univ (core (α, 1)))
    simp only [mem_iUnion, exists_prop] at hmem
    obtain ⟨β, hβt, hαβ⟩ := hmem
    rcases hαβ with hEq | hInf | ⟨p, hp, hpeq⟩
    · have heq : α = β := congrArg Prod.fst (core_injective hEq)
      exact heq ▸ hβt
    · cases hInf
    · exact (hp (show p.2 = 1 from congrArg Prod.snd (core_injective hpeq))).elim
  exact not_countable_omegaOne (Set.countable_univ_iff.mp (huniv ▸ htcnt))

theorem not_separableSpace : ¬SeparableSpace NonHomogeneousUniformUltrafilterOmegaOne := by
  rintro ⟨D, hDcnt, hDdense⟩
  have hDc : core ⁻¹' Dᶜ ∈ (F : Filter UniformUltrafilterOmegaOne) :=
    UniformUltrafilterOmegaOne.mem_ultra_of_countable_compl
      (by simpa [preimage_compl] using hDcnt.preimage core_injective)
  have hUo : IsOpen (core '' (core ⁻¹' Dᶜ)) :=
    Or.inr ⟨Filter.mem_of_superset hDc fun p hp ↦ ⟨p, hp, rfl⟩, fun ⟨_, _, h⟩ ↦ by cases h⟩
  obtain ⟨p, hp⟩ := Filter.nonempty_of_mem hDc
  obtain ⟨_, hxD, ⟨q, hqDc, rfl⟩⟩ := hDdense.exists_mem_open hUo ⟨core p, p, hp, rfl⟩
  exact hqDc hxD

theorem not_baireSpace : ¬BaireSpace NonHomogeneousUniformUltrafilterOmegaOne := by
  intro hb
  let D : ℕ → Set NonHomogeneousUniformUltrafilterOmegaOne :=
    fun n ↦ core '' {x : UniformUltrafilterOmegaOne | n ≤ x.2}
  have hDo : ∀ n, IsOpen (D n) := fun n ↦
    Or.inr ⟨Filter.mem_of_superset (UniformUltrafilterOmegaOne.tail_mem_ultra n)
      fun p hp ↦ ⟨p, hp, rfl⟩, fun ⟨_, _, h⟩ ↦ by cases h⟩
  have hDd : ∀ n, Dense (D n) := fun n ↦ by
    rw [dense_iff_inter_open]
    intro U hUo ⟨x, hxU⟩
    rcases hUo with rfl | ⟨hU, _⟩
    · exact hxU.elim
    · obtain ⟨p, hpU, hpn⟩ :=
        Filter.nonempty_of_mem (Filter.inter_mem hU (UniformUltrafilterOmegaOne.tail_mem_ultra n))
      exact ⟨core p, hpU, p, hpn, rfl⟩
  have hdense := hb.baire_property D hDo hDd
  obtain ⟨z, hzI, -⟩ := hdense.exists_mem_open isOpen_univ ⟨infty, trivial⟩
  obtain ⟨p, -, rfl⟩ := mem_iInter.mp hzI 0
  obtain ⟨q, hq, hqp⟩ := mem_iInter.mp hzI (p.2 + 1)
  have heq := congrArg Prod.snd (core_injective hqp)
  dsimp at hq heq; omega

theorem not_homogeneousSpace : ¬HomogeneousSpace NonHomogeneousUniformUltrafilterOmegaOne := by
  intro hhom
  obtain ⟨h, hh⟩ := hhom.out (core (⊥, 0)) infty
  -- Every compact subset of `range core` is finite, whereas every open neighborhood of `infty`
  -- contains an uncountable compact subset `insert infty (V ∩ {core (α, 0)})`.
  have hcomp_core_fin : ∀ K : Set NonHomogeneousUniformUltrafilterOmegaOne,
      IsCompact K → K ⊆ range core → K.Finite := by
    intro K hK hKsub
    by_contra hinf
    have hKinf : K.Infinite := hinf
    have : Infinite K := hKinf.to_subtype
    let e : ℕ → NonHomogeneousUniformUltrafilterOmegaOne := fun n ↦ (Infinite.natEmbedding K n).val
    have he_inj : Function.Injective e := fun _ _ h ↦
      (Infinite.natEmbedding K).injective (Subtype.ext h)
    have heK : ∀ n, e n ∈ K := fun n ↦ (Infinite.natEmbedding K n).property
    let W : ℕ → Set NonHomogeneousUniformUltrafilterOmegaOne :=
      fun n ↦ (range core \ range e) ∪ {e n}
    have hWo : ∀ n, IsOpen (W n) := fun n ↦ by
      have hcnt : (core ⁻¹' range e).Countable := (countable_range e).preimage core_injective
      have hmem : core ⁻¹' W n ∈ (F : Filter UniformUltrafilterOmegaOne) :=
        Filter.mem_of_superset (UniformUltrafilterOmegaOne.mem_ultra_of_countable_compl
          (by rw [compl_compl]; exact hcnt)) fun p hp ↦ Or.inl ⟨⟨p, rfl⟩, hp⟩
      exact Or.inr ⟨hmem, fun hinf ↦ by
        rcases hinf with ⟨⟨_, h⟩, _⟩ | h
        · cases h
        · obtain ⟨_, h'⟩ := hKsub (heK n); exact (h'.trans h.symm |> fun h'' ↦ by cases h'')⟩
    have hcov : K ⊆ ⋃ n : ℕ, W n := fun x hxK ↦ by
      by_cases hx : x ∈ range e
      · obtain ⟨n, rfl⟩ := hx; exact mem_iUnion.mpr ⟨n, Or.inr rfl⟩
      · exact mem_iUnion.mpr ⟨0, Or.inl ⟨hKsub hxK, hx⟩⟩
    obtain ⟨t, ht⟩ := hK.elim_finite_subcover W hWo hcov
    let N : ℕ := t.sup id + 1
    have hN : N ∉ t := fun h ↦ by
      have := Finset.le_sup (f := id) h; dsimp [id] at this; omega
    obtain ⟨n, hnt, hnW⟩ := by
      have := ht (heK N); simp only [mem_iUnion, exists_prop] at this; exact this
    rcases hnW with ⟨_, hnot⟩ | heq
    · exact hnot (mem_range_self N)
    · exact hN (he_inj heq ▸ hnt)
  have hrco : IsOpen (range core) := Or.inr ⟨Filter.mem_of_superset Filter.univ_mem
    fun p _ ↦ ⟨p, rfl⟩, fun ⟨_, h⟩ ↦ by cases h⟩
  have hVo : IsOpen (h '' range core) := h.isOpenMap _ hrco
  have hinfV : infty ∈ h '' range core := ⟨core (⊥, 0), ⟨_, rfl⟩, hh⟩
  rcases hVo with hEmpty | ⟨_, hfin0⟩
  · exact (hEmpty ▸ hinfV).elim
  · let K : Set NonHomogeneousUniformUltrafilterOmegaOne :=
      insert infty {x | ∃ α : OmegaOne, x = core (α, 0) ∧ core (α, 0) ∈ h '' range core}
    have hKsub : K ⊆ h '' range core := by
      rintro x (rfl | ⟨α, rfl, hmem⟩)
      · exact hinfV
      · exact hmem
    have hKcomp : IsCompact K := by
      refine isCompact_iff_finite_subcover.mpr fun {ι} W hWo hcov ↦ ?_
      obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hcov (mem_insert infty _))
      rcases hWo i₀ with hE | ⟨_, hfW⟩
      · exact (hE ▸ hi₀).elim
      · have hmiss : {α : OmegaOne | core (α, 0) ∈ K ∧ core (α, 0) ∉ W i₀}.Finite :=
          (hfW hi₀).subset fun _ h ↦ h.2
        classical
        have hch : ∀ α ∈ {α : OmegaOne | core (α, 0) ∈ K ∧ core (α, 0) ∉ W i₀},
            ∃ i : ι, core (α, 0) ∈ W i := fun α hα ↦ mem_iUnion.mp (hcov hα.1)
        choose f hf using hch
        refine ⟨insert i₀ (hmiss.toFinset.image fun α ↦
          if hα : core (α, 0) ∈ K ∧ core (α, 0) ∉ W i₀ then f α hα else i₀), ?_⟩
        rintro x (rfl | ⟨α, rfl, hmem⟩)
        · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hi₀⟩
        · by_cases hα : core (α, 0) ∈ W i₀
          · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hα⟩
          · have hαK : core (α, 0) ∈ K := Or.inr ⟨α, rfl, hmem⟩
            refine mem_iUnion₂.mpr ⟨f α ⟨hαK, hα⟩, Finset.mem_insert_of_mem ?_, hf α ⟨hαK, hα⟩⟩
            exact Finset.mem_image.mpr ⟨α, hmiss.mem_toFinset.mpr ⟨hαK, hα⟩, by simp [hαK, hα]⟩
    have hKfin : K.Finite := by
      have hpre_comp : IsCompact (h.symm '' K) := hKcomp.image h.symm.continuous
      have hpre_sub : h.symm '' K ⊆ range core := by
        rintro _ ⟨x, hxK, rfl⟩
        obtain ⟨y, hy, rfl⟩ := hKsub hxK
        simpa using hy
      have hpre_fin := hcomp_core_fin _ hpre_comp hpre_sub
      have heq : K = h '' (h.symm '' K) := by ext x; simp
      rw [heq]; exact hpre_fin.image h
    have hgood_fin : {α : OmegaOne | core (α, 0) ∈ h '' range core}.Finite := by
      have hinj : Function.Injective (fun α : OmegaOne ↦ core (α, 0)) :=
        fun _ _ h ↦ congrArg Prod.fst (core_injective h)
      refine (hKfin.subset (fun x hx ↦ Or.inr hx)).preimage hinj.injOn |>.subset ?_
      intro α hα; exact ⟨α, rfl, hα⟩
    have huniv_fin : (Set.univ : Set OmegaOne).Finite := by
      have hsub : (Set.univ : Set OmegaOne) ⊆
          {α : OmegaOne | core (α, 0) ∈ h '' range core} ∪
          {α : OmegaOne | core (α, 0) ∉ h '' range core} := fun α _ ↦ em _
      exact (hgood_fin.union (hfin0 hinfV)).subset hsub
    exact not_countable_omegaOne (Set.countable_univ_iff.mp huniv_fin.countable)

end NonHomogeneousUniformUltrafilterOmegaOne

/-! ### 5. `UltrafilterBaireExtension` -/

/-- `ℕ ⊔ (ℕ → ℕ)` with `hyperfilter ℕ` on `ℕ` and the product topology on `ℕ → ℕ`. -/
inductive UltrafilterBaireExtension : Type
  | nat (n : ℕ)
  | seq (f : ℕ → ℕ)

namespace UltrafilterBaireExtension

theorem nat_injective : Function.Injective nat := fun _ _ h ↦ by cases h; rfl
theorem seq_injective : Function.Injective seq := fun _ _ h ↦ by cases h; rfl

instance instTopologicalSpace : TopologicalSpace UltrafilterBaireExtension where
  IsOpen U :=
    U = ∅ ∨ (nat ⁻¹' U ∈ (hyperfilter ℕ : Filter ℕ) ∧ IsOpen (seq ⁻¹' U))
  isOpen_univ := Or.inr ⟨Filter.univ_mem, isOpen_univ⟩
  isOpen_inter U₁ U₂ h₁ h₂ := by
    by_cases hemp : U₁ ∩ U₂ = ∅
    · exact Or.inl hemp
    · rcases h₁ with rfl | ⟨hu₁, hs₁⟩
      · simp at hemp
      · rcases h₂ with rfl | ⟨hu₂, hs₂⟩
        · simp at hemp
        · exact Or.inr ⟨Filter.inter_mem hu₁ hu₂, hs₁.inter hs₂⟩
  isOpen_sUnion S hS := by
    by_cases hemp : ⋃₀ S = ∅
    · exact Or.inl hemp
    · obtain ⟨x, U, hUS, hxU⟩ := ne_empty_iff_nonempty.mp hemp
      rcases hS U hUS with rfl | ⟨huU, _⟩
      · exact hxU.elim
      · refine Or.inr ⟨Filter.mem_of_superset huU fun n hn ↦ ⟨U, hUS, hn⟩, ?_⟩
        rw [preimage_sUnion]
        refine isOpen_biUnion fun V hVS ↦ ?_
        rcases hS V hVS with rfl | ⟨_, hsV⟩
        · exact isOpen_empty
        · exact hsV

instance : Nonempty UltrafilterBaireExtension := ⟨nat 0⟩
instance nontrivial : Nontrivial UltrafilterBaireExtension :=
  ⟨⟨nat 0, nat 1, fun h ↦ by cases h⟩⟩

instance t1Space : T1Space UltrafilterBaireExtension := by
  refine ⟨fun x ↦ isOpen_compl_iff.mp ?_⟩
  cases x with
  | nat m =>
    have hnat : nat ⁻¹' ({nat m}ᶜ : Set UltrafilterBaireExtension) = {m}ᶜ := by ext n; simp
    have hseq : seq ⁻¹' ({nat m}ᶜ : Set UltrafilterBaireExtension) = Set.univ := by ext f; simp
    exact Or.inr ⟨hnat ▸ hyperfilter_le_cofinite (mem_cofinite.mpr (by simp)), hseq ▸ isOpen_univ⟩
  | seq f₀ =>
    have hnat : nat ⁻¹' ({seq f₀}ᶜ : Set UltrafilterBaireExtension) = Set.univ := by ext n; simp
    have hseq : seq ⁻¹' ({seq f₀}ᶜ : Set UltrafilterBaireExtension) = {f₀}ᶜ := by ext f; simp
    exact Or.inr ⟨hnat ▸ Filter.univ_mem, hseq ▸ isClosed_singleton.isOpen_compl⟩

instance preirreducibleSpace : PreirreducibleSpace UltrafilterBaireExtension := by
  refine ⟨fun U V hUo hVo ⟨_, _, hxU⟩ ⟨_, _, hyV⟩ ↦ ?_⟩
  rcases hUo with rfl | ⟨hU, _⟩
  · exact hxU.elim
  · rcases hVo with rfl | ⟨hV, _⟩
    · exact hyV.elim
    · obtain ⟨n, hnU, hnV⟩ := Filter.nonempty_of_mem (Filter.inter_mem hU hV)
      exact ⟨nat n, trivial, hnU, hnV⟩

theorem locallyConnectedSpace : LocallyConnectedSpace UltrafilterBaireExtension :=
  locallyConnectedSpace_of_preirreducible

theorem not_t2Space : ¬T2Space UltrafilterBaireExtension :=
  not_t2Space_of_preirreducible

theorem biconnectedSpace : BiconnectedSpace UltrafilterBaireExtension := by
  refine ⟨fun S T hS hT hdisj _ ↦ ?_⟩
  by_contra hnot; push Not at hnot
  have hmem {P : Set UltrafilterBaireExtension} (hP : IsPreconnected P) (hPn : P.Nontrivial) :
      nat ⁻¹' P ∈ (hyperfilter ℕ : Filter ℕ) := by
    by_contra hnotmem
    have hA : nat ⁻¹' Pᶜ ∈ (hyperfilter ℕ : Filter ℕ) :=
      (Ultrafilter.mem_or_compl_mem (hyperfilter ℕ) (nat ⁻¹' P)).resolve_left hnotmem
    by_cases hnat : ∃ n, nat n ∈ P
    · obtain ⟨n, hnP⟩ := hnat
      obtain ⟨w, hwP, hwn⟩ := Set.Nontrivial.exists_ne hPn (nat n)
      let U : Set UltrafilterBaireExtension := insert (nat n) (nat '' (nat ⁻¹' Pᶜ))
      let V : Set UltrafilterBaireExtension := {nat n}ᶜ
      have hUo : IsOpen U := Or.inr ⟨Filter.mem_of_superset hA fun k hk ↦ Or.inr ⟨k, hk, rfl⟩,
        by
          have : seq ⁻¹' U = ∅ := by ext f; simp [U]
          rw [this]; exact isOpen_empty⟩
      have hVo : IsOpen V := isClosed_singleton.isOpen_compl
      have hcov : P ⊆ U ∪ V := fun u _ ↦ by
        by_cases hun : u = nat n
        · exact Or.inl (hun ▸ mem_insert _ _)
        · exact Or.inr hun
      obtain ⟨u, huP, huU, hun⟩ := hP U V hUo hVo hcov ⟨nat n, hnP, mem_insert _ _⟩ ⟨w, hwP, hwn⟩
      rcases huU with rfl | ⟨k, hkPc, rfl⟩
      · exact hun rfl
      · exact hkPc huP
    · push Not at hnat
      obtain ⟨x, hxP, y, hyP, hxy⟩ := hPn
      cases x with
      | nat n => exact (hnat n hxP).elim
      | seq f =>
        cases y with
        | nat m => exact (hnat m hyP).elim
        | seq g =>
          have hfg : f ≠ g := fun h ↦ hxy (congrArg seq h)
          have hex : ∃ k, f k ≠ g k := by
            by_contra hall; push Not at hall; exact hfg (funext hall)
          obtain ⟨k, hk⟩ := hex
          let W : Set (ℕ → ℕ) := (fun h : ℕ → ℕ ↦ h k) ⁻¹' {f k}
          have hWo : IsOpen W := (isOpen_discrete {f k}).preimage (continuous_apply k)
          have hWco : IsOpen Wᶜ :=
            isOpen_compl_iff.mpr ((isClosed_discrete {f k}).preimage (continuous_apply k))
          let U : Set UltrafilterBaireExtension := nat '' (nat ⁻¹' Pᶜ) ∪ seq '' W
          let V : Set UltrafilterBaireExtension := nat '' (nat ⁻¹' Pᶜ) ∪ seq '' Wᶜ
          have hUo : IsOpen U := Or.inr ⟨Filter.mem_of_superset hA fun m hm ↦ Or.inl ⟨m, hm, rfl⟩,
            by
              have : seq ⁻¹' U = W := by ext h; simp [U]
              rw [this]; exact hWo⟩
          have hVo : IsOpen V := Or.inr ⟨Filter.mem_of_superset hA fun m hm ↦ Or.inl ⟨m, hm, rfl⟩,
            by
              have : seq ⁻¹' V = Wᶜ := by ext h; simp [V]
              rw [this]; exact hWco⟩
          have hcov : P ⊆ U ∪ V := fun u huP ↦ by
            cases u with
            | nat m => exact (hnat m huP).elim
            | seq h =>
              by_cases hh : h ∈ W
              · exact Or.inl (Or.inr ⟨h, hh, rfl⟩)
              · exact Or.inr (Or.inr ⟨h, hh, rfl⟩)
          obtain ⟨u, huP, huU, huV⟩ := hP U V hUo hVo hcov
            ⟨seq f, hxP, Or.inr ⟨f, rfl, rfl⟩⟩ ⟨seq g, hyP, Or.inr ⟨g, Ne.symm hk, rfl⟩⟩
          cases u with
          | nat m => exact hnat m huP
          | seq h =>
            rcases huU with ⟨_, _, hh⟩ | ⟨h₁, hh₁, hEq₁⟩
            · cases hh
            · rcases huV with ⟨_, _, hh⟩ | ⟨h₂, hh₂, hEq₂⟩
              · cases hh
              · exact hh₂ ((seq_injective hEq₂).trans (seq_injective hEq₁).symm ▸ hh₁)
  obtain ⟨n, hnS, hnT⟩ :=
    Filter.nonempty_of_mem (Filter.inter_mem (hmem hS hnot.1) (hmem hT hnot.2))
  exact disjoint_left.mp hdisj hnS hnT

theorem not_hasDispersionPoint : ¬HasDispersionPoint UltrafilterBaireExtension := by
  rintro ⟨p, hp⟩
  let A : Set UltrafilterBaireExtension := range nat \ {p}
  have hne : nat ⁻¹' ({p}ᶜ : Set UltrafilterBaireExtension) ∈ (hyperfilter ℕ : Filter ℕ) := by
    cases p with
    | nat q =>
      have : nat ⁻¹' ({nat q}ᶜ : Set UltrafilterBaireExtension) = {q}ᶜ := by ext n; simp
      rw [this]; exact hyperfilter_le_cofinite (mem_cofinite.mpr (by simp))
    | seq f =>
      have : nat ⁻¹' ({seq f}ᶜ : Set UltrafilterBaireExtension) = Set.univ := by ext n; simp
      rw [this]; exact Filter.univ_mem
  have hApc : IsPreconnected A := by
    intro U V hUo hVo _ ⟨_, _, hxU⟩ ⟨_, _, hyV⟩
    rcases hUo with rfl | ⟨hU, _⟩
    · exact hxU.elim
    · rcases hVo with rfl | ⟨hV, _⟩
      · exact hyV.elim
      · obtain ⟨n, ⟨hnU, hnV⟩, hnp⟩ :=
          Filter.nonempty_of_mem (Filter.inter_mem (Filter.inter_mem hU hV) hne)
        exact ⟨nat n, ⟨⟨n, rfl⟩, hnp⟩, hnU, hnV⟩
  obtain ⟨m, hm⟩ := Filter.nonempty_of_mem hne
  obtain ⟨k, hk1, hk2⟩ := Filter.nonempty_of_mem (Filter.inter_mem hne
    (hyperfilter_le_cofinite (mem_cofinite.mpr (by rw [compl_compl]; exact finite_singleton m))))
  have hss := hp A (fun _ hx ↦ hx.2) hApc
  exact hk2 (nat_injective (hss ⟨⟨m, rfl⟩, hm⟩ ⟨⟨k, rfl⟩, hk1⟩).symm)

theorem separableSpace : SeparableSpace UltrafilterBaireExtension := by
  refine ⟨⟨range nat, countable_range nat, ?_⟩⟩
  rw [dense_iff_inter_open]
  intro U hUo ⟨x, hxU⟩
  rcases hUo with rfl | ⟨hU, _⟩
  · exact hxU.elim
  · obtain ⟨n, hnU⟩ := Filter.nonempty_of_mem hU
    exact ⟨nat n, hnU, ⟨n, rfl⟩⟩

theorem lindelofSpace : LindelofSpace UltrafilterBaireExtension := by
  refine ⟨isLindelof_iff_countable_subcover.mpr fun {ι} U hUo hcov ↦ ?_⟩
  -- `seq ⁻¹' U i` is an open cover of the second-countable (hence Lindelöf) space `ℕ → ℕ`.
  have hseq_o : ∀ i, IsOpen (seq ⁻¹' U i) := fun i ↦ by
    rcases hUo i with hE | ⟨_, hs⟩
    · rw [hE, preimage_empty]; exact isOpen_empty
    · exact hs
  have hseq_cov : Set.univ ⊆ ⋃ i, seq ⁻¹' U i := fun f _ ↦ by
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov (mem_univ (seq f)))
    exact mem_iUnion.mpr ⟨i, hi⟩
  obtain ⟨t₁, ht₁c, ht₁cov⟩ := isLindelof_univ.elim_countable_subcover _ hseq_o hseq_cov
  have hch : ∀ n : ℕ, ∃ i : ι, nat n ∈ U i := fun n ↦ mem_iUnion.mp (hcov (mem_univ (nat n)))
  choose g hg using hch
  refine ⟨t₁ ∪ range g, ht₁c.union (countable_range g), fun x _ ↦ ?_⟩
  cases x with
  | nat n => exact mem_iUnion₂.mpr ⟨g n, Or.inr ⟨n, rfl⟩, hg n⟩
  | seq f =>
    obtain ⟨i, hi, hfi⟩ := by
      have := ht₁cov (mem_univ f); simp only [mem_iUnion, exists_prop] at this; exact this
    exact mem_iUnion₂.mpr ⟨i, Or.inl hi, hfi⟩

theorem not_sigmaCompactSpace : ¬SigmaCompactSpace UltrafilterBaireExtension := by
  intro hsc
  -- `seq` is a closed embedding of `ℕ → ℕ`, which is not σ-compact (diagonalize on coordinate `n`).
  have hcont_seq : Continuous seq := continuous_def.mpr fun U hUo ↦ by
    rcases hUo with rfl | ⟨_, hs⟩
    · exact isOpen_empty
    · exact hs
  have hclosed_seq : IsClosed (range seq) := by
    rw [← isOpen_compl_iff]
    have hpre : (range seq)ᶜ = range nat := by
      ext x; cases x with
      | nat n => simp
      | seq f => simp
    rw [hpre]
    exact Or.inr ⟨Filter.mem_of_superset Filter.univ_mem fun n _ ↦ ⟨n, rfl⟩,
      by
        have : seq ⁻¹' range nat = ∅ := by ext f; simp
        rw [this]; exact isOpen_empty⟩
  have hseq_comp : ∀ K : Set UltrafilterBaireExtension, IsCompact K → IsCompact (seq ⁻¹' K) := by
    intro K hK
    have hK' : IsCompact (K ∩ range seq) := hK.inter_right hclosed_seq
    refine isCompact_iff_finite_subcover.mpr fun {ι} V hVo hcov ↦ ?_
    let W : ι → Set UltrafilterBaireExtension := fun i ↦ range nat ∪ seq '' V i
    have hWo : ∀ i, IsOpen (W i) := fun i ↦ Or.inr ⟨Filter.mem_of_superset Filter.univ_mem
      fun n _ ↦ Or.inl ⟨n, rfl⟩, by
        have : seq ⁻¹' W i = V i := by ext f; simp [W]
        rw [this]; exact hVo i⟩
    have hWcov : K ∩ range seq ⊆ ⋃ i, W i := by
      rintro _ ⟨hxK, ⟨f, rfl⟩⟩
      obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov hxK)
      exact mem_iUnion.mpr ⟨i, Or.inr ⟨f, hi, rfl⟩⟩
    obtain ⟨t, ht⟩ := hK'.elim_finite_subcover W hWo hWcov
    refine ⟨t, fun f hf ↦ ?_⟩
    have hmem := ht ⟨hf, ⟨f, rfl⟩⟩
    simp only [mem_iUnion, exists_prop] at hmem
    obtain ⟨i, hit, hiW⟩ := hmem
    rcases hiW with ⟨_, h⟩ | ⟨g, hg, hfg⟩
    · cases h
    · exact mem_iUnion₂.mpr ⟨i, hit, seq_injective hfg ▸ hg⟩
  have hbdd : ∀ n : ℕ, ∃ M : ℕ, ∀ f ∈ seq ⁻¹' compactCovering UltrafilterBaireExtension n,
      f n ≤ M := by
    intro n
    have hK : IsCompact ((fun f : ℕ → ℕ ↦ f n) '' (seq ⁻¹' compactCovering _ n)) :=
      (hseq_comp _ (isCompact_compactCovering _ n)).image (continuous_apply n)
    have hfin : ((fun f : ℕ → ℕ ↦ f n) '' (seq ⁻¹' compactCovering _ n)).Finite :=
      hK.finite_of_discrete
    refine ⟨hfin.toFinset.sup id, fun f hf ↦ ?_⟩
    exact Finset.le_sup (f := id) (hfin.mem_toFinset.mpr ⟨f, hf, rfl⟩)
  choose M hM using hbdd
  let f : ℕ → ℕ := fun n ↦ M n + 1
  have hf : seq f ∈ ⋃ n, compactCovering UltrafilterBaireExtension n := by
    rw [iUnion_compactCovering]; exact mem_univ _
  obtain ⟨n, hn⟩ := mem_iUnion.mp hf
  have hle := hM n f hn
  dsimp [f] at hle; omega

theorem not_homogeneousSpace : ¬HomogeneousSpace UltrafilterBaireExtension := by
  intro hhom
  obtain ⟨h, hh⟩ := hhom.out (nat 0) (seq fun _ ↦ 0)
  have hrco : IsOpen (range nat) := Or.inr ⟨Filter.mem_of_superset Filter.univ_mem
    fun n _ ↦ ⟨n, rfl⟩, by
      have : seq ⁻¹' range nat = ∅ := by ext f; simp
      rw [this]; exact isOpen_empty⟩
  have hVo : IsOpen (h '' range nat) := h.isOpenMap _ hrco
  have h0V : seq (fun _ ↦ 0) ∈ h '' range nat := ⟨nat 0, ⟨0, rfl⟩, hh⟩
  rcases hVo with hE | ⟨_, hseq_o⟩
  · exact (hE ▸ h0V).elim
  · have hVcnt : (h '' range nat).Countable := (countable_range nat).image h
    have hseq_cnt : (seq ⁻¹' (h '' range nat)).Countable := hVcnt.preimage seq_injective
    rw [isOpen_pi_iff] at hseq_o
    obtain ⟨I, u, hu, hsub⟩ := hseq_o (fun _ ↦ 0) h0V
    let N : ℕ := I.sup id + 1
    have hN : N ∉ I := fun h ↦ by
      have := Finset.le_sup (f := id) h; dsimp [id] at this; omega
    let emb : (ℕ → Bool) → (ℕ → ℕ) :=
      fun c k ↦ if k < N then 0 else if c (k - N) then 1 else 0
    have hemb_inj : Function.Injective emb := fun c₁ c₂ heq ↦ funext fun k ↦ by
      have hval := congrFun heq (k + N)
      have hnotlt : ¬(k + N < N) := by omega
      simp only [emb, hnotlt, ↓reduceIte, Nat.add_sub_cancel] at hval
      cases hc1 : c₁ k <;> cases hc2 : c₂ k <;> simp [hc1, hc2] at hval ⊢
    have hemb_mem : ∀ c, emb c ∈ seq ⁻¹' (h '' range nat) := fun c ↦ hsub fun i hi ↦ by
      have hilt : i < N := Nat.lt_succ_of_le (Finset.le_sup (f := id) hi)
      simpa [emb, hilt] using (hu i hi).2
    have hcntB : Countable (ℕ → Bool) := by
      have : Countable (seq ⁻¹' (h '' range nat) : Set _) := hseq_cnt.to_subtype
      exact Function.Injective.countable
        (f := fun c ↦ (⟨emb c, hemb_mem c⟩ : (seq ⁻¹' (h '' range nat) : Set _)))
        (fun _ _ heq ↦ hemb_inj (congrArg Subtype.val heq))
    have hlt : ℵ₀ < #(ℕ → Bool) := by
      rw [Cardinal.mk_arrow, Cardinal.mk_nat, Cardinal.mk_bool, Cardinal.lift_id, Cardinal.lift_id]
      exact Cardinal.cantor ℵ₀
    exact hlt.not_ge (Cardinal.mk_le_aleph0_iff.mpr hcntB)

end UltrafilterBaireExtension

/-! ### 6. `UltrafilterHalfCompactExtension` -/

/-- `ℕ ⊔ {∞}` with `hyperfilter ℕ` on `ℕ` and `∞`-neighbourhoods cofinite on one infinite half of
the complement of a fixed `hyperfilter ℕ`-set. -/
inductive UltrafilterHalfCompactExtension : Type
  | nat (n : ℕ)
  | infty

namespace UltrafilterHalfCompactExtension

theorem nat_injective : Function.Injective nat := fun _ _ h ↦ by cases h; rfl

/-- Partition `ℕ` into three infinite sets, picking `E ∈ hyperfilter ℕ` and two disjoint infinite
subsets `A, B ⊆ Eᶜ`. -/
theorem exists_split :
    ∃ (E A B : Set ℕ), E ∈ (hyperfilter ℕ : Filter ℕ) ∧ Disjoint E A ∧ Disjoint E B ∧
      Disjoint A B ∧ A.Infinite ∧ B.Infinite := by
  let evens : Set ℕ := {n | n % 2 = 0}
  rcases Ultrafilter.mem_or_compl_mem (hyperfilter ℕ) evens with hE | hO
  · refine ⟨evens, {n | n % 4 = 1}, {n | n % 4 = 3}, hE, ?_, ?_, ?_, ?_, ?_⟩
    · rw [disjoint_left]; intro n h1 h2; simp only [evens, mem_ofPred_eq] at h1 h2; omega
    · rw [disjoint_left]; intro n h1 h2; simp only [evens, mem_ofPred_eq] at h1 h2; omega
    · rw [disjoint_left]; intro n h1 h2; simp only [mem_ofPred_eq] at h1 h2; omega
    · exact infinite_of_injective_forall_mem (f := fun k ↦ 4 * k + 1)
        (fun _ _ h ↦ by dsimp at h; omega) (fun k ↦ by simp only [mem_ofPred_eq]; omega)
    · exact infinite_of_injective_forall_mem (f := fun k ↦ 4 * k + 3)
        (fun _ _ h ↦ by dsimp at h; omega) (fun k ↦ by simp only [mem_ofPred_eq]; omega)
  · refine ⟨evensᶜ, {n | n % 4 = 0}, {n | n % 4 = 2}, hO, ?_, ?_, ?_, ?_, ?_⟩
    · rw [disjoint_left]; intro n h1 h2;
          simp only [evens, mem_compl_iff, mem_ofPred_eq] at h1 h2; omega
    · rw [disjoint_left]; intro n h1 h2;
          simp only [evens, mem_compl_iff, mem_ofPred_eq] at h1 h2; omega
    · rw [disjoint_left]; intro n h1 h2; simp only [mem_ofPred_eq] at h1 h2; omega
    · exact infinite_of_injective_forall_mem (f := fun k ↦ 4 * k)
        (fun _ _ h ↦ by dsimp at h; omega) (fun k ↦ by simp only [mem_ofPred_eq]; omega)
    · exact infinite_of_injective_forall_mem (f := fun k ↦ 4 * k + 2)
        (fun _ _ h ↦ by dsimp at h; omega) (fun k ↦ by simp only [mem_ofPred_eq]; omega)

/-- Fixed `hyperfilter ℕ`-large set `E`. -/
def E : Set ℕ := exists_split.choose
/-- First infinite half `A ⊆ Eᶜ` (constrained at `∞`). -/
def A : Set ℕ := exists_split.choose_spec.choose
/-- Second infinite half `B ⊆ Eᶜ` (unconstrained at `∞`). -/
def B : Set ℕ := exists_split.choose_spec.choose_spec.choose

private theorem E_mem : E ∈ (hyperfilter ℕ : Filter ℕ) :=
  exists_split.choose_spec.choose_spec.choose_spec.1
private theorem E_disj_A : Disjoint E A :=
  exists_split.choose_spec.choose_spec.choose_spec.2.1
private theorem E_disj_B : Disjoint E B :=
  exists_split.choose_spec.choose_spec.choose_spec.2.2.1
private theorem A_disj_B : Disjoint A B :=
  exists_split.choose_spec.choose_spec.choose_spec.2.2.2.1
private theorem A_inf : A.Infinite :=
  exists_split.choose_spec.choose_spec.choose_spec.2.2.2.2.1
private theorem B_inf : B.Infinite :=
  exists_split.choose_spec.choose_spec.choose_spec.2.2.2.2.2

instance instTopologicalSpace : TopologicalSpace UltrafilterHalfCompactExtension where
  IsOpen U :=
    U = ∅ ∨ (nat ⁻¹' U ∈ (hyperfilter ℕ : Filter ℕ) ∧
      (infty ∈ U → (A \ nat ⁻¹' U).Finite))
  isOpen_univ := Or.inr ⟨Filter.univ_mem, fun _ ↦ by simp⟩
  isOpen_inter U₁ U₂ h₁ h₂ := by
    by_cases hemp : U₁ ∩ U₂ = ∅
    · exact Or.inl hemp
    · rcases h₁ with rfl | ⟨hu₁, hf₁⟩
      · simp at hemp
      · rcases h₂ with rfl | ⟨hu₂, hf₂⟩
        · simp at hemp
        · refine Or.inr ⟨Filter.inter_mem hu₁ hu₂, fun hinf ↦ ?_⟩
          have hsub : A \ nat ⁻¹' (U₁ ∩ U₂) ⊆ (A \ nat ⁻¹' U₁) ∪ (A \ nat ⁻¹' U₂) := by
            intro n ⟨hnA, hn⟩
            by_cases h1 : nat n ∈ U₁
            · exact Or.inr ⟨hnA, fun h2 ↦ hn ⟨h1, h2⟩⟩
            · exact Or.inl ⟨hnA, h1⟩
          exact ((hf₁ hinf.1).union (hf₂ hinf.2)).subset hsub
  isOpen_sUnion S hS := by
    by_cases hemp : ⋃₀ S = ∅
    · exact Or.inl hemp
    · obtain ⟨x, U, hUS, hxU⟩ := ne_empty_iff_nonempty.mp hemp
      rcases hS U hUS with rfl | ⟨huU, _⟩
      · exact hxU.elim
      · refine Or.inr ⟨Filter.mem_of_superset huU fun n hn ↦ ⟨U, hUS, hn⟩,
          fun ⟨V, hVS, hinfV⟩ ↦ ?_⟩
        rcases hS V hVS with rfl | ⟨_, hfV⟩
        · exact hinfV.elim
        · exact (hfV hinfV).subset fun n ⟨hnA, hn⟩ ↦ ⟨hnA, fun hV ↦ hn ⟨V, hVS, hV⟩⟩

instance : Nonempty UltrafilterHalfCompactExtension := ⟨infty⟩
instance nontrivial : Nontrivial UltrafilterHalfCompactExtension :=
  ⟨⟨nat 0, infty, fun h ↦ by cases h⟩⟩

instance : Countable UltrafilterHalfCompactExtension := by
  let f : UltrafilterHalfCompactExtension → Option ℕ
    | nat n => some n
    | infty => none
  exact Function.Injective.countable (f := f) fun a b h ↦ by
    cases a <;> cases b <;> simp only [f, Option.some.injEq, reduceCtorEq] at h ⊢
    exact congrArg nat h

instance t1Space : T1Space UltrafilterHalfCompactExtension := by
  refine ⟨fun x ↦ isOpen_compl_iff.mp ?_⟩
  cases x with
  | infty =>
    refine Or.inr ⟨Filter.mem_of_superset Filter.univ_mem (fun _ _ h ↦ by cases h),
      fun h ↦ (h rfl).elim⟩
  | nat m =>
    have hpre : nat ⁻¹' ({nat m}ᶜ : Set UltrafilterHalfCompactExtension) = {m}ᶜ := by ext n; simp
    refine Or.inr ⟨hpre ▸ hyperfilter_le_cofinite (mem_cofinite.mpr (by simp)), fun _ ↦ ?_⟩
    exact (finite_singleton m).subset fun n ⟨_, hn⟩ ↦ by simpa [hpre] using hn

instance preirreducibleSpace : PreirreducibleSpace UltrafilterHalfCompactExtension := by
  refine ⟨fun U V hUo hVo ⟨_, _, hxU⟩ ⟨_, _, hyV⟩ ↦ ?_⟩
  rcases hUo with rfl | ⟨hU, _⟩
  · exact hxU.elim
  · rcases hVo with rfl | ⟨hV, _⟩
    · exact hyV.elim
    · obtain ⟨n, hnU, hnV⟩ := Filter.nonempty_of_mem (Filter.inter_mem hU hV)
      exact ⟨nat n, trivial, hnU, hnV⟩

theorem locallyConnectedSpace : LocallyConnectedSpace UltrafilterHalfCompactExtension :=
  locallyConnectedSpace_of_preirreducible

theorem not_t2Space : ¬T2Space UltrafilterHalfCompactExtension :=
  not_t2Space_of_preirreducible

theorem biconnectedSpace : BiconnectedSpace UltrafilterHalfCompactExtension := by
  refine ⟨fun S T hS hT hdisj _ ↦ ?_⟩
  by_contra hnot; push Not at hnot
  have hmem {P : Set UltrafilterHalfCompactExtension} (hP : IsPreconnected P) (hPn : P.Nontrivial) :
      nat ⁻¹' P ∈ (hyperfilter ℕ : Filter ℕ) := by
    by_contra hnotmem
    have hAc : nat ⁻¹' Pᶜ ∈ (hyperfilter ℕ : Filter ℕ) :=
      (Ultrafilter.mem_or_compl_mem (hyperfilter ℕ) (nat ⁻¹' P)).resolve_left hnotmem
    have hPn' := hPn
    obtain ⟨x, hxP, y, hyP, hxy⟩ := hPn
    have hex : ∃ z ∈ P, z ≠ infty := by
      by_cases hxi : x = infty
      · exact ⟨y, hyP, fun hyi ↦ hxy (hxi.trans hyi.symm)⟩
      · exact ⟨x, hxP, hxi⟩
    obtain ⟨z, hzP, hzi⟩ := hex
    obtain ⟨w, hwP, hwz⟩ := Set.Nontrivial.exists_ne hPn' z
    let U : Set UltrafilterHalfCompactExtension := insert z (nat '' (nat ⁻¹' Pᶜ))
    let V : Set UltrafilterHalfCompactExtension := {z}ᶜ
    have hUo : IsOpen U := Or.inr ⟨Filter.mem_of_superset hAc fun n hn ↦ Or.inr ⟨n, hn, rfl⟩,
      fun hinf ↦ match hinf with | Or.inl h => (hzi h.symm).elim | Or.inr ⟨_, _, h⟩ => by cases h⟩
    have hVo : IsOpen V := isClosed_singleton.isOpen_compl
    have hcov : P ⊆ U ∪ V := fun u _ ↦ by
      by_cases huz : u = z
      · exact Or.inl (huz ▸ mem_insert z _)
      · exact Or.inr huz
    obtain ⟨u, huP, huU, huz⟩ := hP U V hUo hVo hcov ⟨z, hzP, mem_insert z _⟩ ⟨w, hwP, hwz⟩
    rcases huU with rfl | ⟨n, hnPc, rfl⟩
    · exact huz rfl
    · exact hnPc huP
  obtain ⟨n, hnS, hnT⟩ :=
    Filter.nonempty_of_mem (Filter.inter_mem (hmem hS hnot.1) (hmem hT hnot.2))
  exact disjoint_left.mp hdisj hnS hnT

theorem not_hasDispersionPoint : ¬HasDispersionPoint UltrafilterHalfCompactExtension := by
  rintro ⟨p, hp⟩
  let S : Set UltrafilterHalfCompactExtension := range nat \ {p}
  have hne : nat ⁻¹' ({p}ᶜ : Set UltrafilterHalfCompactExtension) ∈ (hyperfilter ℕ : Filter ℕ) := by
    cases p with
    | nat q =>
      have : nat ⁻¹' ({nat q}ᶜ : Set UltrafilterHalfCompactExtension) = {q}ᶜ := by ext n; simp
      rw [this]; exact hyperfilter_le_cofinite (mem_cofinite.mpr (by simp))
    | infty =>
      have : nat ⁻¹' ({infty}ᶜ : Set UltrafilterHalfCompactExtension) = Set.univ := by ext n; simp
      rw [this]; exact Filter.univ_mem
  have hSpc : IsPreconnected S := by
    intro U V hUo hVo _ ⟨_, _, hxU⟩ ⟨_, _, hyV⟩
    rcases hUo with rfl | ⟨hU, _⟩
    · exact hxU.elim
    · rcases hVo with rfl | ⟨hV, _⟩
      · exact hyV.elim
      · obtain ⟨n, ⟨hnU, hnV⟩, hnp⟩ :=
          Filter.nonempty_of_mem (Filter.inter_mem (Filter.inter_mem hU hV) hne)
        exact ⟨nat n, ⟨⟨n, rfl⟩, hnp⟩, hnU, hnV⟩
  obtain ⟨m, hm⟩ := Filter.nonempty_of_mem hne
  obtain ⟨k, hk1, hk2⟩ := Filter.nonempty_of_mem (Filter.inter_mem hne
    (hyperfilter_le_cofinite (mem_cofinite.mpr (by rw [compl_compl]; exact finite_singleton m))))
  have hss := hp S (fun _ hx ↦ hx.2) hSpc
  exact hk2 (nat_injective (hss ⟨⟨m, rfl⟩, hm⟩ ⟨⟨k, rfl⟩, hk1⟩).symm)

theorem not_compactSpace : ¬CompactSpace UltrafilterHalfCompactExtension := by
  intro hc
  let U : B → Set UltrafilterHalfCompactExtension :=
    fun b ↦ insert (nat b.val) (insert infty (nat '' Bᶜ))
  have hUo : ∀ b : B, IsOpen (U b) := fun b ↦ by
    have hEsub : E ⊆ Bᶜ := fun _ hnE hnB ↦ disjoint_left.mp E_disj_B hnE hnB
    have hAsub : A ⊆ Bᶜ := fun _ hnA hnB ↦ disjoint_left.mp A_disj_B hnA hnB
    refine Or.inr ⟨Filter.mem_of_superset E_mem fun n hnE ↦ Or.inr (Or.inr ⟨n, hEsub hnE, rfl⟩),
      fun _ ↦ ?_⟩
    have : A \ nat ⁻¹' U b = ∅ := by
      ext n
      simp only [Set.mem_sdiff, mem_preimage, mem_empty_iff_false, iff_false, not_and, not_not]
      intro hnA; exact Or.inr (Or.inr ⟨n, hAsub hnA, rfl⟩)
    rw [this]; exact finite_empty
  have hcov : Set.univ ⊆ ⋃ b : B, U b := fun x _ ↦ by
    obtain ⟨b₀, hb₀⟩ := B_inf.nonempty
    cases x with
    | infty => exact mem_iUnion.mpr ⟨⟨b₀, hb₀⟩, Or.inr (Or.inl rfl)⟩
    | nat n =>
      by_cases hnB : n ∈ B
      · exact mem_iUnion.mpr ⟨⟨n, hnB⟩, Or.inl rfl⟩
      · exact mem_iUnion.mpr ⟨⟨b₀, hb₀⟩, Or.inr (Or.inr ⟨n, hnB, rfl⟩)⟩
  obtain ⟨t, ht⟩ := hc.isCompact_univ.elim_finite_subcover U hUo hcov
  have hBfin : B.Finite := by
    have hsub : B ⊆ Subtype.val '' (t : Set B) := fun n hnB ↦ by
      have hmem := ht (mem_univ (nat n))
      simp only [mem_iUnion, exists_prop] at hmem
      obtain ⟨b, hbt, hbU⟩ := hmem
      rcases hbU with hEq | hInf | ⟨m, hmBc, hmn⟩
      · exact ⟨b, hbt, (nat_injective hEq).symm⟩
      · cases hInf
      · exact (hmBc (nat_injective hmn ▸ hnB)).elim
    exact (t.finite_toSet.image Subtype.val).subset hsub
  exact B_inf hBfin

theorem not_homogeneousSpace : ¬HomogeneousSpace UltrafilterHalfCompactExtension := by
  intro hhom
  obtain ⟨h, hh⟩ := hhom.out (nat 0) infty
  -- Every compact subset of `range nat` is finite (since `range nat` is the free ultrafilter
  -- topology on `ℕ`), whereas every open neighborhood of `infty` contains the infinite compact
  -- set `insert infty (nat '' (A ∩ nat ⁻¹' V))`.
  have hcomp_nat_fin : ∀ K : Set UltrafilterHalfCompactExtension,
      IsCompact K → K ⊆ range nat → K.Finite := by
    intro K hK hKsub
    by_contra hinf
    have hpre_inf : (nat ⁻¹' K).Infinite := fun hf ↦
      hinf ((hf.image nat).subset fun x hx ↦ by obtain ⟨n, rfl⟩ := hKsub hx; exact ⟨n, hx, rfl⟩)
    -- Split `nat ⁻¹' K` into two infinite pieces; pick the piece `C ∉ hyperfilter ℕ`!
    have : Infinite (nat ⁻¹' K : Set ℕ) := hpre_inf.to_subtype
    let f : ℕ → ℕ := fun k ↦ (Infinite.natEmbedding (nat ⁻¹' K : Set ℕ) k).val
    have hf_inj : Function.Injective f := fun _ _ h ↦
      (Infinite.natEmbedding (nat ⁻¹' K : Set ℕ)).injective (Subtype.ext h)
    have hf_mem : ∀ k, nat (f k) ∈ K := fun k ↦
      (Infinite.natEmbedding (nat ⁻¹' K : Set ℕ) k).property
    let C₀ : Set ℕ := range fun k ↦ f (2 * k)
    let C₁ : Set ℕ := range fun k ↦ f (2 * k + 1)
    have hdisj : Disjoint C₀ C₁ := by
      rw [disjoint_left]; rintro _ ⟨i, rfl⟩ ⟨j, hj⟩; have := hf_inj hj; omega
    have hC₀inf : C₀.Infinite := infinite_range_of_injective (hf_inj.comp fun _ _ h ↦ by omega)
    have hC₁inf : C₁.Infinite := infinite_range_of_injective (hf_inj.comp fun _ _ h ↦ by omega)
    obtain ⟨C, hCsub, hCinf, hCc⟩ :
        ∃ C : Set ℕ, C ⊆ nat ⁻¹' K ∧ C.Infinite ∧ Cᶜ ∈ (hyperfilter ℕ : Filter ℕ) := by
      rcases Ultrafilter.mem_or_compl_mem (hyperfilter ℕ) C₀ with h0 | h0c
      · exact ⟨C₁, by rintro _ ⟨k, rfl⟩; exact hf_mem _, hC₁inf,
          Filter.mem_of_superset h0 fun n hn0 hn1 ↦ disjoint_left.mp hdisj hn0 hn1⟩
      · exact ⟨C₀, by rintro _ ⟨k, rfl⟩; exact hf_mem _, hC₀inf, h0c⟩
    let W : C → Set UltrafilterHalfCompactExtension := fun c ↦ insert (nat c.val) (nat '' Cᶜ)
    have hWo : ∀ c : C, IsOpen (W c) := fun c ↦
      Or.inr ⟨Filter.mem_of_superset hCc fun n hn ↦ Or.inr ⟨n, hn, rfl⟩,
        fun hinf ↦ by rcases hinf with h | ⟨_, _, h⟩ <;> cases h⟩
    have hcov : K ⊆ ⋃ c : C, W c := fun x hxK ↦ by
      obtain ⟨c₀, hc₀⟩ := hCinf.nonempty
      obtain ⟨n, rfl⟩ := hKsub hxK
      by_cases hnC : n ∈ C
      · exact mem_iUnion.mpr ⟨⟨n, hnC⟩, Or.inl rfl⟩
      · exact mem_iUnion.mpr ⟨⟨c₀, hc₀⟩, Or.inr ⟨n, hnC, rfl⟩⟩
    obtain ⟨t, ht⟩ := hK.elim_finite_subcover W hWo hcov
    have hCfin : C.Finite := by
      have hsub : C ⊆ Subtype.val '' (t : Set C) := fun n hnC ↦ by
        have hmem := ht (hCsub hnC)
        simp only [mem_iUnion, exists_prop] at hmem
        obtain ⟨c, hct, hcW⟩ := hmem
        rcases hcW with hEq | ⟨m, hmCc, hmn⟩
        · exact ⟨c, hct, (nat_injective hEq).symm⟩
        · exact (hmCc (nat_injective hmn ▸ hnC)).elim
      exact (t.finite_toSet.image Subtype.val).subset hsub
    exact hCinf hCfin
  have hrco : IsOpen (range nat) := Or.inr ⟨Filter.mem_of_superset Filter.univ_mem
    fun n _ ↦ ⟨n, rfl⟩, fun ⟨_, h⟩ ↦ by cases h⟩
  have hVo : IsOpen (h '' range nat) := h.isOpenMap _ hrco
  have hinfV : infty ∈ h '' range nat := ⟨nat 0, ⟨0, rfl⟩, hh⟩
  rcases hVo with hEmpty | ⟨_, hfinA⟩
  · exact (hEmpty ▸ hinfV).elim
  · let K : Set UltrafilterHalfCompactExtension :=
      insert infty (nat '' (A ∩ nat ⁻¹' (h '' range nat)))
    have hKsub : K ⊆ h '' range nat := by
      rintro x (rfl | ⟨n, ⟨_, hnV⟩, rfl⟩)
      · exact hinfV
      · exact hnV
    have hKcomp : IsCompact K := by
      refine isCompact_iff_finite_subcover.mpr fun {ι} W hWo hcov ↦ ?_
      obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hcov (mem_insert infty _))
      rcases hWo i₀ with hE | ⟨_, hfW⟩
      · exact (hE ▸ hi₀).elim
      · have hmiss : ((A ∩ nat ⁻¹' (h '' range nat)) \ nat ⁻¹' W i₀).Finite :=
          (hfW hi₀).subset fun n ⟨⟨hnA, _⟩, hnW⟩ ↦ ⟨hnA, hnW⟩
        classical
        have hch : ∀ n ∈ (A ∩ nat ⁻¹' (h '' range nat)) \ nat ⁻¹' W i₀,
            ∃ i : ι, nat n ∈ W i := fun n hn ↦ mem_iUnion.mp (hcov (Or.inr ⟨n, hn.1, rfl⟩))
        choose f hf using hch
        refine ⟨insert i₀ (hmiss.toFinset.image fun n ↦
          if hn : n ∈ (A ∩ nat ⁻¹' (h '' range nat)) \ nat ⁻¹' W i₀ then f n hn else i₀), ?_⟩
        rintro x (rfl | ⟨n, hn, rfl⟩)
        · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hi₀⟩
        · by_cases hnW : nat n ∈ W i₀
          · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hnW⟩
          · refine mem_iUnion₂.mpr ⟨f n ⟨hn, hnW⟩, Finset.mem_insert_of_mem ?_, hf n ⟨hn, hnW⟩⟩
            exact Finset.mem_image.mpr ⟨n, hmiss.mem_toFinset.mpr ⟨hn, hnW⟩, by simp [hn, hnW]⟩
    have hKfin : K.Finite := by
      have hpre_comp : IsCompact (h.symm '' K) := hKcomp.image h.symm.continuous
      have hpre_sub : h.symm '' K ⊆ range nat := by
        rintro _ ⟨x, hxK, rfl⟩
        obtain ⟨y, hy, rfl⟩ := hKsub hxK
        simpa using hy
      have hpre_fin := hcomp_nat_fin _ hpre_comp hpre_sub
      have heq : K = h '' (h.symm '' K) := by ext x; simp
      rw [heq]; exact hpre_fin.image h
    have hgood_fin : (A ∩ nat ⁻¹' (h '' range nat)).Finite :=
      (hKfin.preimage nat_injective.injOn).subset fun n hn ↦ Or.inr ⟨n, hn, rfl⟩
    have hAfin : A.Finite := by
      have hsub : A ⊆ (A ∩ nat ⁻¹' (h '' range nat)) ∪ (A \ nat ⁻¹' (h '' range nat)) :=
        fun n hnA ↦ by
          by_cases hV : nat n ∈ h '' range nat
          · exact Or.inl ⟨hnA, hV⟩
          · exact Or.inr ⟨hnA, hV⟩
      exact (hgood_fin.union (hfinA hinfV)).subset hsub
    exact A_inf hAfin

end UltrafilterHalfCompactExtension

end TopologyByExample

end

end _Consolidated_004

-- Source: TopologyByExample.Spaces.NovakNormalCH
section _Consolidated_005

/-!
# Novak's space is not normal under CH

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace Cardinal
namespace TopologyByExample.NovakSpace
open NovakAccumulation

/-- Nonprincipal ultrafilters extend the cofinite filter. -/
theorem le_cofinite_of_not_principal {p : Ultrafilter ℕ} (hp : p ∉ principals) :
    (p : Filter ℕ) ≤ cofinite :=
  p.le_cofinite_or_eq_pure.resolve_right (fun ⟨n, hn⟩ ↦ hp ⟨n, hn.symm⟩)

/-- The selected closed part maps continuously into the free-ultrafilter remainder. -/
def selectedToRemainder : C(selectedPart, StoneCechRemainder.Carrier) where
  toFun x := ⟨x.val.val, le_cofinite_of_not_principal
    (disjoint_left.mp selected_disjoint_principals x.property)⟩
  continuous_toFun := (continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _

/-- The image of the selected part in beta N is the selected set itself. -/
theorem range_selectedToRemainder_val :
    range (Subtype.val ∘ selectedToRemainder) = selected := by
  ext p
  constructor
  · rintro ⟨x, rfl⟩
    exact x.property
  · intro hp
    exact ⟨⟨⟨p, Or.inr hp⟩, hp⟩, rfl⟩

/-- The selected part is dense in the free-ultrafilter remainder. -/
theorem denseRange_selectedToRemainder : DenseRange selectedToRemainder := by
  change Dense (range (selectedToRemainder : selectedPart →
    {p : Ultrafilter ℕ | (p : Filter ℕ) ≤ cofinite}))
  apply (Subtype.dense_iff (s := {p : Ultrafilter ℕ | (p : Filter ℕ) ≤ cofinite})
    (t := range selectedToRemainder)).mpr
  intro p hp
  have hpc : p ∈ closure selected := by
    rw [closure_selected]
    rintro ⟨n, rfl⟩
    have hn := hp (finite_singleton n).compl_mem_cofinite
    simp at hn
  apply closure_mono (s := selected) ?_ hpc
  intro q hq
  exact ⟨selectedToRemainder ⟨⟨q, Or.inr hq⟩, hq⟩,
    ⟨⟨⟨q, Or.inr hq⟩, hq⟩, rfl⟩, rfl⟩

/-- Under CH the actual Novak carrier is not normal. -/
theorem not_normalSpace_of_ch (hCH : continuum.{0} = aleph 1) : ¬ NormalSpace Carrier := by
  obtain ⟨p, hp, hps⟩ := exists_remainder_not_selected
  let q : StoneCechRemainder.Carrier := ⟨p, le_cofinite_of_not_principal hp⟩
  obtain ⟨U, V, hU, hV, hd, hc, hqU, hqV⟩ :=
    StoneCechRemainder.exists_butterfly_of_ch hCH q
  have hmiss : ∀ x, selectedToRemainder x ≠ q := by
    intro x hx
    have he : x.val.val = p := congrArg Subtype.val hx
    exact hps (he ▸ x.property)
  obtain ⟨f, hf⟩ := exists_nonextension_of_butterfly selectedToRemainder
    selectedToRemainder.continuous denseRange_selectedToRemainder q hmiss
    U V hU hV hd hc hqU hqV
  apply not_normalSpace_of_nonextension
  refine ⟨f, ?_⟩
  intro g
  let gr : C(StoneCechRemainder.Carrier, unitInterval) :=
    ⟨fun x ↦ g x.val, g.continuous.comp continuous_subtypeVal⟩
  exact hf gr

end TopologyByExample.NovakSpace

end

end _Consolidated_005

-- Source: TopologyByExample.Spaces.RudinPart04
section _Consolidated_006

/-!
# Rudin's Dowker and related spaces (part 4)

Consolidated module combining the following components:
- `RudinNonHereditaryNormal`: Rudin's space is not hereditarily normal
- `RudinStatements`: Reader-facing statements for Rudin's space
- `RudinArcSpace`: The complete arc space over Rudin's Dowker space
- `RudinBernsteinSpace`: The complete Bernstein space over Rudin's Dowker space
- `RudinRealcompactProfile`: Additional properties of Rudin's realcompactification
- `RudinRealcompactLindelof`: An uncountable open partition of Rudin's realcompactification
- `RudinRealcompactStatements`: Exact statements for Rudin's realcompactification

This file was written by Codex (OpenAI's AI model) and Gemini (Google's AI model) working under
the direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

/-! ## Rudin's space is not hereditarily normal -/

noncomputable section
open Set Filter Topology TopologicalSpace Order
open scoped Cardinal Ordinal

namespace TopologyByExample.RudinDowker

/-- The two-coordinate strip with the top endpoint omitted in the first coordinate. -/
def plankSet : Set Space := {x | ordinal (x.coord 1) < Ordinal.omega 2 ∧
  ordinal (x.coord 2) ≤ Ordinal.omega 2 ∧
  ∀ n, n ≠ 1 → n ≠ 2 → x.coord n = constantOmegaOne.coord n}

/-- The cofinality-filtered ordinal strip with its subspace topology. -/
abbrev Plank : Type := plankSet

/-- A two-coordinate point lies in the strip when its first coordinate is below `ω₂`. -/
theorem pairPoint_mem_plank {a b : Ordinal.{0}} (ha : a < Ordinal.omega 2)
    (hb : b ≤ Ordinal.omega 2) (hca : ℵ₀ < a.cof) (hcb : ℵ₀ < b.cof) :
    pairPoint a b ha.le hb hca hcb ∈ plankSet := by
  refine ⟨?_, ?_, fun _ hn1 hn2 ↦ pairPoint_coord_of_ne _ _ _ _ _ _ hn1 hn2⟩
  · simpa only [ordinal_pairPoint_one] using ha
  · simpa only [ordinal_pairPoint_two] using hb

/-- Diagonal points indexed by ordinals of cofinality `ω₁`. -/
def plankDiagonal (a : cofinalityOne) : Plank :=
  ⟨pairPoint a.val.toOrd a.val.toOrd a.val.toOrd.property.le a.val.toOrd.property.le
    (a.property ▸ Cardinal.aleph0_lt_aleph_one) (a.property ▸ Cardinal.aleph0_lt_aleph_one),
    pairPoint_mem_plank a.val.toOrd.property _ _ _⟩

/-- Self-bounded boxes also form neighbourhoods in the strip. -/
theorem exists_box_plank {x : Plank} {U : Set Plank} (hU : IsOpen U) (hxU : x ∈ U) :
    ∃ lower : Ambient, x.val ∈ box lower x.val.coord ∧
      ∀ y : Plank, y.val ∈ box lower x.val.coord → y ∈ U := by
  obtain ⟨V, hV, hVU⟩ := isOpen_induced_iff.1 hU
  have hxV : x.val ∈ V := by rw [← hVU] at hxU; exact hxU
  obtain ⟨lower, hx, hsub⟩ := exists_box_self_subset hV hxV
  refine ⟨lower, hx, fun y hy ↦ ?_⟩
  rw [← hVU]
  exact hsub hy

/-- The strip's diagonal is closed. -/
theorem isClosed_plank_diagonal :
    IsClosed {x : Plank | ordinal (x.val.coord 1) = ordinal (x.val.coord 2)} := by
  have hc : IsClosed {x : Space | ordinal (x.coord 1) = ordinal (x.coord 2)} := by
    have he : {x : Space | ordinal (x.coord 1) = ordinal (x.coord 2)} =
        ({x : Space | ordinal (x.coord 1) < ordinal (x.coord 2)} ∪
          {x : Space | ordinal (x.coord 2) < ordinal (x.coord 1)})ᶜ := by
      ext x
      change ordinal (x.coord 1) = ordinal (x.coord 2) ↔
        ¬(ordinal (x.coord 1) < ordinal (x.coord 2) ∨
          ordinal (x.coord 2) < ordinal (x.coord 1))
      simp only [not_or, not_lt]
      exact ⟨fun h ↦ ⟨h.ge, h.le⟩, fun h ↦ le_antisymm h.2 h.1⟩
    rw [he]
    exact ((isOpen_ordinal_lt 1 2).union (isOpen_ordinal_lt 2 1)).isClosed_compl
  exact hc.preimage continuous_subtypeVal

/-- The strip's top edge is closed. -/
theorem isClosed_plank_edge :
    IsClosed {x : Plank | ordinal (x.val.coord 2) = Ordinal.omega 2} := by
  let c : Coordinate 2 := coordinate 2 (Ordinal.omega 2) (Ordinal.omega.monotone le_self_add)
  have he : {x : Space | ordinal (x.coord 2) = Ordinal.omega 2} = {x | x.coord 2 = c} := by
    ext x
    change ordinal (x.coord 2) = Ordinal.omega 2 ↔ x.coord 2 = c
    rw [← show ordinal c = Ordinal.omega 2 from ordinal_coordinate _ _ _]
    exact ordinal_injective.eq_iff
  exact (he ▸ isClosed_coordinate_eq 2 c).preimage continuous_subtypeVal

/-- The two closed subsets of the strip cannot be separated. -/
theorem not_normalSpace_plank : ¬NormalSpace Plank := by
  classical
  intro hnormal
  let := hnormal
  let D : Set Plank := {x | ordinal (x.val.coord 1) = ordinal (x.val.coord 2)}
  let E : Set Plank := {x | ordinal (x.val.coord 2) = Ordinal.omega 2}
  have hDE : Disjoint D E := by
    rw [disjoint_left]
    intro x hxD hxE
    exact x.property.1.ne (hxD.trans hxE)
  obtain ⟨U, V, hU, hV, hDU, hEV, hUV⟩ :=
    normal_separation isClosed_plank_diagonal isClosed_plank_edge hDE
  have hdiag (a : cofinalityOne) : plankDiagonal a ∈ U := hDU (by
    change ordinal ((plankDiagonal a).val.coord 1) = ordinal ((plankDiagonal a).val.coord 2)
    simp only [plankDiagonal, ordinal_pairPoint_one, ordinal_pairPoint_two])
  choose lower hbox hsub using fun a : cofinalityOne ↦ exists_box_plank hU (hdiag a)
  have hl (a : cofinalityOne) : max (ordinal (lower a 1)) (ordinal (lower a 2)) < a.val.toOrd := by
    apply max_lt
    · simpa only [plankDiagonal, ordinal_pairPoint_one] using ordinal_lt_ordinal.2 ((hbox a 1).1)
    · simpa only [plankDiagonal, ordinal_pairPoint_two] using ordinal_lt_ordinal.2 ((hbox a 2).1)
  let bound (a : cofinalityOne) : Index 1 := Ordinal.ToType.mk
    ⟨max (ordinal (lower a 1)) (ordinal (lower a 2)), (hl a).trans a.val.toOrd.property⟩
  have hbound (a : cofinalityOne) : bound a < a.val := by
    have h : (⟨max (ordinal (lower a 1)) (ordinal (lower a 2)),
        (hl a).trans a.val.toOrd.property⟩ :
        Iio (Ordinal.omega ((↑(1 : ℕ) : Ordinal.{0}) + 1))) < a.val.toOrd := hl a
    have he : Ordinal.ToType.mk a.val.toOrd = a.val :=
      Ordinal.ToType.mk.apply_symm_apply a.val
    have h' := Ordinal.ToType.mk.strictMono h
    rw [he] at h'
    exact h'
  let f : Index 1 → Index 1 := fun a ↦ if ha : a ∈ cofinalityOne then bound ⟨a, ha⟩ else a
  have hf : ∀ a ∈ cofinalityOne, f a < a := by
    intro a ha
    simpa only [f, dite_eq_left ha] using hbound ⟨a, ha⟩
  have hcof : Order.cof (Index 1) ≠ ℵ₀ := by
    rw [cof_index]
    exact (Cardinal.aleph0_lt_aleph.2 (by norm_num)).ne'
  obtain ⟨a, ha⟩ := exists_isStationary_preimage_singleton hcof isStationary_cofinalityOne hf
  obtain ⟨b, hab, hb, hbc⟩ := exists_cofinality_one_below_omegaTwo a.toOrd.property
  have hcb : ℵ₀ < b.cof := hbc ▸ Cardinal.aleph0_lt_aleph_one
  let edge : Plank := ⟨pairPoint b (Ordinal.omega 2) hb.le le_rfl hcb
    uncountable_cofinality_omegaTwo, pairPoint_mem_plank hb _ _ _⟩
  have hedge : edge ∈ V := hEV (by
    change ordinal (edge.val.coord 2) = Ordinal.omega 2
    dsimp only [edge]
    exact ordinal_pairPoint_two _ _ _ _ _ _)
  obtain ⟨edgeLower, hebox, hesub⟩ := exists_box_plank hV hedge
  have hel : ordinal (edgeLower 2) < Ordinal.omega 2 := by
    simpa only [edge, ordinal_pairPoint_two] using ordinal_lt_ordinal.2 ((hebox 2).1)
  let c : Index 1 := Ordinal.ToType.mk ⟨max b (ordinal (edgeLower 2)) + 1,
    (Cardinal.isSuccLimit_omega 2).add_one_lt (max_lt hb hel)⟩
  obtain ⟨d, hd, hcd⟩ := ha.isCofinal c
  have hd1 : d ∈ cofinalityOne := hd.1
  have hfd : f d = a := hd.2
  have hba : bound ⟨d, hd1⟩ = a := by simpa only [f, dite_eq_left hd1] using hfd
  have hlmax : max (ordinal (lower ⟨d, hd1⟩ 1)) (ordinal (lower ⟨d, hd1⟩ 2)) = a.toOrd := by
    have h := congrArg (fun z : Index 1 ↦ z.toOrd.val) hba
    simpa only [bound, Ordinal.ToType.toOrd, OrderIso.symm_apply_apply] using h
  have hcdo : max b (ordinal (edgeLower 2)) + 1 ≤ d.toOrd := by
    have h : (c.toOrd : Ordinal.{0}) ≤ d.toOrd := Ordinal.ToType.mk.symm.monotone hcd
    have he : (c.toOrd : Ordinal.{0}) = max b (ordinal (edgeLower 2)) + 1 := by
      simp only [c, Ordinal.ToType.toOrd, OrderIso.symm_apply_apply]
    rw [he] at h
    exact h
  have hbd : b < d.toOrd := (le_max_left _ _).trans_lt ((lt_add_one _).trans_le hcdo)
  have hled : ordinal (edgeLower 2) < d.toOrd :=
    (le_max_right _ _).trans_lt ((lt_add_one _).trans_le hcdo)
  have hdc : ℵ₀ < (d.toOrd : Ordinal.{0}).cof := hd1 ▸ Cardinal.aleph0_lt_aleph_one
  let y : Plank := ⟨pairPoint b d.toOrd hb.le d.toOrd.property.le hcb hdc,
    pairPoint_mem_plank hb _ _ _⟩
  have hyU : y ∈ U := by
    apply hsub ⟨d, hd1⟩ y
    change pairPoint b d.toOrd hb.le d.toOrd.property.le hcb hdc ∈
      box (lower ⟨d, hd1⟩) (plankDiagonal ⟨d, hd1⟩).val.coord
    refine pairPoint_mem_box (hbox ⟨d, hd1⟩) (plankDiagonal ⟨d, hd1⟩).property.2.2
      b d.toOrd hb.le d.toOrd.property.le hcb hdc ?_ ?_ ?_ ?_
    · exact ((le_max_left _ _).trans_eq hlmax).trans_lt hab
    · simpa only [plankDiagonal, ordinal_pairPoint_one] using hbd.le
    · exact (((le_max_right _ _).trans_eq hlmax).trans_lt hab).trans hbd
    · simp only [plankDiagonal, ordinal_pairPoint_two, le_refl]
  have hyV : y ∈ V := by
    apply hesub y
    change pairPoint b d.toOrd hb.le d.toOrd.property.le hcb hdc ∈ box edgeLower edge.val.coord
    refine pairPoint_mem_box hebox edge.property.2.2
      b d.toOrd hb.le d.toOrd.property.le hcb hdc ?_ ?_ ?_ ?_
    · simpa only [edge, ordinal_pairPoint_one] using ordinal_lt_ordinal.2 ((hebox 1).1)
    · simp only [edge, ordinal_pairPoint_one, le_refl]
    · exact hled
    · simpa only [edge, ordinal_pairPoint_two] using d.toOrd.property.le
  exact disjoint_left.1 hUV hyU hyV

/-- Rudin's space is not completely normal. -/
theorem not_completelyNormalSpace : ¬CompletelyNormalSpace Space := by
  intro h
  let := h
  exact not_normalSpace_plank inferInstance

end TopologyByExample.RudinDowker
end

/-! ## Reader-facing statements for Rudin's space -/

section
open Set

namespace TopologyByExample.RudinDowker

/-- The closed tails decrease to the empty set, but every sequence of open
neighbourhoods of them has a common point. -/
theorem closed_tail_obstruction :
    (∀ n, IsClosed (closedTail n)) ∧ Antitone closedTail ∧ (⋂ n, closedTail n) = ∅ ∧
      ∀ U : ℕ → Set Space, (∀ n, IsOpen (U n)) → (∀ n, closedTail n ⊆ U n) →
        (⋂ n, U n).Nonempty :=
  ⟨isClosed_closedTail, closedTail_antitone, iInter_closedTail, iInter_open_closedTail_nonempty⟩

end TopologyByExample.RudinDowker
end

/-! ## The complete arc space over Rudin's Dowker space -/

noncomputable section
namespace TopologyByExample

/-- The complete arc space over Rudin's Dowker space. -/
abbrev RudinArcSpace : Type := CompleteArcSpace RudinDowker.Space

namespace RudinArcSpace

/-- `RudinArcSpace` is nonempty. -/
theorem nonempty : Nonempty RudinArcSpace := inferInstance

/-- `RudinArcSpace` is nontrivial. -/
theorem nontrivial : Nontrivial RudinArcSpace := inferInstance

/-- `RudinArcSpace` is Hausdorff. -/
theorem t2Space : T2Space RudinArcSpace := inferInstance

/-- `RudinArcSpace` is normal. -/
theorem normalSpace : NormalSpace RudinArcSpace := inferInstance

/-- `RudinArcSpace` is not completely normal. -/
theorem not_completelyNormalSpace : ¬CompletelyNormalSpace RudinArcSpace :=
  CompleteArcSpace.not_completelyNormalSpace_of_not RudinDowker.not_completelyNormalSpace

/-- `RudinArcSpace` is not countably metacompact. -/
theorem not_countablyMetacompactSpace : ¬CountablyMetacompactSpace RudinArcSpace := by
  refine CompleteArcSpace.not_countablyMetacompactSpace_of_not fun h ↦ ?_
  let := h
  exact RudinDowker.not_countablyParacompactSpace
    countablyParacompactSpace_of_normal_countablyMetacompact

/-- `RudinArcSpace` is connected. -/
theorem connectedSpace : ConnectedSpace RudinArcSpace := inferInstance

/-- `RudinArcSpace` is preconnected. -/
theorem preconnectedSpace : PreconnectedSpace RudinArcSpace := inferInstance

/-- `RudinArcSpace` is locally path connected. -/
theorem locallyPathConnectedSpace : LocallyPathConnectedSpace RudinArcSpace := inferInstance

/-- `RudinArcSpace` is arc connected. -/
theorem injectivelyPathConnectedSpace : InjectivelyPathConnectedSpace RudinArcSpace := inferInstance

/-- `RudinArcSpace` is locally arc connected. -/
theorem locallyInjectivelyPathConnectedSpace : LocallyInjectivelyPathConnectedSpace RudinArcSpace
    := inferInstance

end RudinArcSpace

end TopologyByExample
end

/-! ## The complete Bernstein space over Rudin's Dowker space -/

noncomputable section
namespace TopologyByExample

/-- The complete Bernstein space over Rudin's Dowker space. -/
abbrev RudinBernsteinSpace : Type := CompleteBernsteinSpace RudinDowker.Space

namespace RudinBernsteinSpace

/-- `RudinBernsteinSpace` is nonempty. -/
theorem nonempty : Nonempty RudinBernsteinSpace := inferInstance

/-- `RudinBernsteinSpace` is nontrivial. -/
theorem nontrivial : Nontrivial RudinBernsteinSpace := inferInstance

/-- `RudinBernsteinSpace` is Hausdorff. -/
theorem t2Space : T2Space RudinBernsteinSpace := inferInstance

/-- `RudinBernsteinSpace` is normal. -/
theorem normalSpace : NormalSpace RudinBernsteinSpace := inferInstance

/-- `RudinBernsteinSpace` is not completely normal. -/
theorem not_completelyNormalSpace : ¬CompletelyNormalSpace RudinBernsteinSpace :=
  CompleteBernsteinSpace.not_completelyNormalSpace_of_not RudinDowker.not_completelyNormalSpace

/-- `RudinBernsteinSpace` is not countably metacompact. -/
theorem not_countablyMetacompactSpace : ¬CountablyMetacompactSpace RudinBernsteinSpace := by
  refine CompleteBernsteinSpace.not_countablyMetacompactSpace_of_not fun h ↦ ?_
  let := h
  exact RudinDowker.not_countablyParacompactSpace
    countablyParacompactSpace_of_normal_countablyMetacompact

/-- `RudinBernsteinSpace` is connected. -/
theorem connectedSpace : ConnectedSpace RudinBernsteinSpace := inferInstance

/-- `RudinBernsteinSpace` is preconnected. -/
theorem preconnectedSpace : PreconnectedSpace RudinBernsteinSpace := inferInstance

/-- `RudinBernsteinSpace` is locally connected. -/
theorem locallyConnectedSpace : LocallyConnectedSpace RudinBernsteinSpace := inferInstance

/-- `RudinBernsteinSpace` is totally path disconnected. -/
theorem totallyPathDisconnectedSpace : TotallyPathDisconnectedSpace RudinBernsteinSpace :=
  inferInstance

/-- `RudinBernsteinSpace` is not strongly connected. -/
theorem not_stronglyConnectedSpace : ¬StronglyConnectedSpace RudinBernsteinSpace :=
  CompleteBernsteinSpace.not_stronglyConnectedSpace

/-- `RudinBernsteinSpace` is not biconnected. -/
theorem not_biconnectedSpace : ¬BiconnectedSpace RudinBernsteinSpace :=
  CompleteBernsteinSpace.not_biconnectedSpace

end RudinBernsteinSpace

end TopologyByExample
end

/-! ## Additional properties of Rudin's realcompactification -/

noncomputable section
open Set Topology
open scoped Cardinal Ordinal
open TopologyByExample.RudinDowker

namespace TopologyByExample.RudinRealcompactification

/-- Every coordinate has ordinal value at least `ω₁`. -/
theorem omegaOne_le_ordinal (x : Space) (n : ℕ) : ω₁ ≤ ordinal (x.coord n) := by
  simpa only [Cardinal.ord_aleph] using
    (Cardinal.ord_le.2 (Cardinal.aleph_one_le_iff.2
      ((x.cofinalities n).trans_le (Ordinal.cof_le_card _))))

/-- The least point of the original space remains isolated in the realcompactification. -/
theorem isOpen_singleton_constantOmegaOne :
    IsOpen ({inclusion constantOmegaOne} : Set Space) := by
  have he : box zero constantOmegaOne.coord = {inclusion constantOmegaOne} := by
    apply Subset.antisymm
    · intro x hx
      apply mem_singleton_iff.2
      apply Space.ext
      funext n
      apply ordinal_injective
      apply le_antisymm
      · exact ordinal_le_ordinal.2 ((hx n).2)
      · simpa only [inclusion, constantOmegaOne, ordinal_coordinate] using omegaOne_le_ordinal x n
    · exact singleton_subset_iff.2 (mem_box_zero_self (inclusion constantOmegaOne))
  exact he ▸ isOpen_box zero constantOmegaOne.coord

instance : HasIsolatedPoint Space :=
  ⟨⟨inclusion constantOmegaOne, isOpen_singleton_constantOmegaOne⟩⟩

instance : Infinite Space := Infinite.of_injective inclusion inclusion_injective

instance : Nontrivial Space := inferInstance

/-- The realcompactification is not scattered, since the original space is not scattered. -/
theorem not_scatteredSpace : ¬ScatteredSpace Space := by
  intro h
  let := h
  exact RudinDowker.not_scatteredSpace
    (ScatteredSpace.of_injective inclusion_injective isEmbedding_inclusion.continuous)

/-- The realcompactification is not hereditarily normal. -/
theorem not_completelyNormalSpace : ¬CompletelyNormalSpace Space := by
  intro h
  let := h
  exact RudinDowker.not_completelyNormalSpace isEmbedding_inclusion.isInducing.completelyNormalSpace

/-- The realcompactification fails the countable chain condition. -/
theorem not_countableChainCondition :
    ¬∀ S : Set (Set Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable :=
  fun h ↦ RudinDowker.not_countableChainCondition
    (ccc_of_isDenseInducing isDenseEmbedding_inclusion.isDenseInducing h)

/-- The realcompactification is not extremally disconnected. -/
theorem not_extremallyDisconnected : ¬ExtremallyDisconnected Space := by
  intro h
  let := h
  exact RudinDowker.not_extremallyDisconnected
    (extremallyDisconnected_of_isDenseInducing isDenseEmbedding_inclusion.isDenseInducing)

end TopologyByExample.RudinRealcompactification
end

/-! ## An uncountable open partition of Rudin's realcompactification -/

noncomputable section
open Set Topology TopologicalSpace
open scoped Cardinal Ordinal
open TopologyByExample.RudinDowker

namespace TopologyByExample.RudinRealcompactification

/-- The two zeroth-coordinate choices used in the binary encoding. -/
def binaryInput (b : Bool) : Coordinate 0 := if b then constantOmegaOne.coord 0 else zero 0

/-- Encode every binary sequence with all coordinate cofinalities equal to `ℵ₁`. -/
def binaryPoint (s : ℕ → Bool) : Space where
  coord
    | 0 => constantOmegaOne.coord 0
    | n + 1 => coordinate (n + 1) (inflate (ordinal (binaryInput (s n))))
        (by simpa only [Nat.cast_add, Nat.cast_one, add_assoc, one_add_one_eq_two] using
          (inflate_lt_next (Nat.zero_le n) (binaryInput (s n))).le)
  cofinalities := by
    intro n
    cases n with
    | zero => exact RudinDowker.uncountable_cofinality constantOmegaOne 0
    | succ n => simpa only [ordinal_coordinate, cof_inflate] using Cardinal.aleph0_lt_aleph_one

/-- Read the coordinates above the least allowed value. -/
def binaryPattern (x : Space) (n : ℕ) : Bool :=
  decide (constantOmegaOne.coord (n + 1) < x.coord (n + 1))

/-- The binary encoding realises its prescribed pattern. -/
theorem binaryPattern_binaryPoint (s : ℕ → Bool) : binaryPattern (binaryPoint s) = s := by
  funext n
  simp only [binaryPattern, binaryPoint, ← ordinal_lt_ordinal, ordinal_coordinate,
    constantOmegaOne]
  cases hs : s n with
  | false => simp [binaryInput, zero, ordinal_coordinate, inflate]
  | true =>
    have h : ω₁ < inflate ω₁ := by
      simpa only [inflate, zero_add, mul_one] using inflate_strictMono (Ordinal.omega_pos 1)
    simp only [binaryInput, ↓reduceIte, constantOmegaOne,
      ordinal_coordinate, h, decide_true]

/-- Every binary sequence occurs as a coordinate-cut pattern. -/
theorem binaryPattern_surjective : Function.Surjective binaryPattern :=
  fun s ↦ ⟨binaryPoint s, binaryPattern_binaryPoint s⟩

/-- Every fibre of the pattern map is open. -/
theorem isOpen_binaryPattern_fiber (s : ℕ → Bool) : IsOpen (binaryPattern ⁻¹' {s}) := by
  have he : binaryPattern ⁻¹' {s} = ⋂ n,
      if s n then {x : Space | x.coord (n + 1) ≤ constantOmegaOne.coord (n + 1)}ᶜ
      else {x : Space | x.coord (n + 1) ≤ constantOmegaOne.coord (n + 1)} := by
    ext x
    simp only [mem_preimage, mem_singleton_iff, funext_iff, mem_iInter, binaryPattern]
    apply forall_congr'
    intro n
    cases s n <;> simp
  rw [he]
  apply PSpace.isOpen_iInter
  intro n
  split_ifs
  · exact (isClopen_coordinate_le (n + 1) (constantOmegaOne.coord (n + 1))).compl.isOpen
  · exact (isClopen_coordinate_le (n + 1) (constantOmegaOne.coord (n + 1))).isOpen

/-- Rudin's realcompactification is not Lindelöf. -/
theorem not_lindelofSpace : ¬LindelofSpace Space := by
  intro h
  let := h
  let : TopologicalSpace (ℕ → Bool) := ⊥
  let : DiscreteTopology (ℕ → Bool) := ⟨rfl⟩
  have hc : Continuous binaryPattern :=
    (IsLocallyConstant.iff_isOpen_fiber.2 isOpen_binaryPattern_fiber).continuous
  let : LindelofSpace (ℕ → Bool) :=
    LindelofSpace.of_continuous_surjective hc binaryPattern_surjective
  have he : Cardinal.mk (ℕ → Bool) = Cardinal.continuum := by
    simp only [Cardinal.mk_arrow, Cardinal.mk_bool, Cardinal.mk_nat, Cardinal.lift_id,
      Cardinal.two_power_aleph0]
  have : Countable (ℕ → Bool) := countable_of_Lindelof_of_discrete
  have hcount := Cardinal.mk_le_aleph0 (α := ℕ → Bool)
  rw [he] at hcount
  exact Cardinal.aleph0_lt_continuum.not_ge hcount

end TopologyByExample.RudinRealcompactification
end

/-! ## Exact statements for Rudin's realcompactification -/

noncomputable section
namespace TopologyByExample.RudinRealcompactification

/-- Every original real-valued continuous function extends uniquely. -/
theorem exists_unique_real_extension (f : C(RudinDowker.Space, ℝ)) :
    ∃! g : C(Space, ℝ), ∀ x, g (inclusion x) = f x :=
  ⟨realExtension f, realExtension_inclusion f, fun g hg ↦ real_extension_unique f g hg⟩

/-- The actual Hewitt identification preserves every original point. -/
theorem hewitt_identification :
    ∃ e : Space ≃ₜ HewittRealcompactification RudinDowker.Space,
      ∀ x, e (inclusion x) = HewittRealcompactification.unit x :=
  ⟨hewittHomeomorph, hewittHomeomorph_inclusion⟩

end TopologyByExample.RudinRealcompactification
end

end

end _Consolidated_006

-- Source: TopologyByExample.Spaces.DispersionTailRudinDowker
section _Consolidated_007

/-!
# The dispersion tail over Rudin's Dowker space

Applying `TopologyByExample.DispersionTail` to `TopologyByExample.RudinDowker.Space` produces a
ZFC example of a `T₀`, non-`T₁`, non-normal, strongly connected, non-scattered, non-countably
metacompact space with a closed dispersion point that is neither locally connected nor path
connected.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample

/-- The dispersion tail over Rudin's Dowker space. -/
abbrev DispersionTailRudinDowker : Type := DispersionTail RudinDowker.Space

namespace DispersionTailRudinDowker

private theorem totallySeparatedSpace_rudin : TotallySeparatedSpace RudinDowker.Space := by
  refine ⟨fun x _ y _ hxy ↦ ?_⟩
  have hne : ∃ n : ℕ, x.coord n ≠ y.coord n := by
    by_contra hall
    push Not at hall
    exact hxy (RudinDowker.Space.ext (funext hall))
  obtain ⟨n, hn⟩ := hne
  rcases lt_or_gt_of_ne hn with hlt | hgt
  · have hcl := RudinDowker.isClopen_coordinate_le n (x.coord n)
    refine ⟨{z : RudinDowker.Space | z.coord n ≤ x.coord n},
      {z : RudinDowker.Space | z.coord n ≤ x.coord n}ᶜ,
      hcl.isOpen, hcl.isClosed.isOpen_compl,
      show x.coord n ≤ x.coord n from le_rfl,
      show ¬y.coord n ≤ x.coord n from not_le.mpr hlt,
      by simp, disjoint_compl_right⟩
  · have hcl := RudinDowker.isClopen_coordinate_le n (y.coord n)
    refine ⟨{z : RudinDowker.Space | z.coord n ≤ y.coord n}ᶜ,
      {z : RudinDowker.Space | z.coord n ≤ y.coord n},
      hcl.isClosed.isOpen_compl, hcl.isOpen,
      show ¬x.coord n ≤ y.coord n from not_le.mpr hgt,
      show y.coord n ≤ y.coord n from le_rfl,
      by simp, disjoint_compl_left⟩

/-- `DispersionTailRudinDowker` is nonempty. -/
theorem nonempty : Nonempty DispersionTailRudinDowker := inferInstance

/-- `DispersionTailRudinDowker` is nontrivial. -/
theorem nontrivial : Nontrivial DispersionTailRudinDowker := inferInstance

/-- `DispersionTailRudinDowker` is `T₀`. -/
theorem t0Space : T0Space DispersionTailRudinDowker := inferInstance

/-- `DispersionTailRudinDowker` is not `T₁`. -/
theorem not_t1Space : ¬T1Space DispersionTailRudinDowker := DispersionTail.not_t1Space

/-- `DispersionTailRudinDowker` is not normal. -/
theorem not_normalSpace : ¬NormalSpace DispersionTailRudinDowker :=
  DispersionTail.not_normalSpace

/-- `DispersionTailRudinDowker` has a closed point. -/
theorem hasClosedPoint : HasClosedPoint DispersionTailRudinDowker := inferInstance

/-- `DispersionTailRudinDowker` is strongly connected. -/
theorem stronglyConnectedSpace : StronglyConnectedSpace DispersionTailRudinDowker :=
  inferInstance

/-- `DispersionTailRudinDowker` has a dispersion point. -/
theorem hasDispersionPoint : HasDispersionPoint DispersionTailRudinDowker := by
  let _ := totallySeparatedSpace_rudin
  infer_instance

/-- `DispersionTailRudinDowker` is not locally connected. -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace DispersionTailRudinDowker := by
  let _ := totallySeparatedSpace_rudin
  exact DispersionTail.not_locallyConnectedSpace

/-- `DispersionTailRudinDowker` is not path connected. -/
theorem not_pathPreconnectedSpace : ¬PathPreconnectedSpace DispersionTailRudinDowker := by
  let _ := totallySeparatedSpace_rudin
  exact DispersionTail.not_pathPreconnectedSpace

/-- `DispersionTailRudinDowker` is not scattered. -/
theorem not_scatteredSpace : ¬ScatteredSpace DispersionTailRudinDowker :=
  fun h ↦ RudinDowker.not_scatteredSpace (DispersionTail.scatteredSpace_iff.mp h)

/-- `DispersionTailRudinDowker` is not countably metacompact. -/
theorem not_countablyMetacompactSpace :
    ¬CountablyMetacompactSpace DispersionTailRudinDowker := by
  refine DispersionTail.not_countablyMetacompactSpace_of_not fun h ↦ ?_
  let := h
  exact RudinDowker.not_countablyParacompactSpace
    countablyParacompactSpace_of_normal_countablyMetacompact

end DispersionTailRudinDowker

end TopologyByExample

end

end _Consolidated_007

-- Source: TopologyByExample.Spaces.TaggedHeights
section _Consolidated_008

/-!
# Tagged heights over the Hofmann–Lawson space

Replace each vertical fiber with a sequence of admissible heights meeting
every interval, repeating every chosen height infinitely often. At a point,
pull back a neighbourhood of the corresponding height and delete all earlier
terms of its own fiber. This separates successive occurrences of the same
height, while each deletion is finite.

The way-below relation lifts because basic neighbourhoods omit only finitely
many points of the corresponding inverse images. A late copy of the lower
of two witness heights makes the intersection argument work.

The height selection adapts the Hofmann–Lawson construction by Antigravity
under the direction of David R. MacIver. The finite-cover argument adapts
Lucas Wiman's T1CoreCompactCopies (Codex and Claude). The compactness
criterion comes from David R. MacIver's CoreCompactPower (Codex).
Codex (OpenAI GPT-6) wrote this file under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.TaggedHeights

/-- Horizontal coordinates. -/
abbrev Base := Set.Icc (0 : ℝ) 1

/-- A coordinate together with a position in its sequence. -/
@[ext] structure Point where
  /-- The fiber. -/
  base : Base
  /-- Position in that fiber. -/
  tag : ℕ

namespace Point

private theorem exists_matching_lowerOpenUnit (x : ℝ) {a b : ℝ} (ha : 0 ≤ a) (hab : a < b)
    (hb : b ≤ 1) :
    ∃ y : LowerOpenUnit, a < y.val.val ∧ y.val.val < b ∧
      (x ∈ hofmannLawsonDiagSet ↔ ∃ q : ℚ, (q : ℝ) = y.val.val) := by
  by_cases hx : x ∈ hofmannLawsonDiagSet
  · obtain ⟨q, haq, hqb⟩ := exists_rat_btwn hab
    exact ⟨⟨⟨(q : ℝ), lt_of_le_of_lt ha haq, lt_of_lt_of_le hqb hb⟩⟩, haq, hqb,
      ⟨fun _ ↦ ⟨q, rfl⟩, fun _ ↦ hx⟩⟩
  · obtain ⟨r, hirr, har, hrb⟩ := exists_irrational_btwn hab
    exact ⟨⟨⟨r, lt_of_le_of_lt ha har, lt_of_lt_of_le hrb hb⟩⟩, har, hrb,
      ⟨fun h ↦ (hx h).elim, fun h ↦ (hirr h).elim⟩⟩

theorem select (x : Base) (q : ℚ × ℚ) :
    ∃ p : HofmannLawsonSpace, p.val.1 = x ∧
      (0 ≤ (q.1 : ℝ) → (q.1 : ℝ) < q.2 → (q.2 : ℝ) ≤ 1 →
        (q.1 : ℝ) < p.val.2.val.val ∧ p.val.2.val.val < q.2) := by
  by_cases h : 0 ≤ (q.1 : ℝ) ∧ (q.1 : ℝ) < q.2 ∧ (q.2 : ℝ) ≤ 1
  · obtain ⟨y, ha, hb, hy⟩ := exists_matching_lowerOpenUnit x h.1 h.2.1 h.2.2
    exact ⟨⟨(x, y), hy⟩, rfl, fun _ _ _ ↦ ⟨ha, hb⟩⟩
  obtain ⟨y, _, _, hy⟩ := exists_matching_lowerOpenUnit x le_rfl zero_lt_one le_rfl
  exact ⟨⟨(x, y), hy⟩, rfl, fun ha hab hb ↦ (h ⟨ha, hab, hb⟩).elim⟩

/-- Enumerate rational endpoint pairs, with a separate coordinate for repetitions. -/
def code : ℕ ≃ (ℚ × ℚ) × ℕ := nonempty_equiv_of_countable.some

/-- Projection onto the selected heights. -/
def proj (x : Point) := (select x.base (code x.tag).1).choose

@[simp] theorem proj_base (x : Point) : x.proj.val.1 = x.base :=
  (select _ _).choose_spec.1

theorem repeat_above (x : Point) (m : ℕ) :
    ∃ y : Point, m < y.tag ∧ y.proj = x.proj := by
  let f (n : ℕ) := code.symm ((code x.tag).1, n)
  have hi : Function.Injective f := fun _ _ h ↦ congrArg Prod.snd (code.symm.injective h)
  obtain ⟨_, ⟨k, rfl⟩, hk⟩ := (infinite_range_of_injective hi).exists_gt m
  exact ⟨⟨x.base, f k⟩, hk, by simp [proj, f]⟩

theorem interval (x : Base) {a b : ℝ} (ha : 0 ≤ a) (hab : a < b) (hb : b ≤ 1) :
    ∃ y : Point, y.base = x ∧ a < y.proj.val.2.val.val ∧ y.proj.val.2.val.val < b := by
  obtain ⟨u, hu, hub⟩ := exists_rat_btwn hab
  obtain ⟨v, huv, hv⟩ := exists_rat_btwn hub
  have h := (select x (u, v)).choose_spec.2 (ha.trans hu.le) huv (hv.le.trans hb)
  refine ⟨⟨x, code.symm ((u, v), 0)⟩, rfl, ?_⟩
  simpa only [proj, Equiv.apply_symm_apply] using And.intro (hu.trans h.1) (h.2.trans hv)

/-- At a fixed base remove an initial segment. -/
def tail (b : Base) (n : ℕ) : Set Point := {y | y.base = b → n ≤ y.tag}

theorem finite_compl_tail (b : Base) (n : ℕ) : (tail b n)ᶜ.Finite := by
  refine ((finite_Iio n).image (Point.mk b)).subset fun y hy ↦ ?_
  have h : ¬(y.base = b → n ≤ y.tag) := hy
  push Not at h
  exact ⟨y.tag, h.2, Point.ext h.1.symm rfl⟩

/-- A basic neighbourhood about a point. -/
def patch (x : Point) (U : Set HofmannLawsonSpace) := proj ⁻¹' U ∩ tail x.base x.tag

instance : TopologicalSpace Point where
  IsOpen V := ∀ x ∈ V, ∃ U, IsOpen U ∧ x.proj ∈ U ∧ x.patch U ⊆ V
  isOpen_univ _ _ := ⟨univ, isOpen_univ, trivial, subset_univ _⟩
  isOpen_inter _ _ hv hw x hx := by
    obtain ⟨U, hu, hxU, hU⟩ := hv x hx.1
    obtain ⟨V, hv, hxV, hV⟩ := hw x hx.2
    exact ⟨_, hu.inter hv, ⟨hxU, hxV⟩, fun _ hy ↦
      ⟨hU ⟨hy.1.1, hy.2⟩, hV ⟨hy.1.2, hy.2⟩⟩⟩
  isOpen_sUnion _ h x hx := by
    obtain ⟨U, hu, hxU⟩ := mem_sUnion.mp hx
    obtain ⟨V, hv, hxV, hs⟩ := h U hu x hxU
    exact ⟨_, hv, hxV, hs.trans (subset_sUnion_of_mem hu)⟩

theorem continuous_proj : Continuous proj :=
  continuous_def.mpr fun U hu _ hx ↦ ⟨U, hu, hx, inter_subset_left⟩

theorem isOpen_tail (b : Base) (n : ℕ) : IsOpen (tail b n) := by
  intro x hx
  by_cases he : x.base = b
  · exact ⟨univ, isOpen_univ, trivial, fun y hy h ↦ (hx he).trans (hy.2 (h.trans he.symm))⟩
  have hc : Continuous (fun p : HofmannLawsonSpace ↦ p.val.1) :=
    continuous_fst.comp HofmannLawsonSpace.isEmbedding_val.continuous
  refine ⟨_, (isClosed_singleton (x := b)).isOpen_compl.preimage hc, ?_, ?_⟩
  · simpa using he
  · intro y hy h
    have hn : y.proj.val.1 ≠ b := hy.1
    exact (hn (y.proj_base.trans h)).elim

theorem isOpen_patch (x : Point) {U : Set HofmannLawsonSpace} (hu : IsOpen U) :
    IsOpen (x.patch U) := (hu.preimage continuous_proj).inter (isOpen_tail _ _)

instance : TDSpace Point where
  isLocallyClosed_singleton x := by
    refine ⟨_, _, isOpen_tail x.base x.tag, (isOpen_tail x.base (x.tag+1)).isClosed_compl, ?_⟩
    ext y
    simp only [mem_singleton_iff, mem_inter_iff, mem_compl_iff, tail, mem_ofPred_eq,
      not_imp, not_le]
    exact ⟨fun h ↦ by subst y; simp, fun h ↦
      Point.ext h.2.1 (le_antisymm (Nat.le_of_lt_succ h.2.2) (h.1 h.2.1))⟩

instance : T0Space Point := t0Space_of_tdSpace

instance : FirstCountableTopology Point where
  nhds_generated_countable x := by
    obtain ⟨B, hc, -, hb⟩ := exists_countable_basis HofmannLawsonSpace
    have : Countable B := hc
    have h : (𝓝 x).HasBasis (fun V : B ↦ x.proj ∈ V.val) (fun V ↦ x.patch V.val) := by
      constructor
      intro N
      constructor
      · intro hn
        obtain ⟨W, hw, ho, hx⟩ := mem_nhds_iff.mp hn
        obtain ⟨U, hu, hxu, hsub⟩ := ho x hx
        obtain ⟨V, hv, hxv, hvu⟩ := hb.exists_subset_of_mem_open hxu hu
        exact ⟨⟨V, hv⟩, hxv, fun y hy ↦ hw (hsub ⟨hvu hy.1, hy.2⟩)⟩
      · rintro ⟨V, hx, hsub⟩
        exact Filter.mem_of_superset ((isOpen_patch x (hb.isOpen V.property)).mem_nhds
          ⟨hx, fun _ ↦ le_rfl⟩) hsub
    exact h.isCountablyGenerated

private theorem base_uncountable : ¬Countable Base := by
  intro _
  have h := Cardinal.mk_le_aleph0 (α := Base)
  rw [Cardinal.mk_Icc_real zero_lt_one] at h
  exact Cardinal.aleph0_lt_continuum.not_ge h

theorem not_countable : ¬Countable Point :=
  fun _ ↦ base_uncountable (Function.Injective.countable (f := fun b ↦ Point.mk b 0)
    fun _ _ h ↦ congrArg base h)

/-- A pair of basis elements, one upstairs and one downstairs, can witness
the deletion of the zeroth term of at most one fiber. -/
theorem not_second : ¬SecondCountableTopology Point := by
  intro _
  obtain ⟨A, ha, -, hA⟩ := exists_countable_basis Point
  obtain ⟨B, hb, -, hB⟩ := exists_countable_basis HofmannLawsonSpace
  have : Countable A := ha
  have : Countable B := hb
  have pick (b : Base) : ∃ p : A × B, proj ⟨b, 0⟩ ∈ p.2.val ∧
      Point.mk b 0 ∉ p.1.val ∧ ∀ y : Point, y.proj ∈ p.2.val → y.base ≠ b → y ∈ p.1.val := by
    obtain ⟨x, hx, he⟩ := repeat_above ⟨b, 0⟩ 0
    have xb : x.base = b := x.proj_base.symm.trans ((congrArg (fun p ↦ p.val.1) he).trans
      (proj_base ⟨b, 0⟩))
    obtain ⟨U, hu, hxu, hs⟩ := hA.exists_subset_of_mem_open
      (show x ∈ tail b 1 from fun _ ↦ hx) (isOpen_tail _ _)
    obtain ⟨O, ho, hxo, hw⟩ := hA.isOpen hu x hxu
    obtain ⟨V, hv, hxv, hvo⟩ := hB.exists_subset_of_mem_open hxo ho
    exact ⟨(⟨U, hu⟩, ⟨V, hv⟩), he ▸ hxv, fun h ↦ Nat.not_succ_le_zero 0 (hs h rfl),
      fun _ hy hn ↦ hw ⟨hvo hy, fun h ↦ (hn (h.trans xb)).elim⟩⟩
  choose f hf using pick
  apply base_uncountable
  refine Function.Injective.countable (f := f) ?_
  intro a b h
  by_contra hn
  have ha := hf a
  rw [h] at ha
  exact ha.2.1 ((hf b).2.2 _ ha.1 hn)

theorem spec_iff {x y : Point} : SpecLE x y ↔ SpecLE x.proj y.proj ∧ x.tag ≤ y.tag := by
  constructor
  · intro h
    have hp := SpecLE.map continuous_proj h
    have hb := (HofmannLawsonSpace.specLE_iff.mp hp).1
    rw [proj_base, proj_base] at hb
    exact ⟨hp, specLE_iff_forall_isOpen.mp h _ (isOpen_tail x.base x.tag)
      (fun _ ↦ le_rfl) hb.symm⟩
  · rintro ⟨hp, ht⟩
    refine specLE_iff_forall_isOpen.mpr fun V hv hx ↦ ?_
    obtain ⟨U, hu, hx, hs⟩ := hv x hx
    exact hs ⟨specLE_iff_forall_isOpen.mp hp U hu hx, fun _ ↦ ht⟩

/-- Every point of an old open lies below a selected height in it in
numerical order, so it lies above that height in the specialization order. -/
theorem lift_open {U : Set HofmannLawsonSpace} (hu : IsOpen U)
    {p : HofmannLawsonSpace} (hp : p ∈ U) (n : ℕ) :
    ∃ x : Point, n < x.tag ∧ x.proj ∈ U ∧ SpecLE x.proj p := by
  obtain ⟨W, hw, rfl⟩ := isOpen_induced_iff.mp hu
  obtain ⟨V, O, -, ho, hv, hpO, hsub⟩ := isOpen_prod_iff.mp hw p.val.1 p.val.2 hp
  obtain ⟨a, ha, rfl⟩ := LowerOpenUnit.isOpen_iff.mp ho
  obtain ⟨x, hx, hlt, hxa⟩ := interval p.val.1 p.val.2.val.property.1.le hpO ha.2
  obtain ⟨y, hy, he⟩ := x.repeat_above n
  refine ⟨y, hy, ?_⟩
  rw [he]
  exact ⟨hsub ⟨(x.proj_base.trans hx).symm ▸ hv, hxa⟩,
    HofmannLawsonSpace.specLE_iff.mpr ⟨x.proj_base.trans hx, hlt.le⟩⟩

theorem not_d : ¬DSpace Point := by
  intro hd
  let x : Point := ⟨⟨0, le_rfl, zero_le_one⟩, 0⟩
  let D := {y : Point | y.proj = x.proj}
  have hdir : DirectedOn SpecLE D := by
    intro a ha b hb
    obtain ⟨y, hy, he⟩ := x.repeat_above (max a.tag b.tag)
    refine ⟨y, he, spec_iff.mpr ⟨?_, (le_max_left _ _).trans hy.le⟩,
      spec_iff.mpr ⟨?_, (le_max_right _ _).trans hy.le⟩⟩
    · rw [he, show a.proj = x.proj from ha]
      exact specLE_refl _
    · rw [he, show b.proj = x.proj from hb]
      exact specLE_refl _
  obtain ⟨s, hs, -⟩ := hd.exists_lub_and_mem_closure D ⟨x, rfl⟩ hdir
  obtain ⟨y, hy, he⟩ := x.repeat_above s.tag
  exact hy.not_ge (spec_iff.mp (hs.1 y he)).2

/-- Images of basic neighbourhoods recover the original open after saturation. -/
theorem saturation_patch (x : Point) {U : Set HofmannLawsonSpace} (hu : IsOpen U) :
    saturation (proj '' x.patch U) = U := by
  refine subset_antisymm (fun p hp ↦ hp U ⟨hu, image_subset_iff.mpr inter_subset_left⟩) ?_
  intro p hp
  obtain ⟨y, hy, he, hs⟩ := lift_open hu hp x.tag
  exact mem_saturation_iff.mpr ⟨_, ⟨y, ⟨he, fun _ ↦ hy.le⟩, rfl⟩, hs⟩

theorem not_baire : ¬BaireSpace Point := by
  intro _
  apply HofmannLawsonSpace.not_baireSpace
  constructor
  intro f ho hd
  have h (n : ℕ) : Dense (proj ⁻¹' f n) := by
    refine dense_iff_inter_open.mpr ?_
    rintro V hv ⟨x, hx⟩
    obtain ⟨U, hu, hxu, hs⟩ := hv x hx
    obtain ⟨p, hp⟩ := dense_iff_inter_open.mp (hd n) U hu ⟨_, hxu⟩
    obtain ⟨y, hy, hm, -⟩ := lift_open (hu.inter (ho n)) hp x.tag
    exact ⟨y, hs ⟨hm.1, fun _ ↦ hy.le⟩, hm.2⟩
  have hi := BaireSpace.baire_property _ (fun n ↦ (ho n).preimage continuous_proj) h
  refine dense_iff_inter_open.mpr ?_
  rintro U hu ⟨p, hp⟩
  obtain ⟨x, -, hx, -⟩ := lift_open hu hp 0
  obtain ⟨y, hy, hyf⟩ := dense_iff_inter_open.mp hi _ (hu.preimage continuous_proj) ⟨x, hx⟩
  exact ⟨y.proj, hy, mem_iInter.mpr fun n ↦ mem_iInter.mp hyf n⟩

theorem not_compact : ¬CompactSpace Point := by
  intro _
  apply HofmannLawsonSpace.not_compactSpace
  have h : saturation (proj '' (univ : Set Point)) = univ := by
    refine eq_univ_of_forall fun p ↦ ?_
    obtain ⟨x, _, _, hx⟩ := lift_open isOpen_univ (mem_univ p) 0
    exact mem_saturation_iff.mpr ⟨_, ⟨x, trivial, rfl⟩, hx⟩
  exact ⟨h ▸ IsCompact.saturation (isCompact_univ.image continuous_proj)⟩

/-- Compact neighbourhoods upstairs would supply compact neighbourhoods
downstairs by projecting and saturating. -/
theorem not_locallyCompact : ¬LocallyCompactSpace Point := by
  intro _
  apply HofmannLawsonSpace.not_locallyCompactSpace
  constructor
  intro p N hn
  obtain ⟨U, hUN, hu, hp⟩ := mem_nhds_iff.mp hn
  obtain ⟨x, _, hx, he⟩ := lift_open hu hp 0
  obtain ⟨K, hk, hku, hc⟩ := LocallyCompactSpace.local_compact_nhds x _
    ((hu.preimage continuous_proj).mem_nhds hx)
  refine ⟨saturation (proj '' K), ?_, fun y hy ↦ hUN (hy U ⟨hu, image_subset_iff.mpr hku⟩),
    IsCompact.saturation (hc.image continuous_proj)⟩
  obtain ⟨W, hwk, hw, hxw⟩ := mem_nhds_iff.mp hk
  obtain ⟨V, hv, hxv, hs⟩ := hw x hxw
  refine Filter.mem_of_superset (hv.mem_nhds
    (specLE_iff_forall_isOpen.mp he _ hv hxv)) ?_
  intro y hy O ho
  have h : y ∈ saturation (proj '' x.patch V) := by rwa [saturation_patch x hv]
  exact h O ⟨ho.1, (image_mono (hs.trans hwk)).trans ho.2⟩

theorem not_scott : ¬ScottTopologySpace Point := by
  intro _
  have : AlexandrovDiscrete Point := alexandrovDiscrete_of_tdSpace_of_scott
  have : BSpace Point := bSpace_of_alexandrovDiscrete
  have : CSpace Point := cSpace_of_bSpace
  exact not_locallyCompact locallyCompactSpace_of_cSpace

private theorem compact_iff_wayBelowOpen_self {X : Type} [TopologicalSpace X] {S : Set X} :
    IsCompact S ↔ WayBelowOpen S S := by
  classical
  constructor
  · intro hs
    refine ⟨subset_rfl, fun 𝒰 ho hc ↦ ?_⟩
    obtain ⟨F, hF, hf, h⟩ := hs.elim_finite_subcover_image ho
      (by simpa only [sUnion_eq_biUnion] using hc)
    exact ⟨F, hF, hf, by simpa only [sUnion_eq_biUnion] using h⟩
  · intro h
    apply isCompact_of_finite_subcover
    intro ι U ho hc
    obtain ⟨F, hF, hf, hsub⟩ := h.2 (range U)
      (by rintro _ ⟨i, rfl⟩; exact ho i) (by rwa [sUnion_range])
    choose f hfe using fun A : F ↦ hF A.property
    have : Finite F := hf.to_subtype
    refine ⟨(finite_range f).toFinset, fun x hx ↦ ?_⟩
    obtain ⟨B, hb, hxb⟩ := hsub hx
    exact mem_iUnion₂.mpr ⟨f ⟨B, hb⟩, by simp, by rwa [hfe]⟩

private theorem pull {S T : Set Point} {V U : Set HofmannLawsonSpace}
    (hst : S ⊆ T) (hv : proj '' S ⊆ V) (hu : U ⊆ saturation (proj '' T))
    (hVU : WayBelowOpen V U) : WayBelowOpen S T := by
  classical
  refine ⟨hst, ?_⟩
  intro 𝒰 hopen hcov
  let 𝒜 : Set (Set HofmannLawsonSpace) := {O | IsOpen O ∧ ∃ W ∈ 𝒰, ∃ E : Set Point,
    E.Finite ∧ proj ⁻¹' O \ E ⊆ W}
  have cover : U ⊆ ⋃₀ 𝒜 := by
    intro p hp
    obtain ⟨_, ⟨x, hx, rfl⟩, hs⟩ := mem_saturation_iff.mp (hu hp)
    obtain ⟨W, hw, hxw⟩ := hcov hx
    obtain ⟨O, ho, hxo, hsub⟩ := hopen W hw x hxw
    refine ⟨O, ⟨ho, W, hw, _, finite_compl_tail x.base x.tag, ?_⟩,
      specLE_iff_forall_isOpen.mp hs _ ho hxo⟩
    exact fun _ hy ↦ hsub ⟨hy.1, not_not.mp hy.2⟩
  obtain ⟨B, hBA, hB, hVB⟩ := hVU.2 𝒜 (fun _ h ↦ h.1) cover
  have : Finite B := hB.to_subtype
  choose W hw E he hEW using fun O : B ↦ (hBA O.property).2
  -- The finitely many points that the chosen members may miss are covered one at a time.
  let R := S ∩ ⋃ i : B, E i
  have hR : R.Finite := (finite_iUnion he).subset inter_subset_right
  have : Finite R := hR.to_subtype
  choose extra hExtra hxExtra using fun p : R ↦ hcov (hst p.property.1)
  refine ⟨range W ∪ range extra, union_subset ?_ ?_,
    (finite_range W).union (finite_range extra), fun p hp ↦ ?_⟩
  · rintro _ ⟨i, rfl⟩
    exact hw i
  · rintro _ ⟨i, rfl⟩
    exact hExtra i
  · by_cases hr : p ∈ R
    · exact ⟨extra ⟨p, hr⟩, Or.inr (mem_range_self _), hxExtra ⟨p, hr⟩⟩
    · obtain ⟨O, hO, hpO⟩ := hVB (hv (mem_image_of_mem _ hp))
      let i : B := ⟨O, hO⟩
      exact ⟨W i, Or.inl (mem_range_self _), hEW i ⟨hpO, fun h ↦ hr ⟨hp, mem_iUnion.2 ⟨i, h⟩⟩⟩⟩

instance : CoreCompactSpace Point where
  exists_wayBelowOpen W hw x hx := by
    obtain ⟨U, hu, hxu, hsub⟩ := hw x hx
    obtain ⟨V, hv, hxv, h⟩ := CoreCompactSpace.exists_wayBelowOpen U hu _ hxu
    refine ⟨x.patch V, x.isOpen_patch hv, ⟨hxv, fun _ ↦ le_rfl⟩, ?_⟩
    refine WayBelowOpen.mono subset_rfl (pull ?_ ?_ ?_ h) hsub
    · exact fun _ hy ↦ ⟨h.1 hy.1, hy.2⟩
    · exact image_subset_iff.mpr inter_subset_left
    · exact (x.saturation_patch hu).ge

private theorem compact_of_sat {K : Set Point} (h : IsCompact (saturation (proj '' K))) :
    IsCompact K :=
  compact_iff_wayBelowOpen_self.mpr
    (pull subset_rfl (subset_saturation _) subset_rfl (compact_iff_wayBelowOpen_self.mp h))

/-- Once two witnesses project to comparable heights, a late copy of
the smaller height belongs to both saturated sets. -/
private theorem common {K L : Set Point} (hk : IsSaturated K) (hl : IsSaturated L)
    {x y : Point} (hx : x ∈ K) (hy : y ∈ L) (h : SpecLE x.proj y.proj)
    {p : HofmannLawsonSpace} (hp : SpecLE y.proj p) :
    p ∈ saturation (proj '' (K ∩ L)) := by
  obtain ⟨z, hz, he⟩ := y.repeat_above (max x.tag y.tag)
  have hxz : SpecLE x z := spec_iff.mpr ⟨he.symm ▸ h, (le_max_left _ _).trans hz.le⟩
  have hyz : SpecLE y z := spec_iff.mpr ⟨by rw [he]; exact specLE_refl _,
    (le_max_right _ _).trans hz.le⟩
  exact mem_saturation_iff.mpr ⟨_, ⟨z, ⟨isSaturated_iff_forall_specLE.mp hk x hx z hxz,
    isSaturated_iff_forall_specLE.mp hl y hy z hyz⟩, he⟩, hp⟩

private theorem sat_inter {K L : Set Point} (hk : IsSaturated K) (hl : IsSaturated L) :
    saturation (proj '' (K ∩ L)) = saturation (proj '' K) ∩ saturation (proj '' L) := by
  refine subset_antisymm (fun _ h ↦ ⟨fun _ hu ↦ h _ ⟨hu.1, (image_mono
    inter_subset_left).trans hu.2⟩, fun _ hu ↦ h _ ⟨hu.1, (image_mono
    inter_subset_right).trans hu.2⟩⟩) ?_
  rintro p ⟨hp, hq⟩
  obtain ⟨_, ⟨x, hx, rfl⟩, hxp⟩ := mem_saturation_iff.mp hp
  obtain ⟨_, ⟨y, hy, rfl⟩, hyp⟩ := mem_saturation_iff.mp hq
  have he := (HofmannLawsonSpace.specLE_iff.mp hxp).1.trans
    (HofmannLawsonSpace.specLE_iff.mp hyp).1.symm
  rcases le_total y.proj.val.2.val.val x.proj.val.2.val.val with h | h
  · exact common hk hl hx hy (HofmannLawsonSpace.specLE_iff.mpr ⟨he, h⟩) hyp
  · rw [inter_comm K L]
    exact common hl hk hy hx (HofmannLawsonSpace.specLE_iff.mpr ⟨he.symm, h⟩) hxp

instance : CoherentSpace Point where
  isCompact_inter K L hc hk hd hl := by
    apply compact_of_sat
    rw [sat_inter hk hl]
    exact CoherentSpace.isCompact_inter _ _ (IsCompact.saturation (hc.image continuous_proj))
      (isSaturated_saturation _) (IsCompact.saturation (hd.image continuous_proj))
      (isSaturated_saturation _)

end Point

end TopologyByExample.TaggedHeights

end

end _Consolidated_008

-- Source: TopologyByExample.Spaces.UltraHeights
section _Consolidated_009

/-!
# Core compactness without generation by compact subspaces

A variation of the Hofmann–Lawson construction with base βℕ. Delete
at most one height per fibre, preserving the frame of open sets.
A diagonal choice of deletions makes all compact projections finite.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.UltraHeights

/-- An indexed family of sets at least as large as the index set
admits distinct representatives. -/
theorem representatives {I Y : Type} (A : I → Set Y) (hA : ∀ i, #I ≤ #(A i)) :
    ∃ f : I → Y, Function.Injective f ∧ ∀ i, f i ∈ A i := by
  classical
  obtain ⟨e⟩ : Nonempty ((#I).ord.ToType ≃ I) := Cardinal.eq.mp (mk_ord_toType _)
  have fresh (i : (#I).ord.ToType) (f : ∀ j, j < i → Y) :
      ∃ y ∈ A (e i), ∀ j hj, y ≠ f j hj := by
    have h := mk_Iio_lt i (by simp)
    rw [mk_ord_toType] at h
    let F (j : Iio i) := f j j.property
    obtain ⟨y, hy, hn⟩ := not_subset.mp (show ¬ A (e i) ⊆ range F from fun hs ↦
      (h.trans_le (hA (e i))).not_ge ((mk_le_mk_of_subset hs).trans mk_range_le))
    exact ⟨y, hy, fun j hj he ↦ hn ⟨⟨j, hj⟩, he.symm⟩⟩
  let F : (#I).ord.ToType → Y := wellFounded_lt.fix fun i f ↦ (fresh i f).choose
  have hf (i) : F i ∈ A (e i) ∧ ∀ j, j < i → F i ≠ F j := by
    have eq : F i = (fresh i (fun j _ ↦ F j)).choose := WellFounded.fix_eq _ _ _
    rw [eq]
    exact (fresh i (fun j _ ↦ F j)).choose_spec
  have hin : Function.Injective F := by
    intro i j he
    rcases lt_trichotomy i j with h | h | h
    · exact ((hf j).2 i h he.symm).elim
    · exact h
    exact ((hf i).2 j h he).elim
  exact ⟨F ∘ e.symm, hin.comp e.symm.injective, fun i ↦ by simpa using (hf (e.symm i)).1⟩

/-- The horizontal space βℕ. -/
abbrev Base := Ultrafilter ℕ

/-- Each family of closed cuts with infinite zeroth member gets one coordinate. -/
abbrev Family := {E : ℚ → Closeds Base // (E 0).carrier.Infinite}

private theorem closeds_bound : #(Closeds Base) ≤ 2 ^ 𝔠 := by
  let d (C : Closeds Base) := {s : Set ℕ | {u : Base | s ∈ u} ⊆ C.carrierᶜ}
  have mono (C D : Closeds Base) (h : d C = d D) : C.carrierᶜ ⊆ D.carrierᶜ := by
    intro x hx
    obtain ⟨_, ⟨s, rfl⟩, hm, hs⟩ := ultrafilterBasis_is_basis.exists_subset_of_mem_open
      hx C.isClosed.isOpen_compl
    have hd : s ∈ d D := h ▸ (show s ∈ d C from hs)
    exact hd hm
  have hi : Function.Injective d := fun C D h ↦
    Closeds.ext (compl_injective (Subset.antisymm (mono C D h) (mono D C h.symm)))
  exact (mk_le_of_injective hi).trans_eq (by simp [mk_set])

private theorem family_bound : #Family ≤ 2 ^ 𝔠 := by
  refine (mk_subtype_le _).trans ?_
  rw [mk_arrow, mk_eq_aleph0 ℚ, lift_id, lift_id]
  exact (power_le_power_right closeds_bound).trans_eq (by
    rw [← power_mul,
      Cardinal.mul_eq_left aleph0_lt_continuum.le aleph0_lt_continuum.le aleph0_ne_zero])

/-- The closed cuts admit distinct representatives at height zero. -/
theorem existence : ∃ f : Family → Base, Function.Injective f ∧
    ∀ E, f E ∈ (E.val 0).carrier := by
  refine representatives _ (fun E ↦ family_bound.trans ?_)
  obtain ⟨f, hf⟩ := StoneCechNaturals.exists_closedEmbedding_of_infinite_isClosed
    E.property (E.val 0).isClosed
  have h := mk_le_of_injective hf.injective
  rw [mk_ultrafilter_of_infinite, mk_nat, two_power_aleph0] at h
  exact h

/-- A chosen point of the zeroth member, distinct for different families. -/
def point : Family → Base := existence.choose

/-- A height described by the closed cuts at its chosen coordinate. -/
def Cut (E : Family) (t : ℝ) : Prop := ∀ q : ℚ, point E ∈ (E.val q).carrier ↔ (q : ℝ) ≤ t

/-- Vertically, omit any height described by its assigned family of cuts. -/
abbrev Space := {p : Base × LowerOpenUnit // ∀ E, p.1 = point E → ¬ Cut E p.2.val.val}

private theorem between (x : Base) {a b : ℝ} (ha : 0 ≤ a) (hb : b ≤ 1) (h : a < b) :
    ∃ p : Space, p.val.1 = x ∧ a < p.val.2.val.val ∧ p.val.2.val.val < b := by
  obtain ⟨r, hr, hr'⟩ := exists_between h
  obtain ⟨s, hs, hs'⟩ := exists_between hr'
  let m : LowerOpenUnit := ⟨⟨r, ha.trans_lt hr, hr'.trans_le hb⟩⟩
  let n : LowerOpenUnit := ⟨⟨s, ha.trans_lt (hr.trans hs), hs'.trans_le hb⟩⟩
  by_cases he : ∀ E, x = point E → ¬ Cut E r
  · exact ⟨⟨(x, m), he⟩, rfl, hr, hr'⟩
  push Not at he
  obtain ⟨E, rfl, he⟩ := he
  refine ⟨⟨(point E, n), ?_⟩, rfl, hr.trans hs, hs'⟩
  intro D h hd
  obtain rfl := existence.choose_spec.1 h
  obtain ⟨q, hq, hq'⟩ := exists_rat_btwn hs
  exact hq.not_ge ((he q).mp ((hd q).mpr hq'.le))

private theorem onto (x : Base) : ∃ p : Space, p.val.1 = x := by
  obtain ⟨p, hp, _⟩ := between x le_rfl le_rfl zero_lt_one
  exact ⟨p, hp⟩

instance : Nontrivial Space := by
  have : Nontrivial Base := Ultrafilter.pure_injective.nontrivial
  exact Function.Surjective.nontrivial
    (show Function.Surjective (fun p : Space ↦ p.val.1) from onto)

private theorem reflects {U V : Set (Base × LowerOpenUnit)} (hu : IsOpen U) (hv : IsOpen V)
    (hs : (Subtype.val : Space → _) ⁻¹' U ⊆ Subtype.val ⁻¹' V) : U ⊆ V := by
  rintro ⟨x, y⟩ h
  obtain ⟨G, H, _, hh, hx, hy, hg⟩ := isOpen_prod_iff.mp hu x y h
  obtain ⟨a, ha, rfl⟩ := LowerOpenUnit.isOpen_iff.mp hh
  obtain ⟨⟨⟨_, z⟩, hz⟩, rfl, hyz, hza⟩ := between x y.val.property.1.le ha.2 hy
  have hm : (_, z) ∈ V := hs (a := ⟨(_, z), hz⟩) (hg ⟨hx, hza⟩)
  obtain ⟨P, Q, _, hq, hp, hzq, ht⟩ := isOpen_prod_iff.mp hv _ z hm
  obtain ⟨b, _, rfl⟩ := LowerOpenUnit.isOpen_iff.mp hq
  exact ht ⟨hp, lt_trans hyz hzq⟩

/-- Core compactness passes to an embedded subspace on which taking
traces of open sets reflects inclusion. -/
theorem core_of_reflects {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [CoreCompactSpace Y] {f : X → Y} (hf : IsEmbedding f)
    (hr : ∀ U V : Set Y, IsOpen U → IsOpen V → f ⁻¹' U ⊆ f ⁻¹' V → U ⊆ V) :
    CoreCompactSpace X := by
  constructor
  intro U hu x hx
  obtain ⟨W, hw, rfl⟩ := hf.isInducing.isOpen_iff.mp hu
  obtain ⟨V, hv, hm, hs, ht⟩ := CoreCompactSpace.exists_wayBelowOpen _ hw _ hx
  refine ⟨_, hv.preimage hf.continuous, hm, preimage_mono hs, fun C hc hcov ↦ ?_⟩
  choose G hg he using fun s : C ↦ hf.isInducing.isOpen_iff.mp (hc _ s.property)
  have hsub : W ⊆ ⋃₀ range G := by
    apply hr _ _ hw (isOpen_sUnion (forall_mem_range.mpr hg))
    intro y hy
    obtain ⟨s, hsc, hys⟩ := mem_sUnion.mp (hcov hy)
    refine mem_sUnion.mpr ⟨_, mem_range_self (⟨s, hsc⟩ : C), ?_⟩
    exact (Set.ext_iff.mp (he ⟨s, hsc⟩) y).mpr hys
  obtain ⟨D, hd, hfin, hVD⟩ := ht _ (forall_mem_range.mpr hg) hsub
  refine ⟨preimage f '' D, ?_, hfin.image _, fun y hy ↦ ?_⟩
  · rintro _ ⟨s, hs, rfl⟩
    obtain ⟨t, rfl⟩ := hd hs
    exact (he t).symm ▸ t.property
  obtain ⟨s, hs, hys⟩ := mem_sUnion.mp (hVD hy)
  exact mem_sUnion.mpr ⟨f ⁻¹' s, mem_image_of_mem _ hs, hys⟩

/-- Vertical omissions preserve core compactness. -/
theorem core : CoreCompactSpace Space := by
  have : CoreCompactSpace (Base × LowerOpenUnit) := coreCompactSpace_of_locallyCompactSpace
  exact core_of_reflects IsEmbedding.subtypeVal fun _ _ ↦ reflects

private def proj (p : Space) : Base := p.val.1

private theorem cont : Continuous proj := continuous_fst.comp continuous_subtypeVal

private theorem height_cont : Continuous (fun p : Space ↦ p.val.2) :=
  continuous_snd.comp continuous_subtypeVal

/-- Every compact subspace meets just finitely many vertical fibres. -/
theorem projection_finite (K : Set Space) (hk : IsCompact K) :
    ((fun p : Space ↦ p.val.1) '' K).Finite := by
  let D (q : ℚ) := K ∩ {p : Space | (q : ℝ) ≤ p.val.2.val.val}
  have hd (q) : IsCompact (D q) := by
    have he : {p : Space | (q : ℝ) ≤ p.val.2.val.val} =
        ((fun p : Space ↦ p.val.2) ⁻¹' {y : LowerOpenUnit | y.val.val < (q : ℝ)})ᶜ := by
      ext
      simp
    exact hk.inter_right (he ▸ ((LowerOpenUnit.isOpen_lt q).preimage height_cont).isClosed_compl)
  let E (q : ℚ) : Closeds Base := ⟨proj '' D q, ((hd q).image cont).isClosed⟩
  by_contra hinf
  have hzero : (E 0).carrier.Infinite := by
    refine (show (proj '' K).Infinite from hinf).mono (image_mono fun p hp ↦ ⟨hp, ?_⟩)
    exact_mod_cast p.val.2.val.property.1.le
  let A : Family := ⟨E, hzero⟩
  let x := point A
  obtain ⟨p, hp, hpx⟩ := (show x ∈ proj '' D 0 from existence.choose_spec.2 A)
  let F := K ∩ {p | proj p = x}
  have hf : IsCompact F := hk.inter_right (isClosed_eq cont continuous_const)
  obtain ⟨_, ⟨z, hz, rfl⟩, hmax⟩ := LowerOpenUnit.exists_max_of_isCompact
    (hf.image height_cont) ⟨p.val.2, p, ⟨hp.1, hpx⟩, rfl⟩
  refine z.property A hz.2 fun q ↦ ?_
  change x ∈ proj '' D q ↔ _
  constructor
  · rintro ⟨u, hu, he⟩
    exact le_trans hu.2 (hmax u.val.2 ⟨u, ⟨hu.1, he⟩, rfl⟩)
  exact fun h ↦ ⟨z, ⟨hz.1, h⟩, hz.2⟩

private theorem proj_open : IsOpenMap proj := by
  rintro U hu
  obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp hu
  refine isOpen_iff_forall_mem_open.mpr ?_
  rintro _ ⟨⟨⟨x, y⟩, hy⟩, h, rfl⟩
  obtain ⟨G, H, hg, hh, hx, hy, ht⟩ := isOpen_prod_iff.mp hv x y h
  obtain ⟨a, ha, rfl⟩ := LowerOpenUnit.isOpen_iff.mp hh
  refine ⟨G, fun u hu ↦ ?_, hg, hx⟩
  obtain ⟨⟨⟨_, z⟩, hz⟩, rfl, _, hza⟩ := between u y.val.property.1.le ha.2 hy
  exact ⟨⟨(_, z), hz⟩, ht ⟨hu, hza⟩, rfl⟩

/-- Every inverse image from the base is closed on compact subspaces,
but the base itself is not discrete. -/
theorem not_one : ¬ CompactlyCoherentSpace Space := by
  intro h
  have closed (C : Set Base) : IsClosed (proj ⁻¹' C) := by
    apply (CompactlyCoherentSpace.isClosed_iff _).mpr
    intro K hk
    have hc : IsClosed (proj '' K ∩ C) := ((projection_finite K hk).inter_of_left _).isClosed
    have he : (Subtype.val : K → _) ⁻¹' (proj ⁻¹' C) =
        (proj ∘ Subtype.val) ⁻¹' (proj '' K ∩ C) := by
      ext y
      exact ⟨fun hy ↦ ⟨mem_image_of_mem _ y.property, hy⟩, fun hy ↦ hy.2⟩
    rw [he]
    exact hc.preimage (cont.comp continuous_subtypeVal)
  have disc : DiscreteTopology Base := discreteTopology_iff_isOpen_singleton.mpr fun x ↦ by
    have ho : IsOpen (proj ⁻¹' {x}) := isClosed_compl_iff.mp (closed {x}ᶜ)
    rw [← image_preimage_eq {x} (show Function.Surjective proj from onto)]
    exact proj_open _ ho
  have inf : Infinite Base := Infinite.of_injective _ (Ultrafilter.pure_injective (α := ℕ))
  have : Finite Base := finite_of_compact_of_discrete
  exact inf.false

end TopologyByExample.UltraHeights

end

end _Consolidated_009
