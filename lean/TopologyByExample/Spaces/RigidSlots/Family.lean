/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.RigidSlots

/-!
# The rigid-slot-sum family: statements by condition and the members

The properties of the slot sums `RigidSlots.Space m` of `Spaces/RigidSlots.lean`, stated under the
conditions on `m` used by the family `rigid-slot-sums`, and the multiplicity functions of its
members.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.RigidSlots

variable {m : ℕ → ℕ}

theorem nonempty_slot_of (h : ∃ n, 0 < m n) : Nonempty (Slot m) :=
  let ⟨n, hn⟩ := h
  ⟨⟨n, ⟨0, hn⟩⟩⟩

theorem nonempty_of (h : ∃ n, 0 < m n) : Nonempty (Space m) :=
  let ⟨n, hn⟩ := h
  ⟨⟨⟨n, ⟨0, hn⟩⟩, RigidSubtree.root _⟩⟩

theorem two_slots_of_two_le {n : ℕ} (h : 2 ≤ m n) : ∃ s t : Slot m, s ≠ t :=
  ⟨⟨n, ⟨0, by omega⟩⟩, ⟨n, ⟨1, by omega⟩⟩, fun e ↦ by
    have := congrArg (fun s : Slot m ↦ (s.2 : ℕ)) e
    simp at this⟩

theorem two_slots_of_pos {a b : ℕ} (ha : 0 < m a) (hb : 0 < m b) (hab : a ≠ b) :
    ∃ s t : Slot m, s ≠ t :=
  ⟨⟨a, ⟨0, ha⟩⟩, ⟨b, ⟨0, hb⟩⟩, fun e ↦ hab (congrArg Sigma.fst e)⟩

theorem not_rigidSpace_of (h : ∃ n, 2 ≤ m n) : ¬RigidSpace (Space m) :=
  let ⟨_, hn⟩ := h
  not_rigidSpace hn

theorem finiteHomeomorphismGroup_of (h : ∃ N, ∀ n, N ≤ n → m n ≤ 1) :
    FiniteHomeomorphismGroup (Space m) :=
  let ⟨N, hN⟩ := h
  finiteHomeomorphismGroup N hN

theorem not_abelianHomeomorphismGroup_of (h : ∃ n, 3 ≤ m n) :
    ¬AbelianHomeomorphismGroup (Space m) :=
  let ⟨_, hn⟩ := h
  not_abelianHomeomorphismGroup hn

theorem torsionHomeomorphismGroup_of (h : ∃ K, ∀ n, m n ≤ K) :
    TorsionHomeomorphismGroup (Space m) :=
  let ⟨K, hK⟩ := h
  torsionHomeomorphismGroup K hK

theorem homeomorphismFixedPointProperty_of (h : ∃ n, m n = 1) :
    HomeomorphismFixedPointProperty (Space m) :=
  let ⟨_, hn⟩ := h
  homeomorphismFixedPointProperty hn

theorem compactSpace_of (h : ∃ N, ∀ n, N ≤ n → m n = 0) : CompactSpace (Space m) :=
  let ⟨N, hN⟩ := h
  have := finite_slot N hN
  compactSpace

theorem not_compactSpace_of (h : ∀ n, 0 < m n) : ¬CompactSpace (Space m) :=
  have := infinite_slot h
  not_compactSpace

theorem not_preconnectedSpace_of (h : ∃ s t : Slot m, s ≠ t) : ¬PreconnectedSpace (Space m) :=
  let ⟨_, _, hst⟩ := h
  not_preconnectedSpace hst

theorem not_homogeneousSpace_of (h : ∃ n, 0 < m n) :
    ¬HomogeneousSpace (Space m) :=
  have := nonempty_slot_of h
  not_homogeneousSpace

theorem not_bihomogeneousSpace_of (h : ∃ n, 0 < m n) :
    ¬BihomogeneousSpace (Space m) :=
  have := nonempty_slot_of h
  not_bihomogeneousSpace

theorem not_stronglyTwoHomogeneousSpace_of (h : ∃ n, 0 < m n) :
    ¬StronglyTwoHomogeneousSpace (Space m) :=
  have := nonempty_slot_of h
  not_stronglyTwoHomogeneousSpace

theorem not_uniquelyHomogeneousSpace_of (h : ∃ n, 0 < m n) :
    ¬UniquelyHomogeneousSpace (Space m) :=
  have := nonempty_slot_of h
  not_uniquelyHomogeneousSpace

theorem not_finitelyManyOrbitsSpace_of (h : ∃ n, 0 < m n) :
    ¬FinitelyManyOrbitsSpace (Space m) :=
  have := nonempty_slot_of h
  not_finitelyManyOrbitsSpace

theorem not_openOrbitsSpace_of (h : ∃ n, 0 < m n) :
    ¬OpenOrbitsSpace (Space m) :=
  have := nonempty_slot_of h
  not_openOrbitsSpace

theorem not_stronglyLocallyHomogeneousSpace_of (h : ∃ n, 0 < m n) :
    ¬StronglyLocallyHomogeneousSpace (Space m) :=
  have := nonempty_slot_of h
  not_stronglyLocallyHomogeneousSpace

theorem not_countableDenseHomogeneousSpace_of (h : ∃ n, 0 < m n) :
    ¬CountableDenseHomogeneousSpace (Space m) :=
  have := nonempty_slot_of h
  not_countableDenseHomogeneousSpace

theorem not_admitsTopologicalGroupStructure_of (h : ∃ n, 0 < m n) :
    ¬AdmitsTopologicalGroupStructure (Space m) :=
  have := nonempty_slot_of h
  not_admitsTopologicalGroupStructure

theorem not_discreteTopology_of (h : ∃ n, 0 < m n) :
    ¬DiscreteTopology (Space m) :=
  have := nonempty_slot_of h
  not_discreteTopology

theorem not_finite_of (h : ∃ n, 0 < m n) :
    ¬Finite (Space m) :=
  have := nonempty_slot_of h
  not_finite

/-! ### The members' multiplicities -/

/-- The multiplicities of the member `rigid-slots-two`. -/
def twoSlots : ℕ → ℕ := fun n ↦ if n = 0 then 2 else 0

/-- The multiplicities of the member `rigid-slots-three`. -/
def threeSlots : ℕ → ℕ := fun n ↦ if n = 0 then 3 else 0

/-- The multiplicities of the member `rigid-slots-one-each`. -/
def oneEach : ℕ → ℕ := fun _ ↦ 1

/-- The multiplicities of the member `rigid-slots-two-then-one`. -/
def twoThenOne : ℕ → ℕ := fun n ↦ if n = 0 then 2 else 1

/-- The multiplicities of the member `rigid-slots-three-then-one`. -/
def threeThenOne : ℕ → ℕ := fun n ↦ if n = 0 then 3 else 1

/-- The multiplicities of the member `rigid-slots-two-each`. -/
def twoEach : ℕ → ℕ := fun _ ↦ 2

/-- The multiplicities of the member `rigid-slots-one-then-two`. -/
def oneThenTwo : ℕ → ℕ := fun n ↦ if n = 0 then 1 else 2

/-- The multiplicities of the member `rigid-slots-three-each`. -/
def threeEach : ℕ → ℕ := fun _ ↦ 3

/-- The multiplicities of the member `rigid-slots-one-then-three`. -/
def oneThenThree : ℕ → ℕ := fun n ↦ if n = 0 then 1 else 3

/-- The multiplicities of the member `rigid-slots-growing`. -/
def growing : ℕ → ℕ := fun n ↦ n + 2

/-- The multiplicities of the member `rigid-slots-one-then-growing`. -/
def oneThenGrowing : ℕ → ℕ := fun n ↦ if n = 0 then 1 else n + 2

end TopologyByExample.RigidSlots
