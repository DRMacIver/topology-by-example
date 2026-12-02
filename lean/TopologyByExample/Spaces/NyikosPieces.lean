/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrdinalLadderDiscrete
public import TopologyByExample.Theorems.CompactOpenFiniteAvoidance
public import TopologyByExample.Theorems.DiscreteFiniteGroups
public import TopologyByExample.Theorems.DiscreteCompactExtensionHeightPreservation
public import Mathlib.Data.Nat.Pairing

/-!
# Compact pieces for a Nyikos successor block

A fixed bijection partitions a ladder into sequences indexed by the two
coordinates of the new points. At each sequence position, finitely many compact
clopen pieces, one at each lower height, are grouped together. These are the
actual pieces in the compact-open extension, with all prescribed finite
avoidance conditions retained.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.NyikosDowker

open OrdinalCombinatorics

/-- Positions of the new points inside a countable block. -/
abbrev NewIndex := ℕ × ℕ

/-- A new point and a position in its convergent sequence of old pieces. -/
abbrev SequenceIndex := NewIndex × ℕ

/-- A piece centre, including its vertical coordinate bounded by the new point's height. -/
abbrev PointIndex := Σ t : SequenceIndex, Fin (t.1.2 + 1)

/-- A fixed partition of a ladder into countably many infinite sequences. -/
def tripleEquiv : SequenceIndex ≃ ℕ :=
  (Nat.pairEquiv.prodCongr (Equiv.refl ℕ)).trans Nat.pairEquiv

/-- The old ladder point at a prescribed sequence position and height. -/
def centre {a : OmegaOne} (L : Ladder a) (s : PointIndex) : InitialStrip a :=
  L.ladderPoint (tripleEquiv s.1, s.2.val)

/-- Different sequence positions and vertical coordinates specify different centres. -/
theorem injective_centreIndex :
    Function.Injective (fun s : PointIndex ↦ (tripleEquiv s.1, s.2.val)) := by
  rintro ⟨s, i⟩ ⟨t, j⟩ h
  have hst : s = t := tripleEquiv.injective (congrArg Prod.fst h)
  subst t
  have hij : i = j := Fin.ext (congrArg Prod.snd h)
  subst j
  rfl

/-- The centres form a discrete family in the earlier strip. -/
theorem discrete_centres {a : OmegaOne} (L : Ladder a)
    [TopologicalSpace (InitialStrip a)] [T1Space (InitialStrip a)]
    (hrect : ∀ b k, IsOpen {x : InitialStrip a | x.val.1 < b ∧ x.val.2 < k}) :
    IsDiscreteFamily (fun s ↦ ({centre L s} : Set (InitialStrip a))) :=
  (L.discrete_ladderPoints hrect).comp_injective injective_centreIndex

/-- Along every one of the partition sequences, the ladder eventually exceeds any earlier bound. -/
theorem partition_eventually_above {a : OmegaOne} (L : Ladder a)
    (j : NewIndex) {b : OmegaOne} (hb : b < a) :
    ∃ m, ∀ n, m ≤ n → b < L.point (tripleEquiv (j, n)) := by
  obtain ⟨N, hN⟩ := L.cofinal b hb
  have hi : Function.Injective (fun n ↦ tripleEquiv (j, n)) :=
    tripleEquiv.injective.comp (fun _ _ h ↦ (Prod.mk.inj h).2)
  have hf : {n | L.point (tripleEquiv (j, n)) ≤ b}.Finite := by
    apply ((finite_Iio N).preimage hi.injOn).subset
    intro n hn
    change tripleEquiv (j, n) < N
    by_contra h
    exact (not_lt_of_ge hn) (hN.trans_le (L.strictMono.monotone (Nat.le_of_not_gt h)))
  obtain ⟨m, hm⟩ := hf.bddAbove
  refine ⟨m + 1, fun n hn ↦ ?_⟩
  by_contra h
  exact (not_lt_of_ge (hm (le_of_not_gt h))) (lt_of_lt_of_le (Nat.lt_succ_self m) hn)

/-- The finite-avoidance depth at a sequence position. -/
def avoidanceDepth (t : SequenceIndex) : ℕ := t.1.1 + t.1.2 + t.2

/-- The compact-open successor pieces exist with all prescribed local and avoidance conditions. -/
theorem exists_successor_pieces {a : OmegaOne} (L : Ladder a)
    [TopologicalSpace (InitialStrip a)] [T1Space (InitialStrip a)]
    [CollectionwiseNormalSpace (InitialStrip a)] [ZeroDimensionalSpace (InitialStrip a)]
    [WeaklyLocallyCompactSpace (InitialStrip a)]
    (hrect : ∀ b k, IsOpen {x : InitialStrip a | x.val.1 < b ∧ x.val.2 < k})
    (O : PointIndex → Set (InitialStrip a)) (hOo : ∀ s, IsOpen (O s))
    (hcO : ∀ s, centre L s ∈ O s) (F : ℕ → Set (InitialStrip a))
    (hFc : ∀ m, IsClosed (F m)) :
    ∃ D : DiscreteCompactExtension.Data (X := InitialStrip a) (ι := NewIndex),
      (∀ t i, centre L ⟨t, i⟩ ∈ D.piece t) ∧
      (∀ t, D.piece t ⊆ ⋃ i, O ⟨t, i⟩) ∧
      ∀ t m, m ≤ avoidanceDepth t → (∀ i, centre L ⟨t, i⟩ ∉ F m) →
        Disjoint (D.piece t) (F m) := by
  obtain ⟨K, hKc, hKo, hcK, hKO, hKd, hKa⟩ :=
    discrete_compact_isClopen_expansion_avoiding (centre L) (discrete_centres L hrect)
      O hOo hcO F hFc (fun s ↦ avoidanceDepth s.1)
  let D : DiscreteCompactExtension.Data (X := InitialStrip a) (ι := NewIndex) :=
    { piece := fun t ↦ ⋃ i, K ⟨t, i⟩
      discrete := hKd.sigma_iUnion
      clopen := isClopen_finite_group hKo
      compact := isCompact_finite_group hKc }
  refine ⟨D, (fun t i ↦ mem_iUnion.2 ⟨i, hcK ⟨t, i⟩⟩), ?_, ?_⟩
  · intro t
    exact iUnion_mono (fun i ↦ hKO ⟨t, i⟩)
  · intro t m hm hcF
    exact disjoint_iUnion_left.2 (fun i ↦ hKa ⟨t, i⟩ m hm (hcF i))

end TopologyByExample.NyikosDowker
