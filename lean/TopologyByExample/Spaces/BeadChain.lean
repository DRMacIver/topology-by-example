/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PointStar

/-!
# A two-sided chain of copies of a pointed space

An isolated link joins the marked points of each pair of successive copies.
The blocks consisting of one copy and its two links form an open cover of
multiplicity two. Each copy is a retract, and translations permute the copies.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped unitInterval

namespace TopologyByExample

/-- Copies indexed by the integers with one link between consecutive copies. -/
inductive BeadChain {X : Type*} (p : X)
  | link (i : ℤ)
  | bead (i : ℤ) (x : X)

namespace BeadChain

variable {X : Type*} (p : X)

instance : Nonempty (BeadChain p) := ⟨link 0⟩

/-- One copy and the two links adjacent to it. -/
def block (i : ℤ) : Set (BeadChain p) :=
  insert (link (i - 1)) (insert (link i) (range (bead i)))

@[simp] theorem bead_mem_block (i j : ℤ) (x : X) : bead i x ∈ block p j ↔ i = j := by
  simp [block, mem_range, eq_comm]

@[simp] theorem link_mem_block (i j : ℤ) : link i ∈ block p j ↔ i = j - 1 ∨ i = j := by
  simp [block, mem_range]

/-- Collapse everything outside copy i to the marked point. -/
def project (i : ℤ) : BeadChain p → X
  | link _ => p
  | bead j x => if j = i then x else p

@[simp] theorem project_self (i : ℤ) (x : X) : project p i (bead i x) = x := by
  simp [project]

variable [TopologicalSpace X]

instance : TopologicalSpace (BeadChain p) where
  IsOpen U := (∀ i, IsOpen (bead i ⁻¹' U)) ∧
    ∀ i, bead i p ∈ U → link (i - 1) ∈ U ∧ link i ∈ U
  isOpen_univ := by simp
  isOpen_inter _ _ hu hv := ⟨fun i ↦ (hu.1 i).inter (hv.1 i), fun i h ↦
    ⟨⟨(hu.2 i h.1).1, (hv.2 i h.2).1⟩, ⟨(hu.2 i h.1).2, (hv.2 i h.2).2⟩⟩⟩
  isOpen_sUnion _ hs := by
    constructor
    · intro i
      rw [preimage_sUnion]
      exact isOpen_biUnion fun u hu ↦ (hs u hu).1 i
    · rintro i ⟨u, hu, hi⟩
      exact ⟨⟨u, hu, ((hs u hu).2 i hi).1⟩, ⟨u, hu, ((hs u hu).2 i hi).2⟩⟩

theorem open_block (i : ℤ) : IsOpen (block p i) := by
  constructor
  · intro j
    by_cases h : j = i <;> simp [preimage, h]
  · intro j hj
    rw [bead_mem_block] at hj
    subst j
    simp

theorem compact_blocks (K : Set (BeadChain p)) (hk : IsCompact K) :
    ∃ F : Finset ℤ, K ⊆ ⋃ i ∈ F, block p i := by
  apply hk.elim_finite_subcover _ (open_block p)
  rintro (_ | ⟨i, x⟩) _
  · exact mem_iUnion.mpr ⟨_, (link_mem_block _ _ _).mpr (.inr rfl)⟩
  exact mem_iUnion.mpr ⟨i, (bead_mem_block _ _ _ _).mpr rfl⟩

/-- The inclusion of a copy. -/
def inc (i : ℤ) : C(X, BeadChain p) := ⟨bead i, continuous_def.mpr fun _ h ↦ h.1 i⟩

/-- Retraction to a copy. -/
def retract (i : ℤ) : C(BeadChain p, X) := by
  refine ⟨project p i, continuous_def.mpr fun U hu ↦ ⟨fun j ↦ ?_, fun j hj ↦ ?_⟩⟩
  · change IsOpen ((project p i ∘ bead j) ⁻¹' U)
    apply hu.preimage
    by_cases h : j = i
    · subst j
      simp only [comp_def, project_self]
      exact continuous_id
    simp only [comp_def, project, h, ite_false]
    exact continuous_const
  · change project p i (bead j p) ∈ U at hj
    simp only [project, ite_self] at hj
    exact ⟨hj, hj⟩

theorem leftInverse (i : ℤ) : LeftInverse (retract p i) (inc p i) := project_self p i

theorem jump_left (i : ℤ) : (link (i - 1) : BeadChain p) ⤳ bead i p :=
  specializes_iff_forall_open.mpr fun _ h hi ↦ (h.2 i hi).1

theorem jump_right (i : ℤ) : (link i : BeadChain p) ⤳ bead i p :=
  specializes_iff_forall_open.mpr fun _ h hi ↦ (h.2 i hi).2

end BeadChain

end TopologyByExample
