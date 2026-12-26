/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ShortWords
import Mathlib.Order.Filter.Pi
import Mathlib.Tactic.TypeStar

/-!
# Thickening finite alphabets

A neighbourhood of all words of bounded length on a finite alphabet contains
all words of those lengths on some open neighbourhood of the alphabet.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.ShortWord

variable {X : Type*} [TopologicalSpace X]

/-- An open set gives a box around the tuple of letters at each word in it. -/
theorem box {U : Set (ShortWord X)} (hU : IsOpen U) {w : ShortWord X} (hw : w ∈ U) :
    ∃ V : Fin w.len → Set X, (∀ i, IsOpen (V i)) ∧ (∀ i, w.letters i ∈ V i) ∧
      ∀ g : Fin w.len → X, (∀ i, g i ∈ V i) → mk w.len g ∈ U := by
  have h : mk w.len ⁻¹' U ∈ 𝓝 w.letters := (isOpen_level hU _).mem_nhds hw
  rw [nhds_pi, Filter.mem_pi'] at h
  obtain ⟨_, V, hV, hs⟩ := h
  exact ⟨fun i ↦ interior (V i), fun _ ↦ isOpen_interior,
    fun i ↦ mem_interior_iff_mem_nhds.mpr (hV i),
    fun _ hg ↦ hs fun i _ ↦ interior_subset (hg i)⟩

/-- Intersect all the coordinate conditions concerning each individual letter. -/
theorem thicken {n : ℕ} {E : Set X} (hE : E.Finite) {U : Set (ShortWord X)}
    (hU : IsOpen U) (hs : bounded n E ⊆ U) :
    ∃ V, IsOpen V ∧ E ⊆ V ∧ bounded n V ⊆ U := by
  have := (finite_bounded n hE).to_subtype
  choose V ho hv hu using fun w : bounded n E ↦ box hU (hs w.property)
  let W (x : X) := ⋂ w : bounded n E, ⋂ i, ⋂ (_ : w.val.letters i = x), V w i
  have hW (x : X) : IsOpen (W x) :=
    isOpen_iInter_of_finite fun w ↦ isOpen_iInter_of_finite fun i ↦
      isOpen_iInter_of_finite fun _ ↦ ho w i
  have hx (x : X) : x ∈ W x :=
    mem_iInter.mpr fun w ↦ mem_iInter.mpr fun i ↦
      mem_iInter.mpr fun e ↦ e ▸ hv w i
  refine ⟨⋃ x ∈ E, W x, isOpen_biUnion fun x _ ↦ hW x, fun x h ↦ mem_biUnion h (hx x), ?_⟩
  rintro ⟨m, g⟩ ⟨hl, hg⟩
  choose f hf hw using fun i : Fin m ↦ mem_iUnion₂.mp (hg (mem_range_self i))
  let w : bounded n E := ⟨mk m f, hl, range_subset_iff.mpr hf⟩
  exact hu w g fun i ↦ mem_iInter.mp (mem_iInter₂.mp (hw i) w i) rfl

end TopologyByExample.ShortWord
