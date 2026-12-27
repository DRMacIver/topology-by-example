/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalPatchConditions

/-!
# Compact blocks along a ladder

A new patch consists of the apex and compact blocks just below the
successive ladder points. The gaps separate these blocks.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OrdinalPatches.Construction

open Set Filter Topology

variable {a : OmegaOne} (L : Ladder a)

/-- Points above every earlier ladder point. -/
def Ladder.gap (j : ℕ) : Set OmegaOne := {y | ∀ n < j, L.seq n < y}

theorem Ladder.mem_gap (j) : L.seq j ∈ L.gap j := fun _ h ↦ L.inc h

theorem Ladder.gap_succ (j) : L.gap (j + 1) = Ioi (L.seq j) := by
  ext y
  exact ⟨fun h ↦ h j j.lt_succ_self, fun h n hn ↦
    (L.inc.monotone (Nat.le_of_lt_succ hn)).trans_lt h⟩

theorem Ladder.gap_open (j) : IsOpen (L.gap j) := by
  cases j with
  | zero => simp [Ladder.gap]
  | succ j => rw [L.gap_succ]; exact isOpen_Ioi

/-- A sequence of compact blocks at ladder points, coherent with each
already assigned patch it meets at its own points. -/
structure Blocks (K : OmegaOne → Set OmegaOne) (B : ℕ → Set OmegaOne) : Prop where
  mem : ∀ j, L.seq j ∈ B j
  bounded : ∀ j, B j ⊆ Iic (L.seq j)
  gap : ∀ j, B j ⊆ L.gap j
  compact : ∀ j, IsCompact (B j)
  coherent : ∀ j, ∀ y ∈ B j, 𝓝[B j] y = 𝓝[K y] y

/-- Join the given blocks at their common endpoint. -/
def join (a : OmegaOne) (B : ℕ → Set OmegaOne) : Set OmegaOne := insert a (⋃ j, B j)

namespace Blocks

variable {L} {K : OmegaOne → Set OmegaOne} {B : ℕ → Set OmegaOne} (h : Blocks L K B)

include h

theorem below {j} {y} (hy : y ∈ B j) : y < a :=
  (show y ≤ L.seq j from h.bounded j hy).trans_lt (L.below j)

theorem subset : join a B ⊆ Iic a := by
  rintro y (rfl | hy)
  · exact mem_Iic.mpr le_rfl
  obtain ⟨j, hj⟩ := mem_iUnion.mp hy
  exact (h.below hj).le

theorem lifts : range L.seq ⊆ join a B := by
  rintro _ ⟨j, rfl⟩
  exact .inr (mem_iUnion.mpr ⟨j, h.mem j⟩)

theorem through (n : ℕ) : join a B ∩ Iic (L.seq n) = ⋃ j ≤ n, B j := by
  ext y
  constructor
  · rintro ⟨rfl | hy, hy'⟩
    · exact ((L.below n).not_ge hy').elim
    obtain ⟨j, hj⟩ := mem_iUnion.mp hy
    have hle : j ≤ n := le_of_not_gt fun hn ↦ (h.gap j hj n hn).not_ge hy'
    exact mem_iUnion₂.mpr ⟨j, hle, hj⟩
  intro hy
  obtain ⟨j, hj, hy'⟩ := mem_iUnion₂.mp hy
  exact ⟨.inr (mem_iUnion.mpr ⟨j, hy'⟩),
    (show y ≤ L.seq j from h.bounded j hy').trans (L.inc.monotone hj)⟩

theorem join_compact : IsCompact (join a B) := by
  refine (OmegaOne.isCompact_Iic a).of_isClosed_subset (isOpen_compl_iff.mp ?_) h.subset
  refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
  rcases lt_trichotomy x a with hx' | rfl | hx'
  · obtain ⟨n, hn⟩ := (L.tends.eventually (Ioi_mem_nhds hx')).exists
    have hc : IsClosed (join a B ∩ Iic (L.seq n)) := by
      rw [h.through]
      exact ((finite_le_nat n).isCompact_biUnion fun j _ ↦ h.compact j).isClosed
    have hm : x ∈ (join a B ∩ Iic (L.seq n))ᶜ := fun hp ↦ hx hp.1
    refine mem_of_superset (inter_mem (hc.isOpen_compl.mem_nhds hm)
      ((OmegaOne.isOpen_Iic _).mem_nhds (mem_Iic.mpr (mem_Ioi.mp hn).le))) ?_
    exact fun y hy hy' ↦ hy.1 ⟨hy', hy.2⟩
  · exact (hx (mem_insert _ _)).elim
  exact mem_of_superset (Ioi_mem_nhds hx') fun _ hy hy' ↦ (mem_Ioi.mp hy).not_ge (h.subset hy')

end Blocks

end TopologyByExample.OrdinalPatches.Construction
