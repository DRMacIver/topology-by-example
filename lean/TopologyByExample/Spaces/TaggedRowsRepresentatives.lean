/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TaggedRowsMerge

/-!
# Closing a support under matrix representatives

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.TaggedRows

open RankedP ThinBranch
open scoped symmDiff

namespace Matrix

namespace Condition

variable {T : Template}

variable {J : Type}

/-- Indices, rows and columns in a common ambient set. -/
abbrev Place (J : Type) := J ⊕ Label ⊕ Height

/-- Include the row labels in the common set. -/
def row (J : Type) (d : Label) : Place J := .inr (.inl d)

/-- Include the column heights in the common set. -/
def col (J : Type) (i : Height) : Place J := .inr (.inr i)

/-- A condition index together with all the rows and columns it names. -/
def used (f : J → Condition T) (j : J) : Set (Place J) :=
  insert (.inl j) (row J '' (f j).rows ∪ col J '' (f j).cols)

theorem used_countable (f : J → Condition T) (j : J) : (used f j).Countable :=
  (((f j).hr.image _).union ((f j).hc.image _)).insert _

theorem representatives (f : J → Condition T) (K : Set (Place J)) :
    ∃ L : Set (Place J), (K.Countable → #L ≤ 𝔠) ∧
      (∀ i, col J i ∈ K → ∀ b, b < i → col J b ∈ L) ∧
      ∀ j, (f j).First (col J ⁻¹' K) → ∃ k, used f k ⊆ L ∧
        (f k).First (col J ⁻¹' K) ∧
        (f j).code (row J ⁻¹' K) (col J ⁻¹' K) = (f k).code (row J ⁻¹' K) (col J ⁻¹' K) := by
  let R := row J ⁻¹' K
  let C := col J ⁻¹' K
  let A := {a : Code R C | ∃ k, (f k).First C ∧ a = (f k).code R C}
  choose g hg using fun a : A ↦ a.property
  let B := ⋃ i ∈ C, col J '' Iio i
  let L := ⋃ a, used f (g a)
  refine ⟨B ∪ L, fun hk ↦ ?_,
    fun i hi b hb ↦ Or.inl (mem_biUnion hi (mem_image_of_mem _ hb)), fun j hj ↦ ?_⟩
  · have hr : R.Countable := hk.preimage (show Function.Injective (row J) from
      fun _ _ h ↦ Sum.inl.inj (Sum.inr.inj h))
    have hc : C.Countable := hk.preimage (show Function.Injective (col J) from
      fun _ _ h ↦ Sum.inr.inj (Sum.inr.inj h))
    exact union_le (indexed_le (countable_le hc) fun i _ ↦
      mk_image_le.trans (height_segment i))
      (family_le ((mk_set_le A).trans (code_size hr hc)) fun _ ↦ countable_le (used_countable _ _))
  let a : A := ⟨(f j).code R C, j, hj, rfl⟩
  exact ⟨g a, (subset_iUnion (fun t ↦ used f (g t)) a).trans subset_union_right, hg a⟩

end Condition

end Matrix

end TopologyByExample.TaggedRows
