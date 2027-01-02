/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaSums.Marked
public import TopologyByExample.Theorems.AlphaSums.Supports
public import TopologyByExample.Theorems.AlphaTree.Thinning
public import TopologyByExample.Theorems.AlphaTree.Selection
import all TopologyByExample.Theorems.AlphaRowIdeals
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaCountableTests

/-!
# A single Fσδ timing rule detects α₂ under Polish tests

Offer the children of each node in the obstruction tree. A converging
set can only mark finitely many edges on each branch, since all the
labels on that branch belong to a single test. Its set of answered
innings is therefore nowhere dense.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function TopologicalSpace

namespace TopologyByExample.Alpha

open Timing Obstruction Games

variable {X P : Type*} [TopologicalSpace X] {x : X} {f : ℕ → X}
  {B : P → Set X} (e : ℕ ≃ List ℕ)

/-- Every solution on the child rows of the scheme has nowhere dense
support among the parents. -/
theorem Obstruction.Scheme.hit_nwd (T : Scheme f B) (ht : Injective T.label)
    (hb : TestedBy x (range f) B) :
    rowIdeal .hit x (fun i ↦ range fun k ↦ T.label (e i, k)) ⊆ nwd e := by
  rintro I ⟨A, ha, hi⟩
  let M := T.label ⁻¹' A
  have hm (a : ℕ → ℕ) : {n | (past a n, a n) ∈ M}.Finite := by
    obtain ⟨p, hp⟩ := T.branch a
    have hf := (hb (A ∩ range f) inter_subset_right).mp (ha.subset inter_subset_left) p
    refine hf.of_injOn (f := fun n ↦ T.label (past a n, a n)) ?_
      (injective_path ht a).injOn
    exact fun n hn ↦ ⟨⟨hn, mem_range_self (T.index (past a n, a n))⟩, hp n⟩
  refine (law_nwd e).lower ?_ (parents_nwd e hm)
  intro i h
  obtain ⟨_, ⟨j, rfl⟩, hj⟩ := hi i h
  exact ⟨j, hj⟩

variable [TopologicalSpace P] [PolishSpace P]

/-- The third gap has a single disjoint matrix all of whose hit sets
are nowhere dense, for any enumeration of the Baire tree. -/
theorem TestedBy.nwd_obstruction (hb : TestedBy x (range f) B)
    (ho : ∀ z ∈ range f, IsOpen {p | z ∈ B p})
    (h : SelectsOn .four x (range f)) (hn : ¬ SelectsOn .two x (range f)) :
    ∃ s, Rows x s ∧ Pairwise (Disjoint on s) ∧ (∀ i, s i ⊆ range f) ∧
      rowIdeal .hit x s ⊆ nwd e := by
  obtain ⟨T, ht⟩ := obstruction h hb ho fun hc ↦ hn (hc.selectsOn.weaken (by decide))
  let s i := range fun k ↦ T.label (e i, k)
  have hr : ReadsTrees x T.label := fun H ↦ T.converges_iff H ht hb
  refine ⟨s, fun i ↦ ⟨countable_range _, infinite_range_of_injective fun _ _ he ↦
    (Prod.mk.inj (ht he)).2, ?_⟩, ?_, ?_, T.hit_nwd e ht hb⟩
  · refine (hr.levels (e i).length).subset ?_
    rintro _ ⟨j, rfl⟩
    exact ⟨(e i, j), show (e i).length ≤ (e i).length from le_rfl, rfl⟩
  · intro i j hij
    apply disjoint_left.mpr
    rintro _ ⟨k, rfl⟩ ⟨l, hl⟩
    exact hij (e.injective (Prod.mk.inj (ht hl.symm)).1)
  rintro i _ ⟨j, rfl⟩
  exact mem_range_self (T.index (e i, j))

/-- Density on one cone already gives α₂ on the support. -/
theorem TestedBy.nwd_iff_two (hb : TestedBy x (range f) B)
    (ho : ∀ z ∈ range f, IsOpen {p | z ∈ B p}) :
    On x (range f) (nwd e) ↔ SelectsOn .two x (range f) := by
  refine ⟨fun h ↦ ?_, on_of_two (law_nwd e)⟩
  by_contra hn
  obtain ⟨s, hs, -, hd, he⟩ := hb.nwd_obstruction e ho (h.four (law_nwd e)) hn
  obtain ⟨I, hi, hh⟩ := h s hs hd
  exact hh (he hi)

end TopologyByExample.Alpha
