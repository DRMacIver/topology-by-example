/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BernsteinGroupAvoid
public import Mathlib.LinearAlgebra.Finsupp.LinearCombination
public import Mathlib.SetTheory.Cardinal.Finsupp
public import Mathlib.Data.Finset.Max

/-!
# Rational spans in the pair construction

A rational span has size at most the cardinality of the generating
set times aleph zero. Each particular member uses only finitely many
of the added generators.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BernsteinGroup

open Cardinal BernsteinRecursion Submodule

variable {V : Type} [AddCommGroup V] [Module ℚ V] {B : Set V}

/-- Finitely supported coefficients over the rationals keep a small
nonempty generating set below the continuum. -/
theorem small_span (hb : #B < 𝔠) (hn : B.Nonempty) : #(span ℚ B) < 𝔠 := by
  have : Nonempty B := hn.to_subtype
  let f := Finsupp.linearCombination ℚ (Subtype.val : B → V)
  have he : (span ℚ B : Set V) = range f := by
    ext x
    exact Finsupp.mem_span_iff_linearCombination ℚ B x
  change #(span ℚ B : Set V) < 𝔠
  rw [he]
  refine mk_range_le.trans_lt ?_
  rw [mk_finsupp_of_infinite']
  exact max_lt hb ((mk_le_aleph0_iff.mpr inferInstance).trans_lt aleph0_lt_continuum)

/-- The rational span of the initial set and all earlier coordinates. -/
noncomputable def previous (B : Set V) (i : Index) (f : ∀ j, j < i → V × V) :
    Submodule ℚ V :=
  span ℚ (B ∪ range (fun j : Iio i ↦ (f j.val j.property).1) ∪
    range (fun j : Iio i ↦ (f j.val j.property).2))

theorem previous_small (hc : B.Countable) (hn : B.Nonempty)
    (i : Index) (f : ∀ j, j < i → V × V) : #(previous B i f) < 𝔠 := by
  refine small_span ?_ (hn.mono ((subset_union_left).trans subset_union_left))
  refine (mk_union_le _ _).trans_lt (add_lt_of_lt aleph0_lt_continuum.le ?_
    (mk_range_le.trans_lt (cardinal_initial i)))
  exact (mk_union_le _ _).trans_lt (add_lt_of_lt aleph0_lt_continuum.le
    ((le_aleph0_iff_set_countable.mpr hc).trans_lt aleph0_lt_continuum)
    (mk_range_le.trans_lt (cardinal_initial i)))

/-- Any one member of the whole span only uses finitely many of the
new generators. -/
theorem finite_part {I : Type} {x : I → V} {y : V} (hy : y ∈ span ℚ (B ∪ range x)) :
    ∃ s : Finset I, y ∈ span ℚ (B ∪ x '' (s : Set I)) := by
  classical
  let L (s : Finset I) := span ℚ (B ∪ x '' (s : Set I))
  have hm : Monotone L := fun _ _ h ↦
    span_mono (union_subset_union_right _ (image_mono h))
  have h : span ℚ (B ∪ range x) ≤ ⨆ s, L s := by
    refine span_le.mpr ?_
    rintro z (hz | ⟨i, rfl⟩)
    · exact (le_iSup L ∅) (subset_span (Or.inl hz))
    · exact (le_iSup L {i}) (subset_span (Or.inr (mem_image_of_mem _ (by simp))))
  exact (Submodule.mem_iSup_of_directed L hm.directed_le).mp (h hy)

end TopologyByExample.BernsteinGroup
