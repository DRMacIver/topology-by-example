/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CarpetOpen.Match

/-!
# The two limiting spaces and their fixed points

Each limiting space is the image of the standard carpet under a plane
homeomorphism. On the first side the entire outer rim is fixed pointwise. On the
second side the marked point is sent to the centre of the quotient square.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CarpetOpen

open Metric CarpetPlane CarpetPolygon CarpetHoles CarpetMatching OpenApproximation

namespace Sequence

variable (C : Sequence)

/-- The left allocation sequence. -/
def left : Run ∅ := ⟨true, fun n ↦ (C.pair n).L, fun n ↦ (C.next n).left⟩

/-- The right allocation sequence. -/
def right : Run {p} := ⟨false, fun n ↦ (C.pair n).R, fun n ↦ (C.next n).right⟩

/-- The underlying abstract open approximation. -/
def chain : Chain model := ⟨fun n ↦ (C.pair n).stage, fun n ↦ (C.next n).follows⟩

/-- Realisation on the annulus side. -/
def source : Set P := ⋂ n, (C.pair n).stage.A

/-- Realisation on the collapsed side. -/
def target : Set P := CarpetPolygon.q '' ⋂ n, (C.pair n).stage.B

theorem good (n : ℕ) : Good (C.pair n).stage.B := (C.pair n).stage.good

private theorem target_inter :
    C.target = ⋂ n, CarpetPolygon.q '' (C.pair n).stage.B := by
  refine Subset.antisymm (image_iInter_subset _ _) ?_
  intro y hy
  by_cases h : y = o
  · refine ⟨0, mem_iInter.mpr ?_, (q_outer corner_zero).trans h.symm⟩
    intro n
    obtain ⟨I, _, _, H, he⟩ := C.good n
    rw [he]
    exact H.outer corner_zero
  refine ⟨back y, mem_iInter.mpr ?_, ?_⟩
  · intro n
    obtain ⟨x, hx, he⟩ := mem_iInter.mp hy n
    have hn : x ∉ outer.rim := fun h' ↦ h (he.symm.trans (q_outer h'))
    rwa [← he, back_q ((C.good n).subset hx) hn]
  · exact q_back (q_maps.image_subset ((image_mono (C.good 0).subset)
      (mem_iInter.mp hy 0))) h

theorem source_image : C.left.map '' carpet = C.source := by
  rw [C.left.exact_image]
  exact iInter_congr fun n ↦ (C.pair n).left

theorem target_image : C.right.map '' carpet = C.target := by
  rw [C.right.exact_image, C.target_inter]
  exact iInter_congr fun n ↦ (C.pair n).right

/-- The identification with the annulus side. -/
def α : carpet ≃ₜ C.source := restrict C.left.map C.source_image

/-- The identification with the collapsed side. -/
def β : carpet ≃ₜ C.target := restrict C.right.map C.target_image

theorem alpha_outer {x : carpet} (hx : x.val ∈ outer.rim) : (C.α x).val = x.val :=
  (C.left.outer_fixed hx).trans (congrArg (fun e : P ≃ₜ P ↦ e x.val) C.initial.native)

theorem beta_mark : (C.β ⟨p, p_mem⟩).val = o :=
  (C.right.marked rfl).trans (C.pair 0).marked

theorem alpha_frozen {x : carpet} (hx : peripheral x.val) :
    ∀ᶠ n in atTop, (C.α x).val ∉ interior (C.pair n).stage.A := by
  filter_upwards [C.left.outside hx] with n hn
  rw [← (C.pair n).left]
  exact hn

end Sequence

end TopologyByExample.CarpetOpen
