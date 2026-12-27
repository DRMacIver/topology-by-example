/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TaggedRowsTested

/-!
# Countably many patterns on each countable test

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.TaggedRows

open RankedP ThinBranch
open scoped symmDiff

namespace Data

variable {I D : Type} [LinearOrder I] (A : Data I D)


variable {K : Set (I ⊕ D)}

/-- Patterns realised by the group on a set of coordinates. -/
def traces (K : Set (I ⊕ D)) := range (fun x : A.Space ↦ x.val ∩ K)

/-- Agreement on an entire test, viewed as a Boolean quotient. -/
abbrev Pattern (K : Set (I ⊕ D)) := Row (A.traces K)

theorem small [WellFoundedLT I] (hl : OrdinalTail.Long I) (hk : K.Countable) :
    (A.traces K).Countable := by
  obtain ⟨b, hb⟩ := OrdinalTail.above_countable hl.not_short (ordinary hk)
  have := A.lindelof_starts b
  have : LindelofSpace (Row (span (A.starts b))) := span_lindelof
  have hw := traces_of_lindelof (F := span (A.starts b)) K hk
  let T := {d : D | Sum.inr d ∈ K}
  have ht : T.Countable := hk.preimage Sum.inr_injective
  refine ((hw.prod (countable_ofPred_finite_subset ht)).image
    (fun p ↦ p.1 ∪ Sum.inr '' p.2)).mono ?_
  rintro _ ⟨x, rfl⟩
  refine ⟨((A.clip b x).val ∩ K, A.tags x ∩ T),
    ⟨⟨_, A.clip_mem b x, rfl⟩, (A.tags_finite x).inter_of_left _, inter_subset_right⟩, ?_⟩
  change (x.val ∩ mask D b) ∩ K ∪ Sum.inr '' (A.tags x ∩ T) = x.val ∩ K
  ext i
  rcases i with i | d
  · simp only [mem_union, mem_inter_iff, mask_inl, mem_image, reduceCtorEq, and_false,
      exists_false, or_false]
    exact ⟨fun h ↦ ⟨h.1.1, h.2⟩, fun h ↦ ⟨⟨h.1, hb i h.2⟩, h.2⟩⟩
  simp [mask_inr, T, tags]

theorem mul_trace (K : Set (I ⊕ D)) (x y : A.Space) :
    (x * y).val ∩ K = (x.val ∩ K) ∆ (y.val ∩ K) := by
  ext i
  simp only [mul, mem_inter_iff, mem_symmDiff]
  tauto

instance : Group (A.Pattern K) := differenceGroup
  ⟨1, empty_inter _⟩ (by
    rintro _ ⟨x, rfl⟩ _ ⟨y, rfl⟩
    exact ⟨x * y, A.mul_trace K x y⟩)

/-- Read all answers in a test. -/
def pattern (K : Set (I ⊕ D)) : A.Space →* A.Pattern K where
  toFun x := ⟨x.val ∩ K, mem_range_self x⟩
  map_one' := Row.ext (empty_inter _)
  map_mul' x y := Row.ext (A.mul_trace K x y)

theorem pattern_eq {x y : A.Space} :
    A.pattern K x = A.pattern K y ↔ Agree x.val y.val K := by
  constructor
  · intro h i hi
    have he : x.val ∩ K = y.val ∩ K := congrArg Row.val h
    simpa only [mem_inter_iff, hi, and_true] using Set.ext_iff.mp he i
  intro h
  apply Row.ext
  ext i
  change i ∈ x.val ∩ K ↔ i ∈ y.val ∩ K
  exact ⟨fun hx ↦ ⟨(h i hx.2).mp hx.1, hx.2⟩,
    fun hy ↦ ⟨(h i hy.2).mpr hy.1, hy.2⟩⟩

end Data

end TopologyByExample.TaggedRows
