/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Sliced.Escape
public import TopologyByExample.Theorems.SparseTwin002
public import TopologyByExample.Theorems.Transversal.Sparse.Family
import all TopologyByExample.Spaces.LeafBundle013

/-!
# An escaping family on the naturals from one on the grid

The standard rows ensure that the grid family has infinitely many
members. The thinning property survives the enumeration of the grid.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function

namespace TopologyByExample.Alpha.Transversal.Sliced

open TopologyByExample.Alpha.Matrix
open scoped Cardinal

/-- A sparse family of infinite sets on the grid yields an infinite
maximal almost disjoint family on the naturals with the same thinning property. -/
theorem of_grid {F : Set (Set D)} (h : Sparse.ThinFamily F) (hi : ∀ A ∈ F, A.Infinite) :
    ∃ M : Set (Set ℕ), IsMaximalAlmostDisjointFamily M ∧ M.Infinite ∧ Escapes M := by
  let e := Nat.pairEquiv.symm
  let pre (A : Set D) := e ⁻¹' A
  let M := pre '' F
  have hp : Injective pre := by
    intro A B heq
    exact Set.preimage_injective.mpr e.surjective heq
  have hf : F.Infinite := by
    have hr : Injective row := by
      intro i j heq
      exact (show (i, 0) ∈ row j from heq ▸ (show (i, 0) ∈ row i from rfl))
    exact (infinite_range_of_injective hr).mono (range_subset_iff.mpr h.rows)
  have he : Escapes F := h.escape
  refine ⟨M, ⟨⟨?_, ?_⟩, ?_⟩, hf.image hp.injOn, he.pullback e.injective ?_⟩
  · rintro _ ⟨A, ha, rfl⟩
    refine .of_image e ?_
    rw [show pre A = e ⁻¹' A from rfl, image_preimage_eq _ e.surjective]
    exact hi A ha
  · rintro _ ⟨A, ha, rfl⟩ _ ⟨B, hb, rfl⟩ hn
    exact (h.ad A ha B hb (fun h' ↦ hn (congrArg pre h'))).preimage e.injective.injOn
  · intro S hs
    obtain ⟨A, ha, hA⟩ := h.tall _ (hs.image e.injective.injOn)
    refine ⟨pre A, mem_image_of_mem pre ha, .of_image e ?_⟩
    rw [show pre A = e ⁻¹' A from rfl, image_preimage_inter, inter_comm]
    exact hA
  exact fun _ hg ↦ hg

/-- The family hypothesis is available when the bounding number is the continuum. -/
theorem of_bounding (h : CardinalCharacteristics.boundingNumber = 𝔠) :
    ∃ M : Set (Set ℕ), IsMaximalAlmostDisjointFamily M ∧ M.Infinite ∧ Escapes M := by
  obtain ⟨F, hf, hi⟩ := Sparse.exists_mad h
  exact of_grid hf hi

end TopologyByExample.Alpha.Transversal.Sliced
