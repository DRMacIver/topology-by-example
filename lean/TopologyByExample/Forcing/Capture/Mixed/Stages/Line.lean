/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Stages.Record
public import TopologyByExample.Forcing.Capture.Mixed.Threads.Order
public import TopologyByExample.Forcing.Capture.Mixed.Threads.Tags

/-!
# Lines of complete suborders in a vertical iteration

The only data retained in the graph are the three components of
each forcing order. The structural assertions are absolute to later
universes.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureStages

open TransitiveModel TreePoset CaptureFormula CaptureIteration

open CaptureCanonical CaptureCuts CaptureThreads

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}}
  {P : ForcingPoset V} {Q : ForcingPoset V} {Φ : Recipe.{u}} {G : Set ZFSet.{u}}
  {A B C D E F H I K L S T X Y Z a b c d e f i j k l m n p q r t u v w x y z α β γ δ : ZFSet.{u}}

/-- Except for the top, each point is labelled by its stage of birth. -/
def Labelled (A i : ZFSet.{u}) : Prop :=
  ∀ p ∈ A, p = ∅ ∨ ∃ j ∈ insert i i, ∃ x, p = ZFSet.pair j x

/-- A well-formed stage. -/
structure Stage (P : ForcingPoset V) (i : ZFSet.{u}) : Prop where
  /-- The preorder is separative. -/
  normal : Normal P
  /-- A common top. -/
  top : P.one = ∅
  /-- Labels are bounded by the stage. -/
  labels : Labelled P.P i

/-- A label outside the existing range is fresh. -/
theorem Stage.fresh (h : Stage P i) (hj : j.IsOrdinal) (hi : i ∈ j) : Fresh P.P j := by
  intro x hx
  rcases h.labels _ hx with he | ⟨k, hk, y, he⟩
  · have h₀ : ({j} : ZFSet) ∈ ZFSet.pair j x := ZFSet.mem_insert_iff.mpr (Or.inl rfl)
    exact ZFSet.notMem_empty _ (he ▸ h₀)
  obtain rfl := (ZFSet.pair_inj.mp he).1
  rcases ZFSet.mem_insert_iff.mp hk with rfl | hji
  · exact (ZFSet.rank_lt_of_mem hi).false
  · exact (ZFSet.rank_lt_of_mem (hj.isTransitive _ hi hji)).false

/-- A line of forcing orders. The domain can stop at, or just before,
the cut in question. -/
structure Line (V : Set ZFSet.{u}) [TransitiveModel V] (δ f : ZFSet.{u}) : Prop where
  /-- The length is an ordinal. -/
  ord : δ.IsOrdinal
  /-- The table is internal. -/
  mem : f ∈ V
  /-- A single order at each cut. -/
  fn : IsFunction f
  /-- The domain. -/
  dom_eq : dom f = δ
  /-- All entries are well formed. -/
  entry : ∀ i ∈ δ, ∃ P : ForcingPoset V, apply f i = record P ∧ Stage P i
  /-- Earlier orders are complete suborders. -/
  chain : ∀ ⦃i j⦄, i ∈ δ → j ∈ δ → i ⊆ j → ∀ P Q : ForcingPoset V,
    apply f i = record P → apply f j = record Q → Cut P Q

namespace Line

variable (s : Line V δ f)

/-- The earlier order at a given cut. -/
def order (hi : i ∈ δ) := (s.entry _ hi).choose

/-- The code of the selected order. -/
theorem code (hi : i ∈ δ) : apply f i = record (s.order hi) :=
  (s.entry _ hi).choose_spec.1

/-- The selected order is well formed. -/
theorem stage (hi : i ∈ δ) : Stage (s.order hi) i :=
  (s.entry _ hi).choose_spec.2

/-- Literal complete inclusions between the entries. -/
theorem cut (hi : i ∈ δ) (hj : j ∈ δ) (hij : i ⊆ j) : Cut (s.order hi) (s.order hj) :=
  s.chain hi hj hij _ _ (s.code hi) (s.code hj)

/-- Two cuts have a common upper bound. -/
theorem upper (hi : i ∈ δ) (hj : j ∈ δ) :
    ∃ k, ∃ hk : k ∈ δ, Cut (s.order hi) (s.order hk) ∧ Cut (s.order hj) (s.order hk) := by
  rcases (s.ord.mem hi).mem_or_subset (s.ord.mem hj) with h | h
  · exact ⟨_, hj, s.cut hi hj ((s.ord.mem hj).isTransitive _ h), .refl _⟩
  · exact ⟨_, hi, .refl _, s.cut hj hi h⟩

include s in
/-- The range consists exactly of the records of the indicated orders. -/
theorem range : z ∈ ran f ↔ ∃ i, ∃ hi : i ∈ δ, z = record (s.order hi) := by
  rw [mem_ran]
  constructor
  · rintro ⟨i, hi⟩
    have hv := mem_dom.mpr ⟨_, hi⟩
    rw [s.dom_eq] at hv
    exact ⟨_, hv, (apply_eq_of_mem s.fn hi).symm.trans (s.code hv)⟩
  rintro ⟨i, hi, rfl⟩
  exact ⟨i, s.code hi ▸ pair_apply_mem s.fn (show i ∈ dom f by rwa [s.dom_eq])⟩

/-- The set of underlying sets. -/
theorem carriers : A ∈ dom (ran f) ↔ ∃ i, ∃ hi : i ∈ δ, A = (s.order hi).P := by
  rw [mem_dom]
  constructor
  · rintro ⟨y, hy⟩
    obtain ⟨_, hi, he⟩ := s.range.mp hy
    exact ⟨_, hi, (ZFSet.pair_inj.mp he).1⟩
  rintro ⟨_, hi, rfl⟩
  exact ⟨_, s.range.mpr ⟨_, hi, rfl⟩⟩

/-- The set of order relations. -/
theorem relations : A ∈ dom (ran (ran f)) ↔ ∃ i, ∃ hi : i ∈ δ, A = (s.order hi).le := by
  rw [mem_dom]
  constructor
  · rintro ⟨y, hy⟩
    obtain ⟨x, hx⟩ := mem_ran.mp hy
    obtain ⟨_, hi, he⟩ := s.range.mp hx
    exact ⟨_, hi, (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp he).2).1⟩
  rintro ⟨_, hi, rfl⟩
  exact ⟨_, mem_ran.mpr ⟨_, s.range.mpr ⟨_, hi, rfl⟩⟩⟩

end Line

end TopologyByExample.Forcing.CaptureStages
