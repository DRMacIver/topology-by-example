/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitPowerSize

/-!
# Thinning a set of split bases

Every uncountable subset can be closed under replacement of finite
prefixes without increasing its cardinality. This preserves all
conditions on the original split locus.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SplitPower

open OpenProblems.Solutions.TbeOp0149 Cardinal

namespace SplitSet

theorem many (A : SplitSet) : ℵ₀ < #A.Y :=
  lt_of_not_ge fun h ↦ A.uncountable (le_aleph0_iff_set_countable.mp h)

theorem thin (A : SplitSet) {κ : Cardinal} (hk : ℵ₀ < κ) (ha : κ ≤ #A.Y) :
    ∃ B : SplitSet, B.Y ⊆ A.Y ∧ #B.Y = κ := by
  obtain ⟨S, hs, he⟩ := le_mk_iff_exists_subset.mp ha
  let T := ⋃ x ∈ S, {y | TailEq y x}
  have ht : S ⊆ T := fun x hx ↦ mem_iUnion₂.mpr ⟨x, hx, TailEq.refl _⟩
  have hta : T ⊆ A.Y := by
    intro y hy
    obtain ⟨x, hx, hyx⟩ := mem_iUnion₂.mp hy
    exact A.saturated hyx.symm (hs hx)
  have hcard : #T = κ := by
    apply le_antisymm _ (he.ge.trans (mk_le_mk_of_subset ht))
    refine (mk_biUnion_le (fun x ↦ {y | TailEq y x}) S).trans
      ((mul_le_mul' he.le (ciSup_le' ?_)).trans_eq (mul_eq_self hk.le))
    exact fun x ↦ (le_aleph0_iff_set_countable.mpr (countable_tailClass x.val)).trans hk.le
  have hsat : TailSaturated T := by
    intro x y hxy hx
    obtain ⟨z, hz, hxz⟩ := mem_iUnion₂.mp hx
    exact mem_iUnion₂.mpr ⟨z, hz, hxy.symm.trans hxz⟩
  have hl : LambdaPrime T := by
    intro C hc
    obtain ⟨F, hf, hd, hcov⟩ := A.lambda C hc
    exact ⟨F, hf, hd, fun y hy ↦ hcov y (hta hy)⟩
  have hu : ¬T.Countable := fun h ↦ hk.not_ge
    (hcard.ge.trans (le_aleph0_iff_set_countable.mpr h))
  exact ⟨⟨T, hsat, fun x hx ↦ A.oscillates x (hta hx), hl, hu⟩, hta, hcard⟩

end SplitSet

/-- A choice of an admissible splitting set of cardinality aleph one. -/
noncomputable def minimal : SplitSet :=
  (canonical.thin aleph0_lt_aleph_one (aleph_one_le_iff.mpr canonical.many)).choose

theorem minimal_card : #minimal.Y = ℵ₁ :=
  (canonical.thin aleph0_lt_aleph_one (aleph_one_le_iff.mpr canonical.many)).choose_spec.2

end TopologyByExample.SplitPower
