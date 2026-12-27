/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalTailDouble

/-!
# Two closed curves in the subgroup, meeting only after adjoining the last cut

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OrdinalTail

open RankedP ThinBranch
open scoped symmDiff

namespace Double

variable {I : Type} [LinearOrder I] {p : I} (e : Iio p ≃o Ici p)

theorem mask_mem (b : Bool) (a : I) : mask e b (tail a) ∈ span (tails I) := by
  cases b with
  | false => rw [mask_right]; exact (point _).mem
  | true =>
    rw [mask_both]
    exact span_difference _ (span_difference _ (point _).mem _ (point _).mem) _ (point _).mem

/-- The two images, each including the additional endpoint. -/
def curve (b : Bool) (x : Row (closedTails I)) : Ambient I :=
  ⟨mask e b x.val, by
    rcases x.mem with h | ⟨a, ha⟩
    · rw [h, mask_last]
      exact (last I).mem
    rw [← ha]
    exact span_mono tails_sub (mask_mem e b a)⟩

theorem continuous_curve (b : Bool) : Continuous (curve e b) := by
  apply continuous_def.mpr
  intro U hu
  apply RankedP.isOpen_iff.mpr
  intro x hx
  obtain ⟨K, hk, hs⟩ := RankedP.isOpen_iff.mp hu _ hx
  refine ⟨_, hk.image (paired e), fun y hy ↦ hs ?_⟩
  intro t ht
  change t ∈ mask e b y.val ↔ t ∈ mask e b x.val
  rw [mask, mask, mem_inter_iff, mem_inter_iff, mem_preimage, mem_preimage,
    hy _ (mem_image_of_mem _ ht)]

/-- The part of each image in the original subgroup. -/
def trace (b : Bool) : Set (Space I) := incl I ⁻¹' range (curve e b)

theorem closed_trace [WellFoundedLT I] (b : Bool) : IsClosed (trace e b) := by
  have := lindelof_closed_tails I
  exact (PSpace.isClosed_of_isLindelof (isLindelof_range
    (continuous_curve e b))).preimage (continuous_incl I)

theorem trace_mem {x : Space I} {b : Bool} :
    x ∈ trace e b ↔ ∃ a, x.val = mask e b (tail a) := by
  constructor
  · rintro ⟨y, hy⟩
    have he : mask e b y.val = x.val := congrArg Row.val hy
    rcases y.mem with h | ⟨a, ha⟩
    · rw [h, mask_last] at he
      have : Nonempty I := ⟨p⟩
      exact (last_outside (I := I) ⟨x, Row.ext he.symm⟩).elim
    exact ⟨a, he.symm.trans (congrArg _ ha.symm)⟩
  rintro ⟨a, ha⟩
  exact ⟨⟨tail a, tails_sub (mem_range_self _)⟩, Row.ext ha.symm⟩

theorem disjoint_trace : Disjoint (trace e false) (trace e true) := by
  apply Set.disjoint_left.mpr
  intro x hx hy
  obtain ⟨a, ha⟩ := (trace_mem e).mp hx
  obtain ⟨b, hb⟩ := (trace_mem e).mp hy
  have hm : mirrored e b < p := (e.symm _).property
  have he := ha.symm.trans hb
  rw [mask_right, mask_both] at he
  have hh : (↑(mirrored e b) : WithTop I) ∈ tail (max p a) := by
    rw [he]
    simp [mem_symmDiff, mem_tail, hm.not_ge]
  exact hm.not_ge ((le_max_left _ _).trans (mem_tail.mp hh))

end Double

end TopologyByExample.OrdinalTail
