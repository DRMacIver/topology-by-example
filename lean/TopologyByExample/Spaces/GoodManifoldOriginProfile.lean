/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GoodManifoldCarrier

/-!
# The origin-topology interface for simultaneous geometric choices

The compact clopen pieces may be chosen as traces of actual planar disks, rather
than fixed before the surface construction. The ordinal obstruction proofs use
only clopen initial segments, neighbourhoods supported on lower ranks, and
convergence of the selected ladder tails. This interface records those exact
conditions. The existing explicit ordinal construction supplies one checked
instance; a surface construction must supply its own actual origin topology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Order Filter Topology TopologicalSpace

namespace TopologyByExample.GoodManifold

open OrdinalCombinatorics

/-- The origin-topology properties used by the ordinal obstruction arguments. -/
structure OriginProfile (G : ClubGuessingStarSequence) (S : StationaryLevels) where
  /-- The actual topology on the ordinal carrier. -/
  topology : TopologicalSpace Index
  /-- Bounded initial segments are clopen. -/
  initialClopen : letI := topology; ∀ a : Index, IsClopen (Iic a)
  /-- A neighbourhood meets its centre's rank only at its centre and avoids higher ranks. -/
  lowerNeighbourhood : letI := topology; ∀ a : Index,
    ∃ U : Set Index, IsOpen U ∧ a ∈ U ∧ ∀ b ∈ U, b = a ∨ S.level b < S.level a
  /-- Every neighbourhood contains a tail of the selected lower-rank ladder points. -/
  ladderTail : letI := topology; ∀ (a : LimitStage) (U : Set Index), IsOpen U → a.val ∈ U →
    ∃ k : ℕ, ∀ j ≥ k, S.level ((G.ladder a).point (j + 1)) + 1 = S.level a →
      (G.ladder a).point (j + 1) ∈ U

namespace OriginProfile

variable {G : ClubGuessingStarSequence} {S : StationaryLevels} (P : OriginProfile G S)

/-- The ordinal carrier with the supplied topology. -/
def Space (_P : OriginProfile G S) := Index

instance : TopologicalSpace P.Space := P.topology

instance : LinearOrder P.Space := inferInstanceAs (LinearOrder Index)

/-- An ordinal regarded as a point of the supplied topology. -/
def ofIndex (a : Index) : P.Space := a

/-- The initial segments remain clopen in the supplied carrier. -/
theorem isClopen_initial (a : Index) : IsClopen {b : P.Space | (b : Index) ≤ a} :=
  P.initialClopen a

/-- The complementary tail is open. -/
theorem isOpen_tail (a : Index) : IsOpen {b : P.Space | a < (b : Index)} := by
  convert (P.isClopen_initial a).isClosed.isOpen_compl using 1
  ext b
  change a < (b : Index) ↔ ¬(b : Index) ≤ a
  exact lt_iff_not_ge

/-- Every point has an open neighbourhood confined to its own point and lower ranks. -/
theorem exists_lower_neighbourhood (a : P.Space) :
    ∃ U : Set P.Space, IsOpen U ∧ a ∈ U ∧ ∀ b ∈ U, b = a ∨ S.level b < S.level a :=
  P.lowerNeighbourhood a

/-- Finite unions of lower ranks are open. -/
theorem isOpen_level_lt (n : ℕ) : IsOpen {a : P.Space | S.level a < n} := by
  rw [isOpen_iff_forall_mem_open]
  intro a ha
  obtain ⟨U, hU, haU, hUl⟩ := P.exists_lower_neighbourhood a
  refine ⟨U, ?_, hU, haU⟩
  intro b hb
  rcases hUl b hb with rfl | hb
  · exact ha
  · exact hb.trans ha

end OriginProfile

/-- The fixed recursive ordinal example satisfies the more flexible interface. -/
def fixedOriginProfile (G : ClubGuessingStarSequence) (S : StationaryLevels) :
    OriginProfile G S where
  topology := inferInstanceAs (TopologicalSpace (GoodDowker.Space G S.level))
  initialClopen := GoodDowker.isClopen_initial G S.level
  lowerNeighbourhood a := ⟨GoodDowker.basicSet G S.level a 0,
    GoodDowker.isOpen_basicSet G S.level a 0, GoodDowker.mem_basic G S.level a 0,
    fun _ hb ↦ GoodDowker.eq_or_level_lt_of_mem_basic G S.level hb⟩
  ladderTail a U hU haU := by
    obtain ⟨k, hk⟩ := hU (GoodDowker.ofOrdinal G S.level a.val) haU
    refine ⟨k, fun j hj hlev ↦ hk ?_⟩
    exact (GoodDowker.mem_basicSet_limit_iff G S.level a k _).2
      (Or.inr ⟨j, hj, hlev, GoodDowker.mem_basic G S.level _ _⟩)

end TopologyByExample.GoodManifold
