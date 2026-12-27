/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PSpaces

/-!
# The countable-coordinate topology on a family of sets

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.RankedP

/-- A point is a member of the specified family. -/
@[ext]
structure Row {I : Type} (F : Set (Set I)) where
  /-- Coordinates with value one. -/
  val : Set I
  /-- Admissibility of this support. -/
  mem : val ∈ F

variable {I : Type} {F : Set (Set I)} {S T U K H : Set I}

/-- The two supports have identical membership tests on a set of coordinates. -/
def Agree (S T K : Set I) : Prop := ∀ i ∈ K, i ∈ S ↔ i ∈ T

theorem Agree.refl : Agree S S K := fun _ _ ↦ Iff.rfl

theorem Agree.symm (h : Agree S T K) : Agree T S K := fun i hi ↦ (h i hi).symm

theorem Agree.trans (h : Agree S T K) (g : Agree T U K) : Agree S U K :=
  fun i hi ↦ (h i hi).trans (g i hi)

theorem Agree.mono (h : Agree S T K) (hs : H ⊆ K) : Agree S T H :=
  fun i hi ↦ h i (hs hi)

/-- Fix the values at the coordinates in `K`. -/
def box (x : Row F) (K : Set I) : Set (Row F) := {y | Agree y.val x.val K}

theorem mem_box {x : Row F} : x ∈ box x K := Agree.refl

instance : TopologicalSpace (Row F) where
  IsOpen V := ∀ x ∈ V, ∃ K : Set I, K.Countable ∧ box x K ⊆ V
  isOpen_univ _ _ := ⟨∅, countable_empty, subset_univ _⟩
  isOpen_inter _ _ hu hv x hx := by
    obtain ⟨K, hk, ha⟩ := hu x hx.1
    obtain ⟨H, hh, hb⟩ := hv x hx.2
    exact ⟨K ∪ H, hk.union hh, fun y (h : Agree y.val x.val _) ↦
      ⟨ha (h.mono subset_union_left), hb (h.mono subset_union_right)⟩⟩
  isOpen_sUnion _ hs x hx := by
    obtain ⟨V, hv, hx⟩ := hx
    obtain ⟨K, hk, ha⟩ := hs _ hv _ hx
    exact ⟨K, hk, ha.trans (subset_sUnion_of_mem hv)⟩

theorem isOpen_iff {V : Set (Row F)} :
    IsOpen V ↔ ∀ x ∈ V, ∃ K : Set I, K.Countable ∧ box x K ⊆ V := Iff.rfl

theorem box_clopen (x : Row F) (hk : K.Countable) : IsClopen (box x K) := by
  refine ⟨isOpen_compl_iff.mp (isOpen_iff.mpr ?_), isOpen_iff.mpr ?_⟩
  · exact fun y hy ↦ ⟨K, hk, fun z (hz : Agree z.val y.val K) h ↦ hy (hz.symm.trans h)⟩
  exact fun y hy ↦ ⟨K, hk, fun z (hz : Agree z.val y.val K) ↦ hz.trans hy⟩

theorem basic {x : Row F} {V : Set (Row F)} (h : V ∈ 𝓝 x) :
    ∃ K : Set I, K.Countable ∧ box x K ⊆ V := by
  obtain ⟨W, hs, ho, hm⟩ := mem_nhds_iff.mp h
  obtain ⟨K, hk, ha⟩ := isOpen_iff.mp ho x hm
  exact ⟨K, hk, ha.trans hs⟩

end TopologyByExample.RankedP
