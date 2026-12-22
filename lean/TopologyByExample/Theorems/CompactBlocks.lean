/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Set.Card
public import Mathlib.Topology.Covering.Quotient
import Mathlib.Tactic.TypeStar

/-!
# Partial labels with a bound at each level

The first occupied block determines how many slots each block may use
and how many adjacent pairs may fail to be matching singletons. The
topology tests only for the presence of a specified label in a slot.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.CompactBlocks

/-- A sequence of blocks, each a sequence of slots carrying labels or blanks. -/
abbrev Word (G : Type*) := ℕ → ℕ → Option G

variable {G : Type*}

/-- A block carrying a single label in slot zero. -/
def single (g : G) (i : ℕ) : Option G := if i = 0 then some g else none

/-- Adjacent blocks agree on a single label in slot zero, with all other slots blank. -/
def Good (x : Word G) (n : ℕ) : Prop := ∃ g, x n = single g ∧ x (n + 1) = single g

/-- Failures of the adjacent pair condition starting at the given block. -/
def bad (x : Word G) (m : ℕ) : Set ℕ := {n | m ≤ n ∧ ¬ Good x n}

/-- A word at level `m` starts at block `m` and allows at most `m` bad pairs. -/
structure Valid (x : Word G) (m : ℕ) : Prop where
  /-- The initial blocks are empty. -/
  before : ∀ n < m, ∀ i, x n i = none
  /-- Blocks from the first occupied one onwards must contain a label. -/
  after : ∀ n ≥ m, ∃ i g, x n i = some g
  /-- No labels occur in slots beyond the level. -/
  bound : ∀ n i, m < i → x n i = none
  /-- Only finitely many pairs fail the condition. -/
  finite : (bad x m).Finite
  /-- The level bounds the number of failures. -/
  card : (bad x m).ncard ≤ m

/-- The union of all the levels. -/
def E (G : Type*) : Set (Word G) := {x | ∃ m, Valid x m}

/-- The space on which we will translate the labels. -/
abbrev Total (G : Type*) := ↥(E G)

/-- A single positive test. -/
def slice (n i : ℕ) (g : G) : Set (Total G) := {x | x.val n i = some g}

instance : TopologicalSpace (Total G) := generateFrom {s | ∃ n i g, s = slice n i g}

theorem open_slice (n i : ℕ) (g : G) : IsOpen (slice n i g) :=
  isOpen_generateFrom_of_mem ⟨n, i, g, rfl⟩

theorem specializes_iff {x y : Total G} :
    x ⤳ y ↔ ∀ n i g, y.val n i = some g → x.val n i = some g := by
  refine ⟨fun h n i g hg ↦ h.mem_open (open_slice n i g) hg, fun h ↦ ?_⟩
  rw [specializes_iff_pure]
  change pure x ≤ @nhds (Total G) (generateFrom {s | ∃ n i g, s = slice n i g}) y
  rw [nhds_generateFrom]
  refine le_iInf₂ ?_
  rintro _ ⟨hy, n, i, g, rfl⟩
  exact le_principal_iff.mpr (h n i g hy)

/-- The constant tail with label `g`, starting at block `m`. -/
def point (m : ℕ) (g : G) : Total G := by
  let x : Word G := fun n ↦ if m ≤ n then single g else fun _ ↦ none
  have h : bad x m = ∅ := by
    apply eq_empty_of_forall_notMem
    rintro n ⟨hn, he⟩
    exact he ⟨g, ite_eq_left hn, ite_eq_left (Nat.le_succ_of_le hn)⟩
  exact ⟨x, m, fun n hn i ↦ by simp [x, not_le.mpr hn],
    fun n hn ↦ ⟨0, g, by simp [x, hn, single]⟩,
    fun n i hi ↦ by by_cases hn : m ≤ n <;> simp [x, hn, single, (Nat.zero_lt_of_lt hi).ne'],
    by simp [h], by simp [h]⟩

@[simp] theorem point_val (m : ℕ) (g : G) (n : ℕ) :
    (point m g).val n = if m ≤ n then single g else fun _ ↦ none := rfl

instance [Nonempty G] : Nonempty (Total G) := Nonempty.map (point 0) inferInstance

end TopologyByExample.CompactBlocks
