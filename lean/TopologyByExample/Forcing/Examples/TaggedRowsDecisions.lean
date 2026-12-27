/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.TaggedRowsPatternsCode
public import TopologyByExample.Spaces.TaggedRowsBounded

/-!
# Coding the alternatives for forced assignments

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open TopologyByExample.Forcing.TransitiveModel

namespace TopologyByExample.Forcing.TaggedRows

open _root_.TopologyByExample.Forcing.ThinBranch

open Cardinal CohenSymmetry RankedP TopologyByExample.TaggedRows.Matrix

variable {T : Template} {P : ZFSet.{0}} (v : Coding (Condition T) P)

variable {D I : ZFSet.{0}} (d : Coding Label D) (e : Coding Height I)
  (he : ∀ i j, e.enc i ∈ e.enc j ↔ i < j)
include he

theorem capturing :
    Capturing Set.univ ZFSet.omega I D P (order v) (entries v d e Condition.bits) := by
  intro Z _
  let rel (p : Condition T) (x : Label) (i : Height) := Assign Z (v.enc p) (d.enc x) (e.enc i)
  refine dense_in v _ fun p ↦ ?_
  obtain ⟨q, hq, hh⟩ := Condition.decide rel p
  refine ⟨q, hq, ?_⟩
  rcases hh with ⟨x, h⟩ | ht
  · refine Or.inl ⟨_, d.mem x, fun S _ hs hc ↦ dense_below v q _ fun p hp ↦ ?_⟩
    obtain ⟨r, hr, i, hi, h'⟩ := h p hp _ (counted e hs hc)
    exact ⟨r, hr, _, e.mem i, hi, h'⟩
  refine Or.inr ⟨d.image q.rows, Set.mem_univ _, d.image_sub _, (count_iff d _).mpr q.hr,
    e.image q.cols, Set.mem_univ _, e.image_sub _, (count_iff e _).mpr q.hc,
    ?_, copies v d e he q⟩
  intro r hr hl x hx i hi h
  obtain ⟨r, rfl⟩ := v.onto _ hr
  obtain ⟨x, rfl⟩ := d.onto _ (d.image_sub _ hx)
  obtain ⟨i, rfl⟩ := e.onto _ hi
  exact e.mem_image.mpr (ht _ (d.mem_image.mp hx) _ ((mem_order v _ _).mp hl) i h)

end TopologyByExample.Forcing.TaggedRows
