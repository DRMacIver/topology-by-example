/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.BaseTests
public import TopologyByExample.OpenProblems.Resolved.TightModel.SequenceSyntax
public import TopologyByExample.OpenProblems.Resolved.TightModel.SubsetCode

/-!
# Interpreting basis tests on a coded set

The coded basis can have any size. The bound on weight will be imposed
only when applying the equivalences.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SmallCompact


open Set StationaryIdeal

variable {X : Type} {K : ZFSet.{0}} (c : UniverseCode X K) {B : Set (Set X)}

private theorem pow_enc (s : Set X) : c.pow.enc s = c.subsetCode s := rfl

/-- Transport universal quantification over subspaces of a coded space. -/
theorem all_sets {P : ZFSet.{0} → Prop} :
    (∀ A ∈ U, A ⊆ K → P A) ↔ ∀ A, P (c.subsetCode A) := by
  refine ⟨fun h A ↦ h _ (mem_univ _) (code_sub c A), fun h A _ ha ↦ ?_⟩
  obtain ⟨a, rfl⟩ := decode c ha
  exact h a

/-- A cover by a family of sets is a cover by its image. -/
theorem covers_code : CoversAt K (c.pow.subsetCode B) ↔ Covers B := by
  simp only [CoversAt, Covers, c.all_iff, c.pow.ex_subset_iff, pow_enc c, c.enc_mem]

/-- Internal and external tests for a basis agree. -/
theorem base_code : BaseAt K (c.pow.subsetCode B) ↔ Covers B ∧ Refines B := by
  unfold BaseAt
  have hall : ∀ A ∈ c.pow.subsetCode B, A ⊆ K :=
    c.pow.all_subset_iff.mpr fun s _ ↦ code_sub c s
  rw [and_iff_right hall, covers_code]
  simp only [Refines, c.pow.all_subset_iff, c.pow.ex_subset_iff, pow_enc c, c.all_subset_iff,
    c.enc_mem, subset_iff c]

/-- The Hausdorff condition on a coded basis. -/
theorem separated_code : SeparatedAt K (c.pow.subsetCode B) ↔ Separates B := by
  simp only [SeparatedAt, Separates, c.all_iff, c.pow.ex_subset_iff, pow_enc c,
    c.all_subset_iff, c.enc_mem, Ne, c.inj.eq_iff]

/-- The regularity condition on a coded basis. -/
theorem regular_code : RegularAt K (c.pow.subsetCode B) ↔ Shrinks B := by
  simp only [RegularAt, Shrinks, c.pow.all_subset_iff, c.pow.ex_subset_iff, pow_enc c,
    c.all_subset_iff, c.enc_mem, c.all_iff]

/-- Countable spread on a coded basis. -/
theorem thin_code : ThinAt U ZFSet.omega K (c.pow.subsetCode B) ↔ Thin B := by
  unfold ThinAt
  rw [all_sets c]
  simp only [Thin, c.all_subset_iff, c.pow.ex_subset_iff, pow_enc c, c.enc_mem,
    c.inj.eq_iff, countable_code c]

/-- The compactness condition on a coded basis. -/
theorem compact_code : CompactAt U ZFSet.omega K (c.pow.subsetCode B) ↔ Subcover B := by
  simp only [CompactAt, Subcover, all_sub c.pow, covers_code c, ex_sub c.pow, finite_code c.pow]

end TopologyByExample.Forcing.SmallCompact
