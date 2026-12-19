/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Topology.Baire.BaireMeasurable
public import Mathlib.Topology.Baire.CompleteMetrizable
public import Mathlib.Topology.Homeomorph.Lemmas
public import Mathlib.Topology.Metrizable.Real
import Mathlib.Topology.Piecewise
import Mathlib.Data.Nat.Pairing

/-!
# Witness spaces for finite Borel hierarchies

A tree has a mark at its root and a sequence of natural numbers. An unmarked
root has all its children marked. At a marked root the first number designates
the unique unmarked child. In either case split the remaining sequence into the
sequences carried by the children. At height zero allow all clopen tests. At the
next height allow finite Boolean combinations of tests on the children. Meagre
modifications of these sets form the starting ring for the hierarchy.

Written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.Miller

/-- The auxiliary data at a vertex. -/
abbrev Tape := ℕ → ℕ

/-- The Boolean coordinate records whether the root is marked. -/
abbrev Tree := Bool × Tape

/-- Separate the first symbol. -/
def single : Tape ≃ₜ ℕ × Tape where
  toFun x := (x 0, fun i ↦ x (i + 1))
  invFun p n := Nat.casesOn n p.1 p.2
  left_inv x := by funext i; cases i <;> rfl
  right_inv p := rfl
  continuous_toFun := (continuous_apply 0).prodMk (continuous_pi fun i ↦ continuous_apply _)
  continuous_invFun := continuous_pi fun n ↦ by
    cases n with
    | zero => exact continuous_fst
    | succ n => exact (continuous_apply n).comp continuous_snd

/-- Give each child its own sequence of symbols. -/
def split : Tape ≃ₜ (ℕ → Tape) :=
  (Homeomorph.piCongrLeft (Y := fun _ : ℕ ↦ ℕ) Nat.pairEquiv).symm.trans Homeomorph.piCurry

/-- The child of index i, with true denoting a mark. -/
def child (i : ℕ) (x : Tree) : Tree :=
  if x.1 then (decide ((single x.2).1 ≠ i), split (single x.2).2 i)
  else (true, split x.2 i)

/-- Fix the mark at the root. -/
def root (b : Bool) : Set Tree := {x | x.1 = b}

/-- Fixing the root mark defines a clopen subset. -/
theorem clopen_root (b : Bool) : IsClopen (root b) :=
  (isClopen_discrete ({b} : Set Bool)).preimage continuous_fst

/-- Each child varies continuously with the parent. -/
theorem continuous_child (i : ℕ) : Continuous (child i) := by
  have hf : Continuous (fun k : ℕ ↦ decide (k ≠ i)) := continuous_of_discreteTopology
  have ht := single.continuous.comp (continuous_snd (X := Bool) (Y := Tape))
  unfold child
  refine Continuous.if ?_
    ((hf.comp ht.fst).prodMk ((continuous_apply i).comp (split.continuous.comp ht.snd)))
    (continuous_const.prodMk ((continuous_apply i).comp (split.continuous.comp continuous_snd)))
  rw [show {x : Tree | x.1 = true} = root true from rfl, (clopen_root true).frontier_eq]
  simp

/-- Finite Boolean combinations of observations of the children. -/
inductive Generated (D : Set (Set Tree)) : Set Tree → Prop
  | empty : Generated D ∅
  | child (i : ℕ) {s : Set Tree} : s ∈ D → Generated D (Miller.child i ⁻¹' s)
  | compl {s : Set Tree} : Generated D s → Generated D sᶜ
  | union {s t : Set Tree} : Generated D s → Generated D t → Generated D (s ∪ t)

/-- The algebra observing only the leaves at depth n. -/
def C : ℕ → Set (Set Tree)
  | 0 => {s | IsClopen s}
  | n + 1 => {s | Generated (C n) s}

/-- Allow arbitrary changes on meagre sets. -/
def R (n : ℕ) : Set (Set Tree) := {s | ∃ t ∈ C n, s =ᵇ t}

/-- Pulling a test back from a child raises its depth by one. -/
theorem child_mem {n : ℕ} {s : Set Tree} (i : ℕ) (h : s ∈ C n) :
    child i ⁻¹' s ∈ C (n + 1) := Generated.child i h

/-- The unmodified leaf tests are clopen. -/
theorem baire_C {n : ℕ} {s : Set Tree} (h : s ∈ C n) : IsClopen s := by
  induction n generalizing s with
  | zero => exact h
  | succ n ih =>
    change Generated (C n) s at h
    induction h with
    | empty => exact isClopen_empty
    | child i hs => exact (ih hs).preimage (continuous_child i)
    | compl _ hs => exact hs.compl
    | union _ _ hs ht => exact hs.union ht

end TopologyByExample.Miller
