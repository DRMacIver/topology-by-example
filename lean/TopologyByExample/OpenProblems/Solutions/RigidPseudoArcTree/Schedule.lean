/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Basic.Denumerable
public import Mathlib.Data.Nat.Pairing
public import Mathlib.Topology.Separation.Connected
public import TopologyByExample.Spaces.PseudoArc

/-!
# Attachment schedule for a tree of pseudo-arcs

Coordinate zero is the root. For each pair of a parent coordinate and a marked
point, a block of later coordinates attaches at that point. The block has
length one more than the code of the pair, so its size determines the pair.
Each pseudo-arc has an injectively enumerated dense set of marked points
avoiding its base point.

The attachment scheme follows the triangular-block schedule of the
repository's rigid dendrite. This file was written by Codex (OpenAI's AI model)
working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Filter Function Set Topology TopologicalSpace

namespace TopologyByExample.RigidPseudoArcTree.Schedule

/-- An injective dense sequence can avoid a specified point of a nontrivial second-countable
connected T₁ space. -/
theorem exists_dense_marks {P : Type*} [TopologicalSpace P] [SecondCountableTopology P]
    [ConnectedSpace P] [Nontrivial P] [T1Space P] (o : P) :
    ∃ m : ℕ → P, Injective m ∧ DenseRange m ∧ ∀ k, m k ≠ o := by
  have hpunctured : Dense ({o}ᶜ : Set P) := dense_compl_singleton o
  obtain ⟨D, hc, hDo, hDcl⟩ := exists_countable_dense_subset ({o}ᶜ : Set P)
  have hd : Dense D := hpunctured.mono hDcl |>.of_closure
  let : Infinite P := PreconnectedSpace.infinite
  have hi : D.Infinite := by
    intro hfin
    have hD : D = univ := hfin.isClosed.closure_eq.symm.trans hd.closure_eq
    exact Set.infinite_univ (hD ▸ hfin)
  let : Countable D := hc.to_subtype
  let : Infinite D := hi.to_subtype
  let e : ℕ ≃ D := Classical.choice inferInstance
  have hr : range (fun n ↦ (e n : P)) = D := by
    ext p
    constructor
    · rintro ⟨n, rfl⟩
      exact (e n).property
    · intro hp
      obtain ⟨n, hn⟩ := e.surjective ⟨p, hp⟩
      exact ⟨n, congrArg Subtype.val hn⟩
  refine ⟨(fun n ↦ (e n : P)), Subtype.val_injective.comp e.injective, ?_,
    fun n ↦ hDo (e n).property⟩
  change Dense (range (fun n ↦ (e n : P)))
  rwa [hr]

/-- The point serving as the zero coordinate in every pseudo-arc copy. -/
def base : PseudoArcConstruction.Space :=
  ⟨(0, 0), PseudoArcConstruction.zero_mem_carrier⟩

/-- The marked points in each pseudo-arc. -/
def marks : ℕ → PseudoArcConstruction.Space := (exists_dense_marks base).choose

/-- Distinct mark indices identify distinct points. -/
theorem injective_marks : Injective marks := (exists_dense_marks base).choose_spec.1

/-- The marked points are dense in each copy of the pseudo-arc. -/
theorem denseRange_marks : DenseRange marks := (exists_dense_marks base).choose_spec.2.1

/-- No marked point equals the base point. -/
theorem marks_ne_base (k : ℕ) : marks k ≠ base := (exists_dense_marks base).choose_spec.2.2 k

/-- The first coordinate index in the block with the given code. -/
def start : ℕ → ℕ
  | 0 => 1
  | b + 1 => start b + (b + 1)

/-- The block with code `b` has `b+1` coordinates. -/
theorem start_succ (b : ℕ) : start (b + 1) = start b + (b + 1) := rfl

private theorem start_mono : StrictMono start :=
  strictMono_nat_of_lt_succ fun b ↦ by rw [start_succ]; omega

/-- The first index of a block is strictly greater than its block code. -/
theorem lt_start (b : ℕ) : b < start b := by
  induction b with
  | zero => exact Nat.zero_lt_one
  | succ b ih => rw [start_succ]; omega

/-- The right endpoints of the blocks are unbounded. -/
theorem exists_lt_start (n : ℕ) : ∃ b, n < start (b + 1) :=
  ⟨n, (lt_start n).trans (start_mono (Nat.lt_succ_self n))⟩

/-- The code of the block that owns a nonzero coordinate. -/
def block (n : ℕ) : ℕ := Nat.find (exists_lt_start n)

/-- A nonzero coordinate lies between the two ends of its block. -/
theorem block_bounds {n : ℕ} (hn : n ≠ 0) :
    start (block n) ≤ n ∧ n < start (block n + 1) := by
  refine ⟨?_, Nat.find_spec (exists_lt_start n)⟩
  cases hb : block n with
  | zero => exact Nat.one_le_iff_ne_zero.mpr hn
  | succ b =>
      exact not_lt.mp (Nat.find_min (exists_lt_start n) (show b < block n by omega))

/-- The block of a coordinate is determined by its two endpoints. -/
theorem block_eq_of_bounds {n b : ℕ} (hl : start b ≤ n) (hu : n < start (b + 1)) :
    block n = b := by
  apply le_antisymm (Nat.find_min' (exists_lt_start n) hu)
  by_contra! h
  have hn : n ≠ 0 := by have := lt_start b; omega
  have hupper := (block_bounds hn).2
  exact (not_lt_of_ge ((start_mono.monotone (Nat.succ_le_of_lt h)).trans hl)) hupper

/-- The first projection of the decoded block is the parent coordinate. -/
def parent (n : ℕ) : ℕ := (Nat.unpair (block n)).1

/-- The second projection of the decoded block is the mark index on the parent. -/
def markIndex (n : ℕ) : ℕ := (Nat.unpair (block n)).2

/-- The attachment value of coordinate `n` in its parent's pseudo-arc. -/
def attachment (n : ℕ) : PseudoArcConstruction.Space := marks (markIndex n)

/-- All attachment values differ from the base point. -/
theorem attachment_ne_base (n : ℕ) : attachment n ≠ base := marks_ne_base _

/-- Every nonroot coordinate attaches to a strictly earlier copy. -/
theorem parent_lt (n : ℕ) (hn : n ≠ 0) : parent n < n :=
  ((Nat.unpair_left_le _).trans_lt (lt_start (block n))).trans_le (block_bounds hn).1

/-- The first index after all children at the specified marked point. -/
def cutoff (i k : ℕ) : ℕ := start (Nat.pair i k + 1)

/-- The given parent and mark recover the code of a child's block. -/
theorem block_eq_pair {n i k : ℕ} (hp : parent n = i)
    (ha : attachment n = marks k) : block n = Nat.pair i k := by
  change (Nat.unpair (block n)).1 = i at hp
  have hk : (Nat.unpair (block n)).2 = k := injective_marks ha
  rw [← hp, ← hk, Nat.pair_unpair]

/-- All children at the specified marked point occur strictly before its cutoff. -/
theorem child_lt_cutoff {n i k : ℕ} (hn : n ≠ 0) (hp : parent n = i)
    (ha : attachment n = marks k) : n < cutoff i k := by
  rw [cutoff, ← block_eq_pair hp ha]
  exact (block_bounds hn).2

/-- The children of coordinate `i` attached at its `k`-th mark have the prescribed multiplicity. -/
def childEquiv (i k : ℕ) :
    Fin (Nat.pair i k + 1) ≃ {n : ℕ // n ≠ 0 ∧ parent n = i ∧ attachment n = marks k} where
  toFun j := by
    let n := start (Nat.pair i k) + j.val
    have hb : block n = Nat.pair i k :=
      block_eq_of_bounds (Nat.le_add_right _ _) (by
        rw [start_succ]
        exact Nat.add_lt_add_left j.isLt _)
    refine ⟨n, ?_, ?_, ?_⟩
    · have := lt_start (Nat.pair i k)
      dsimp [n]
      omega
    · simp [parent, hb]
    · simp [attachment, markIndex, hb]
  invFun n := by
    have hb := block_eq_pair n.property.2.1 n.property.2.2
    have h := (block_bounds n.property.1).2
    rw [hb, start_succ] at h
    exact ⟨n.val - start (Nat.pair i k), by omega⟩
  left_inv j := by
    apply Fin.ext
    change start (Nat.pair i k) + j.val - start (Nat.pair i k) = j.val
    omega
  right_inv n := by
    apply Subtype.ext
    change start (Nat.pair i k) + (n.val - start (Nat.pair i k)) = n.val
    have h := (block_bounds n.property.1).1
    rw [block_eq_pair n.property.2.1 n.property.2.2] at h
    omega

/-- Different pairs of parent and mark have different prescribed multiplicities. -/
theorem multiplicity_injective : Injective (fun p : ℕ × ℕ ↦ Nat.pair p.1 p.2 + 1) := by
  intro a b h
  have h' : Nat.pair a.1 a.2 = Nat.pair b.1 b.2 := Nat.add_right_cancel h
  simpa only [Nat.unpair_pair] using congrArg Nat.unpair h'

/-- A dense union of continuous images remains dense after restricting each image to a
fixed dense sequence in its domain. -/
theorem dense_iUnion_range_marks {P X : Type*} [TopologicalSpace P] [TopologicalSpace X]
    {e : ℕ → P → X} (he : ∀ n, Continuous (e n)) {m : ℕ → P} (hm : DenseRange m)
    (hd : Dense (⋃ n, range (e n))) : Dense (⋃ n, range (fun k ↦ e n (m k))) := by
  apply Dense.of_closure
  apply hd.mono
  refine iUnion_subset fun n ↦ ?_
  rintro _ ⟨p, rfl⟩
  have hp : p ∈ closure (range m) := hm p
  have hz := image_closure_subset_closure_image (s := range m) (he n) ⟨p, hp, rfl⟩
  refine closure_mono ?_ hz
  rintro _ ⟨_, ⟨k, rfl⟩, rfl⟩
  exact mem_iUnion.mpr ⟨n, mem_range_self k⟩

end TopologyByExample.RigidPseudoArcTree.Schedule
