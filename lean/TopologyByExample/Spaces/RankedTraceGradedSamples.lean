/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedTraceGrading
public import TopologyByExample.Theorems.HereditaryCovering

/-!
# Well-ordered grades ensure hereditary separability

For every basic set meeting a given subspace, choose a point of least possible grade.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.RankedTrace

namespace Graded

variable {I : Type} [LinearOrder I] {a : Branch → I}

theorem hs [WellFoundedLT I] (a : Branch → I) :
    HereditarilySeparableSpace (Graded a) := by
  classical
  refine hereditarilySeparableSpace_of_forall_subset_closure fun A ↦ ?_
  let part (B : Set Branch) := {x ∈ A | x.val ∈ B}
  let T := {B : countableBasis Branch // (part B.val).Nonempty}
  have least (B : T) : ∃ x ∈ part B.val.val,
      ∀ y ∈ part B.val.val, a x.val ≤ a y.val := by
    let g (x : Graded a) := a x.val
    obtain ⟨x, hx, he⟩ := wellFounded_lt.min_mem (g '' part B.val.val) (B.property.image g)
    refine ⟨x, hx, fun y hy ↦ ?_⟩
    change g x ≤ g y
    rw [he]
    exact WellFoundedLT.min_le (mem_image_of_mem _ hy)
  choose p hp hmin using least
  refine ⟨range p, range_subset_iff.mpr fun b ↦ (hp b).1, countable_range _, fun x hx ↦ ?_⟩
  rw [mem_closure_iff]
  intro W hw hxw
  obtain ⟨U, hu, hxu, hs⟩ := open_iff.mp hw x hxw
  obtain ⟨B, hb, hbx, hbu⟩ :=
    (isBasis_countableBasis Branch).exists_subset_of_mem_open hxu hu
  let b : T := ⟨⟨B, hb⟩, x, hx, hbx⟩
  exact ⟨p b, hs _ (hbu (hp b).2) (hmin b x ⟨hx, hbx⟩), mem_range_self b⟩

end Graded

end TopologyByExample.RankedTrace
