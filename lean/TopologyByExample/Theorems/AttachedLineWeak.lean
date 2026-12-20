/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CutPointExamples
import all TopologyByExample.Theorems.CutPointExamples
public import TopologyByExample.Theorems.RadialMore
import Mathlib.Tactic.TypeStar

/-!
# Weak first countability and local path connectedness of attached lines

The zero section and the individual lines suffice to test openness.
At a point of the zero section combine the weak base sets on both pieces.
For local path connectedness test path components of open sets on each piece.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

/-- On any locally path connected source, the inverse image of a path component
of an open set is open. -/
theorem open_preimage_pathComponentIn {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [LocallyPathConnectedSpace X] {f : X → Y} (hf : Continuous f) {U : Set Y} (hu : IsOpen U)
    (y : Y) : IsOpen (f ⁻¹' pathComponentIn U y) := by
  apply isOpen_iff_mem_nhds.mpr
  intro x hx
  change JoinedIn U y (f x) at hx
  refine mem_nhds_iff.mpr ⟨pathComponentIn (f ⁻¹' U) x, ?_,
    (hu.preimage hf).pathComponentIn _, mem_pathComponentIn_self hx.target_mem⟩
  intro z hz
  change JoinedIn (f ⁻¹' U) x z at hz
  exact hx.trans ((hz.map hf.continuousOn).mono (image_preimage_subset f U))

namespace AttachedLines

variable {X : Type*} [TopologicalSpace X]

/-- Attaching a real line at each point preserves local path connectedness. -/
theorem locallyPathConnected [LocallyPathConnectedSpace X] :
    LocallyPathConnectedSpace (AttachedLines X) := by
  apply locallyPathConnectedSpace_iff_isOpen_pathComponentIn.mpr
  exact fun x _ hu ↦ open_iff.mpr ⟨open_preimage_pathComponentIn continuous_zeroSection hu x,
    fun y ↦ open_preimage_pathComponentIn (continuous_line y) hu x⟩

/-- Attaching a real line at each point preserves weak first countability. -/
theorem weak [h : RadialMore.Weak X] : RadialMore.Weak (AttachedLines X) := by
  obtain ⟨B, _, hb, hB⟩ := h.out
  obtain ⟨C, hc, ha, hC⟩ := (RadialMore.weak_first (X := ℝ)).out
  let D (p : AttachedLines X) (n : ℕ) := line p.base '' C p.height n ∪
    zeroSection '' {y | p.height = 0 ∧ y ∈ B p.base n}
  refine ⟨D, fun p n ↦ Or.inl ⟨p.height, hc _ _, rfl⟩, ?_, fun U ↦ ?_⟩
  · intro p i j hij
    exact union_subset_union (image_mono (ha _ hij)) (image_mono
      (fun _ h ↦ ⟨h.1, hb _ hij h.2⟩))
  rw [open_iff, hB]
  constructor
  · rintro ⟨hz, hl⟩ ⟨x, t⟩ hp
    obtain ⟨n, hn⟩ := (hC _).mp (hl x) t hp
    by_cases ht : t = 0
    · subst t
      obtain ⟨m, hm⟩ := hz x hp
      exact ⟨max n m, union_subset
        (image_subset_iff.mpr ((ha _ (le_max_left ..)).trans hn))
        (image_subset_iff.mpr (fun _ h ↦ hm (hb _ (le_max_right ..) h.2)))⟩
    · exact ⟨n, union_subset (image_subset_iff.mpr hn) (image_subset_iff.mpr
        fun _ h ↦ (ht h.1).elim)⟩
  intro hu
  constructor
  · intro x hx
    obtain ⟨n, hn⟩ := hu (zeroSection x) hx
    exact ⟨n, fun y hy ↦ hn (Or.inr ⟨y, ⟨rfl, hy⟩, rfl⟩)⟩
  · intro x
    refine (hC _).mpr fun t ht ↦ ?_
    obtain ⟨n, hn⟩ := hu (line x t) ht
    exact ⟨n, fun u hu ↦ hn (Or.inl ⟨u, hu, rfl⟩)⟩

end AttachedLines

end TopologyByExample
