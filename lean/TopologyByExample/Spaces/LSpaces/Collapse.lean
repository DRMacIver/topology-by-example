/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactification.OnePoint.Basic

/-!
# Collapsing the complement of an open set

For open U in a Hausdorff space, send its complement to the point at infinity.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology OnePoint

namespace TopologyByExample.FilippovSphere

variable {X : Type*} {U : Set X}

/-- The identity inside the chosen set and infinity elsewhere. -/
def collapse (U : Set X) (x : X) : OnePoint U := by
  classical
  exact if h : x ∈ U then (⟨x, h⟩ : U) else ∞

theorem collapse_mem (x : U) : collapse U x.val = (x : OnePoint U) := by
  simp [collapse, x.property]

theorem collapse_out {x : X} (h : x ∉ U) : collapse U x = ∞ := by
  simp [collapse, h]

theorem collapse_surjective (hU : Uᶜ.Nonempty) : Function.Surjective (collapse U) := by
  rw [Function.Surjective, OnePoint.forall]
  obtain ⟨x, hx⟩ := hU
  exact ⟨⟨x, collapse_out hx⟩, fun y ↦ ⟨y.val, collapse_mem y⟩⟩

theorem preimage_collapse {V : Set (OnePoint U)} (h : ∞ ∉ V) :
    collapse U ⁻¹' V = Subtype.val '' ((↑) ⁻¹' V : Set U) := by
  ext x
  constructor
  · intro hx
    by_cases hU : x ∈ U
    · exact ⟨⟨x, hU⟩, by rwa [mem_preimage, ← collapse_mem], rfl⟩
    · exact (h ((collapse_out hU) ▸ (show collapse U x ∈ V from hx))).elim
  · rintro ⟨y, hy, rfl⟩
    rwa [mem_preimage, collapse_mem]

theorem continuous_collapse [TopologicalSpace X] [T2Space X] (hU : IsOpen U) :
    Continuous (collapse U) := by
  rw [continuous_def]
  intro V hV
  by_cases h : ∞ ∈ V
  · rw [← isClosed_compl_iff, ← preimage_compl, preimage_collapse (notMem_compl_iff.mpr h)]
    exact (((OnePoint.isOpen_iff_of_mem h).mp hV).2.image continuous_subtypeVal).isClosed
  · rw [preimage_collapse h]
    exact hU.isOpenEmbedding_subtypeVal.isOpenMap _ (OnePoint.isOpen_iff_of_notMem h |>.mp hV)

end TopologyByExample.FilippovSphere
