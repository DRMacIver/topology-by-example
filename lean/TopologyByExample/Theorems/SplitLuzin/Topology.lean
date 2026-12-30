/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.Bases

/-!
# The countable-deletion refinement of a split real subspace

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.SplitLuzin

/-- Two adjacent points over each real label in S. The lower point has
side false and looks to the left, the upper point looks to the right. -/
structure Twin (S : Set ℝ) where
  /-- The common label of the pair. -/
  label : S
  /-- The side of the split. -/
  side : Bool

variable {S : Set ℝ}

/-- The strict half-line on the side of a point. -/
def cone (x : Twin S) : Set S :=
  if x.side then {t | x.label.val < t.val} else {t | t.val < x.label.val}

theorem open_cone (x : Twin S) : IsOpen (cone x) := by
  unfold cone
  split
  · exact isOpen_lt continuous_const continuous_subtypeVal
  · exact isOpen_lt continuous_subtypeVal continuous_const

/-- A one-sided basic neighbourhood with countably many labels removed.
Away from its centre it contains full pairs. -/
def basic (x : Twin S) (V C : Set S) : Set (Twin S) :=
  {y | y = x ∨ (y.label ∈ V ∧ y.label ∈ cone x ∧ y.label ∉ C)}

theorem centre (x : Twin S) (V C : Set S) : x ∈ basic x V C := .inl rfl

/-- Local description of the split topology after countable deletions. -/
def SplitOpen (U : Set (Twin S)) : Prop :=
  ∀ x ∈ U, ∃ V C : Set S, IsOpen V ∧ x.label ∈ V ∧ C.Countable ∧ basic x V C ⊆ U

/-- The split topology with countably many labels deleted from basic neighbourhoods. -/
instance : TopologicalSpace (Twin S) where
  IsOpen := SplitOpen
  isOpen_univ := fun _ _ ↦ ⟨univ, ∅, isOpen_univ, mem_univ _, countable_empty, subset_univ _⟩
  isOpen_inter _ _ hU hW x hx := by
    obtain ⟨V, C, hv, hxv, hc, hs⟩ := hU _ hx.1
    obtain ⟨W, D, hw, hxw, hd, ht⟩ := hW _ hx.2
    refine ⟨V ∩ W, C ∪ D, hv.inter hw, ⟨hxv, hxw⟩, hc.union hd, fun y hy ↦ ?_⟩
    rcases hy with rfl | ⟨⟨hyv, hyw⟩, hi, hn⟩
    · exact hx
    exact ⟨hs (.inr ⟨hyv, hi, fun h ↦ hn (.inl h)⟩),
      ht (.inr ⟨hyw, hi, fun h ↦ hn (.inr h)⟩)⟩
  isOpen_sUnion T h x hx := by
    obtain ⟨U, hu, hx⟩ := mem_sUnion.mp hx
    obtain ⟨V, C, hv, hxv, hc, hs⟩ := h _ hu x hx
    exact ⟨V, C, hv, hxv, hc, hs.trans (subset_sUnion_of_mem hu)⟩

theorem open_iff {U : Set (Twin S)} : IsOpen U ↔ SplitOpen U := Iff.rfl

theorem basic_open {x : Twin S} {V C : Set S} (hv : IsOpen V) (hx : x.label ∈ V)
    (hc : C.Countable) : IsOpen (basic x V C) := by
  apply open_iff.mpr
  rintro y (rfl | ⟨hy, hi, hn⟩)
  · exact ⟨_, _, hv, hx, hc, Subset.rfl⟩
  refine ⟨V ∩ cone x, C, hv.inter (open_cone x), ⟨hy, hi⟩, hc, ?_⟩
  rintro z (rfl | ⟨⟨hz, hj⟩, -, hn'⟩)
  · exact .inr ⟨hy, hi, hn⟩
  exact .inr ⟨hz, hj, hn'⟩

/-- A neighbourhood can be shrunk to an open set which splits no
pair other than its centre pair. -/
theorem paired {U : Set (Twin S)} (hu : IsOpen U) {x} (hx : x ∈ U) :
    ∃ V ⊆ U, IsOpen V ∧ x ∈ V ∧ ∀ y ∈ V, y.label ≠ x.label →
      ∀ b : Bool, (⟨y.label, b⟩ : Twin S) ∈ V := by
  obtain ⟨V, C, hv, hxv, hc, hs⟩ := open_iff.mp hu _ hx
  refine ⟨_, hs, basic_open hv hxv hc, centre _ _ _, ?_⟩
  rintro y (rfl | hy) hn b
  · exact (hn rfl).elim
  exact .inr hy

end TopologyByExample.SplitLuzin
