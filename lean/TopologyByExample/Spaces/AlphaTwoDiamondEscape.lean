/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaTwoDiamondState
public import TopologyByExample.Spaces.AlphaTwoDiamondFinite
public import TopologyByExample.Spaces.AlphaTwoDiamondFusion

/-!
# Separating a sequence from an exhaustion of compact blocks

When no finite block captures a sequence of old points, successive
characters separate terms from larger and larger blocks while vanishing
on all previously distinguished terms.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology

namespace TopologyByExample.Alpha.DiamondGroup

open OrdinalCombinatorics

/-- The sequence of codes lives entirely in the indicated rows. -/
def Old (E : Set R) (v : ℕ → Code) : Prop := ∀ i, Lives (v i) E

/-- One finite block contains all the terms. -/
def Bounded (s : State) (v : ℕ → Code) : Prop :=
  ∃ d : Finset R, ↑d ⊆ s.rows ∧ ∀ n, val s.M (v n) ∈ block s.M d

/-- At step i the character vanishes on a block, detects the marked
term and vanishes on earlier marked terms. -/
structure Escape (s : State) (v : ℕ → Code) where
  /-- Increasing finite sets of rows to be annihilated. -/
  a : ℕ → Finset R
  mono : Monotone a
  cofinal : ∀ d : Finset R, ↑d ⊆ s.rows → ∃ i, d ⊆ a i
  /-- Indices of terms escaping the corresponding blocks. -/
  b : ℕ → ℕ
  /-- Characters detecting the escaping terms. -/
  m : ℕ → Mask
  zero : ∀ i, ∀ x ∈ block s.M (a i), m i x = 0
  detect : ∀ i, m i (val s.M (v (b i))) ≠ 0
  past : ∀ i j, j < i → m i (val s.M (v (b j))) = 0

variable {s : State} {v : ℕ → Code}

theorem escape (h : s.rows.Countable) (hv : Old s.rows v) (hn : ¬ Bounded s v) :
    Nonempty (Escape s v) := by
  classical
  obtain ⟨a,ha,ha',hco⟩ := exhaust h
  let p : ∀ i : ℕ, (Fin i → ℕ × Mask) → ℕ × Mask → Prop := fun i f z ↦
    (∀ x ∈ block s.M (a i), z.2 x = 0) ∧ z.2 (val s.M (v z.1)) ≠ 0 ∧
      ∀ j, z.2 (val s.M (v (f j).1)) = 0
  have hp : ∀ i f, ∃ z, p i f z := by
    intro i f
    let w (j : Fin i) := val s.M (v (f j).1)
    have hw : range w ⊆ block s.M s.rows := by
      rintro _ ⟨j,rfl⟩
      exact val_mem s.M (hv _)
    obtain ⟨d,hd,hd'⟩ := finite_block (finite_range _) hw
    have hsub : ↑(a i ∪ d) ⊆ s.rows := by
      rw [Finset.coe_union]
      exact union_subset (ha' i) hd
    have hx : ¬∀ k, val s.M (v k) ∈ block s.M ↑(a i ∪ d) :=
      fun hk ↦ hn ⟨a i ∪ d,hsub,hk⟩
    obtain ⟨k,hk⟩ := not_forall.mp hx
    rw [Finset.coe_union] at hk
    obtain ⟨m,hm,hx⟩ := exists_mask _
      (block_compact _ ((a i).finite_toSet.union d.finite_toSet)) _ hk
    refine ⟨(k,m),fun x hu ↦ hm x (block_mono _ subset_union_left hu),hx,?_⟩
    exact fun j ↦ hm _ (block_mono _ subset_union_right (hd' ⟨j,rfl⟩))
  obtain ⟨f,hf⟩ := build p hp
  exact ⟨⟨a,ha,hco,fun i ↦ (f i).1,fun i ↦ (f i).2,
    fun i ↦ (hf i).1,fun i ↦ (hf i).2.1,fun i j hj ↦ (hf i).2.2 ⟨j,hj⟩⟩⟩

theorem Escape.eventually (u : Escape s v) {d : Finset R} (hd : ↑d ⊆ s.rows) :
    ∃ N, ∀ i ≥ N, ∀ x ∈ block s.M d, u.m i x = 0 := by
  obtain ⟨N,hN⟩ := u.cofinal d hd
  exact ⟨N,fun i hi x hx ↦ u.zero i x (block_mono s.M
    (Finset.coe_subset.mpr (hN.trans (u.mono hi))) hx)⟩

end TopologyByExample.Alpha.DiamondGroup
