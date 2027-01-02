/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Symmetric.Binary
public import TopologyByExample.Theorems.AlphaSymmetricTest
import all TopologyByExample.Theorems.AlphaSymmetricTest
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaInjection
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Testing the transversal dichotomies on a line of common limits

At each point of the line, one trace tests the original point. The other
trace lives in the ordinary real line, where first countability suffices.
Thus each dichotomy holds globally precisely when it held at the original
point. As for the α-properties, countability of the original space is
needed only for the additional topological properties of this construction.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.Alpha.LimitLine

variable {X : Type} [TopologicalSpace X] {x : X} {r : ℝ}

/-- A set of isolated points converges to a point on the line precisely
when its labels converge to the original point. -/
theorem converges_pt_image (A : Set X) :
    Converges (line r : LimitLine x) (pt '' A) ↔ Converges x A := by
  have hi : Injective (pt : X → LimitLine x) := fun _ _ he ↦ pt.inj he
  have he : (line : ℝ → LimitLine x) ⁻¹' (pt '' A) = ∅ := by
    apply eq_empty_of_forall_notMem
    rintro _ ⟨_, _, he⟩
    exact nomatch he
  rw [converges_iff, he, preimage_image_eq _ hi]
  exact and_iff_left (fun _ _ ↦ finite_empty.sdiff)

/-- The full dichotomy at any point of the line is equivalent to the
original full dichotomy at the common limit. -/
theorem fullAt_iff : FullAt (line r : LimitLine x) ↔ FullAt x := by
  have he : IsEmbedding (line : ℝ → LimitLine x) := embedding_line
  have hr : FullAt r := (half_iff_two_full.mp (selects_of_countable (by infer_instance))).2
  refine (fullAt_iff_binary (fun _ _ e ↦ pt.inj e) he.injective
    (converges_pt_image (r := r)) (converges_image_iff he rfl) ?_).trans (and_iff_left hr)
  rintro (a | t)
  · exact .inl (mem_range_self a)
  exact .inr (mem_range_self t)

/-- The partial dichotomy at any point of the line is equivalent to the
original partial dichotomy at the common limit. -/
theorem partialAt_iff : PartialAt (line r : LimitLine x) ↔ PartialAt x := by
  have he : IsEmbedding (line : ℝ → LimitLine x) := embedding_line
  have hr : PartialAt r :=
    (three_iff_four_partial.mp (selects_of_countable (by infer_instance))).2
  refine (partialAt_iff_binary (fun _ _ e ↦ pt.inj e) he.injective
    (converges_pt_image (r := r)) (converges_image_iff he rfl) ?_).trans (and_iff_left hr)
  rintro (a | t)
  · exact .inl (mem_range_self a)
  exact .inr (mem_range_self t)

/-- The space-wide full dichotomy is tested at the designated point of X. -/
theorem full_iff : FullTransversalDichotomy (LimitLine x) ↔ FullAt x := by
  refine ⟨fun h ↦ fullAt_iff.mp (h.out (line 0)), fun h ↦ ⟨?_⟩⟩
  rintro (a | r)
  · intro s hs
    exact ((hs 0).2.1 (((hs 0).2.2 _ ((isOpen_pt a).mem_nhds rfl)).of_sdiff
      (finite_singleton _))).elim
  exact fullAt_iff.mpr h

/-- The space-wide partial dichotomy is tested at the designated point of X. -/
theorem partial_iff : PartialTransversalDichotomy (LimitLine x) ↔ PartialAt x := by
  refine ⟨fun h ↦ partialAt_iff.mp (h.out (line 0)), fun h ↦ ⟨?_⟩⟩
  rintro (a | r)
  · intro s hs
    exact ((hs 0).2.1 (((hs 0).2.2 _ ((isOpen_pt a).mem_nhds rfl)).of_sdiff
      (finite_singleton _))).elim
  exact partialAt_iff.mpr h

/-- The same formulation at a designated point for any α-property. -/
theorem selects_iff {k : Kind} : Space k (LimitLine x) ↔ Selects k x := space_iff

end TopologyByExample.Alpha.LimitLine
