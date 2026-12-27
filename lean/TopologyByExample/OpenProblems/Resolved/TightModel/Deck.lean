/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Definability
public import TopologyByExample.Forcing.QSetIteration.SeparatingPoset
public import TopologyByExample.OpenProblems.Resolved.TightModel.Preserve

/-!
# Finite conditions for selecting points on levels

We adapt the insertion condition from Dow and Tall, *Hereditarily normal
manifolds*, §3. The order retains each old label. For a neighbourhood
test, a failure at a new height must be bounded by a failure on the old
list. This version suffices for a finite cover of every bounded prefix
ending at a listed height.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LevelSelection

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-- A set of admissible entries, a symmetric compatibility test, and
two tables recording labels and their heights. Several copies of an
entry may be present, sharing the same label. -/
structure Deck (V : Set ZFSet.{u}) [TransitiveModel V] where
  /-- Admissible entries. -/
  X : ZFSet.{u}
  /-- The relation on pairs. -/
  C : ZFSet.{u}
  /-- Labels of entries. -/
  L : ZFSet.{u}
  /-- Heights of labels. -/
  H : ZFSet.{u}
  /-- Neighbourhood tests. -/
  W : ZFSet.{u}
  /-- The entries belong to the model. -/
  entries : X ∈ V
  /-- The relation belongs to the model. -/
  pairs : C ∈ V
  /-- The labels belong to the model. -/
  labels : L ∈ V
  /-- The heights belong to the model. -/
  levels : H ∈ V
  /-- The neighbourhood tests belong to the model. -/
  tests : W ∈ V
  /-- An individual entry is allowed. -/
  self : ∀ x ∈ X, ZFSet.pair x x ∈ C
  /-- Compatibility is symmetric. -/
  swap : ∀ x y, ZFSet.pair x y ∈ C → ZFSet.pair y x ∈ C
  /-- Entries at the same height use the same label. -/
  agree : ∀ x ∈ X, ∀ y ∈ X, ZFSet.pair x y ∈ C →
    apply H (apply L x) = apply H (apply L y) → apply L x = apply L y
  /-- Every height is a countable ordinal. -/
  countable : ∀ x ∈ X, apply H (apply L x) ∈ aleph1In V

namespace Deck

variable (D : Deck V) {x y z l a b e f i j k p q r w u v α β δ γ : ZFSet.{u}}

/-- The label of an entry. -/
def label (x : ZFSet.{u}) := apply D.L x

/-- Its height. -/
def ht (x : ZFSet.{u}) := apply D.H (D.label x)

/-- Compatibility of two entries. -/
def Link (x y : ZFSet.{u}) := ZFSet.pair x y ∈ D.C

/-- Compatibility with all the entries already present. -/
def Fits (x p : ZFSet.{u}) := ∀ y ∈ p, D.Link x y

/-- The point at i passes the test at e read along the node at a. -/
def Pass (a e i : ZFSet.{u}) :=
  ZFSet.pair (D.label a) (ZFSet.pair (D.label e) (D.label i)) ∈ D.W

/-- Strengthening keeps old labels. -/
def Keeps (p q : ZFSet.{u}) :=
  ∀ x ∈ q, ∃ y ∈ p, D.label y = D.label x

/-- Every failure below the centre lies below a retained failure. -/
def Tracks (p q : ZFSet.{u}) :=
  ∀ a ∈ q, ∀ e ∈ q, D.ht e ⊆ D.ht a → ∀ i ∈ p, D.ht i ⊆ D.ht e →
    ¬ D.Pass a e i → ∃ j ∈ q, D.ht i ⊆ D.ht j ∧ D.ht j ⊆ D.ht e ∧ ¬ D.Pass a e j

/-- The strengthening relation before restricting to conditions. The last
clause allows a change of copies at the same levels. -/
def Strong (p q : ZFSet.{u}) :=
  D.Keeps p q ∧ D.Tracks p q ∧ ∀ x ∈ D.X, D.Fits x p → D.Fits x q

/-- The available finite lists. -/
def lists := ZFSet.sep (fun p ↦ ∀ x ∈ p, D.Fits x p) (b3FinSubsetsIn V D.X)

/-- Exact admission criterion. -/
theorem mem_lists : p ∈ D.lists ↔ p ⊆ D.X ∧ {x | x ∈ p}.Finite ∧ ∀ x ∈ p, D.Fits x p := by
  rw [lists, ZFSet.mem_sep, mem_finSubsetsIn_iff D.entries, and_assoc]

/-- The list space is internal. -/
theorem lists_mem : D.lists ∈ V := by
  have hc := D.pairs
  exact sep_mem_of_definable (by unfold Fits Link; zfdef) (b3FinSubsetsIn_mem D.entries)

/-- Each entry in a list belongs to the ground set. -/
theorem entry (hp : p ∈ D.lists) (hx : x ∈ p) : x ∈ D.X := (D.mem_lists.mp hp).1 hx

/-- Each entry is compatible with the entire list. -/
theorem fits (hp : p ∈ D.lists) (hx : x ∈ p) : D.Fits x p := (D.mem_lists.mp hp).2.2 _ hx

/-- Reversing a comparison. -/
theorem flip (h : D.Link x y) : D.Link y x := D.swap x y h

/-- Label equality preserves heights. -/
theorem ht_eq (h : D.label x = D.label y) : D.ht x = D.ht y := congrArg (apply D.H) h

/-- Empty lists are admissible. -/
theorem nil_mem : ∅ ∈ D.lists := by
  refine D.mem_lists.mpr ⟨ZFSet.empty_subset _, ?_, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
  exact (Set.finite_empty.subset fun _ h ↦ (ZFSet.notMem_empty _ h).elim)

end Deck

end TopologyByExample.Forcing.LevelSelection
