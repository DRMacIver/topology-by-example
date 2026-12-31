/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ResetShift.Recurrence
import Mathlib.Topology.Maps.Proper.Basic

/-!
# Contractibility of the controlled shift

The equations for the update define a closed graph. Uniqueness and compactness
therefore give a continuous homotopy, including the final time when the unchanged
tail disappears.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.ResetShift

open Set
open scoped unitInterval

variable {X : Type} [TopologicalSpace X] [T2Space X] {T : I × X → X}

private theorem update_closed :
    IsClosed {z : (I × system T) × system T | Update z.1.1 z.1.2 z.2} := by
  let Z := (I × system T) × system T
  let a (i : ℤ) : Z → I × X := fun z ↦ z.1.2.val i
  let b (i : ℤ) : Z → I × X := fun z ↦ z.2.val i
  let t : Z → I := fun z ↦ z.1.1
  have ha (i : ℤ) : Continuous (a i) :=
    (continuous_apply i).comp (continuous_subtypeVal.comp (continuous_snd.comp continuous_fst))
  have hb (i : ℤ) : Continuous (b i) :=
    (continuous_apply i).comp (continuous_subtypeVal.comp continuous_snd)
  have ht : Continuous t := continuous_fst.comp continuous_fst
  have he : {z : Z | Update (t z) z.1.2 z.2} =
      ⋂ i, {z : Z | (b i z).1 = slide i (t z) (a i z).1} ∩
        ({z | clock i (t z) ≤ 4} ∪ {z | b i z = a i z}) := by
    ext z
    simp only [mem_ofPred_eq, mem_iInter, mem_inter_iff, mem_union, Update, a, b]
  rw [he]
  exact isClosed_iInter fun i ↦
    (isClosed_eq (hb i).fst ((continuous_slide i).comp (ht.prodMk (ha i).fst))).inter
      ((isClosed_le ((continuous_clock i).comp ht) continuous_const).union
        (isClosed_eq (hb i) (ha i)))

/-- A transition with a constant value at control one gives a contractible shift space. -/
theorem contract [CompactSpace X] (hT : Continuous T) {p : X} (hp : ∀ x, T (1, x) = p) :
    ContractibleSpace (system T) := by
  have : CompactSpace (system T) :=
    isCompact_iff_compactSpace.mp (closed_system T hT).isCompact
  choose H hH using fun z : I × system T ↦ exists_update hp z.1 z.2
  have hc : Continuous H := by
    apply continuous_of_isClosed_graph
    have hg : Function.graph H = {z : (I × system T) × system T |
        Update z.1.1 z.1.2 z.2} := by
      ext ⟨u, y⟩
      change H u = y ↔ Update u.1 u.2 y
      exact ⟨fun e ↦ e ▸ hH u, fun h ↦ Update.unique hp (hH u) h⟩
    rw [hg]
    exact update_closed
  rw [contractible_iff_id_nullhomotopic]
  refine ⟨last T p hp, ⟨⟨⟨H, hc⟩, ?_, ?_⟩⟩⟩
  · intro x
    exact Update.unique hp (hH (0, x)) (y := H (0, x)) (z := x)
      fun i ↦ ⟨(slide_zero i _).symm, .inr rfl⟩
  · intro x
    exact last_unique T hp (H (1, x)) fun i ↦ ((hH (1, x) i).1).trans (slide_one i _)

end TopologyByExample.OpenProblems.Resolved.ResetShift
