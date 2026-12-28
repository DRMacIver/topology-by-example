/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteTestNormal

/-!
# Normality is hereditary for finite test spaces

The tips in a pair of separated sets determine disjoint closed
subsets of the ambient space. This leaves only isolated points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FiniteTests.Data

open Set Topology TopologicalSpace

variable (D : Data)

open Space

/-- A set is open if each tip belonging to it lies in a given open
subset of the set. -/
theorem open_of_tip_part {U F : Set D.Space} (hu : IsOpen U)
    (hf : ∀ y : D.Y, tip y ∈ F → tip y ∈ U) : IsOpen (F ∪ U) := by
  rw [D.open_iff]
  intro y hy
  obtain ⟨J, k, h⟩ := D.open_iff.mp hu y (hy.elim (hf y) id)
  exact ⟨J, k, h.trans subset_union_right⟩

theorem completelyNormal (h : NormalSpace D.Space) : CompletelyNormalSpace D.Space := by
  refine ⟨fun {F G} hf hg ↦ separatedNhds_iff_disjoint.mp ?_⟩
  have hd : Disjoint F G := hf.mono_left subset_closure
  obtain ⟨U, V, hu, hv, hs, ht, he⟩ := D.cut_iff.mp (D.normal_iff.mp h (tip ⁻¹' F))
  refine ⟨F ∪ (U \ closure G), G ∪ (V \ closure F),
    D.open_of_tip_part (hu.sdiff isClosed_closure) (fun y hy ↦
      ⟨hs ⟨y, hy, rfl⟩, disjoint_left.mp hg hy⟩),
    D.open_of_tip_part (hv.sdiff isClosed_closure) (fun y hy ↦
      ⟨ht ⟨y, disjoint_right.mp hd hy, rfl⟩, disjoint_right.mp hf hy⟩),
    subset_union_left, subset_union_left, ?_⟩
  apply disjoint_left.mpr
  rintro x (hx | hx) (hy | hy)
  · exact disjoint_left.mp hd hx hy
  · exact hy.2 (subset_closure hx)
  · exact hx.2 (subset_closure hy)
  exact disjoint_left.mp he hx.1 hy.1

theorem ultraNormal (h : NormalSpace D.Space) : UltranormalSpace D.Space :=
  D.ultra_of_cuts (D.normal_iff.mp h)

end TopologyByExample.FiniteTests.Data
