/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ScottCover.Selection
public import TopologyByExample.OpenProblems.Resolved.BranchParity.Branches
public import Mathlib.Topology.Instances.Irrational

/-!
# A sparse set of irrational cuts

Represent the irrational numbers by their lower rational cuts. The simultaneous
selection lemma for Polish spaces provides continuum many cuts with a
local constancy property on every closed subset of every finite power.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.SparseBranches

open TopologicalSpace

open BranchParity

/-- The irrational points of the line. -/
abbrev P := {x : ℝ // Irrational x}

/-- A countable enumeration of all rational cut tests. -/
def test := Classical.choose (exists_surjective_nat ℚ)

/-- The lower rational cut of an irrational real, viewed as a branch. -/
def cut (x : P) : C := fun n ↦ decide ((test n : ℝ) < x.val)

theorem cut_continuous : Continuous cut := by
  refine continuous_pi fun n ↦ continuous_iff_continuousAt.mpr fun x ↦ ?_
  apply tendsto_nhds_of_eventually_eq
  have hc : Continuous fun y : P ↦ y.val := continuous_subtypeVal
  rcases lt_or_gt_of_ne (x.property.ne_rat (test n)) with h | h
  · filter_upwards [hc.continuousAt.preimage_mem_nhds (Iio_mem_nhds h)] with y hy
    change y.val < (test n : ℝ) at hy
    simp [cut, h.not_gt, hy.not_gt]
  · filter_upwards [hc.continuousAt.preimage_mem_nhds (Ioi_mem_nhds h)] with y hy
    change (test n : ℝ) < y.val at hy
    simp [cut, h, hy]

theorem cut_injective : Injective cut := by
  have aux {x y : P} (h : x.val < y.val) : cut x ≠ cut y := by
    obtain ⟨q, hq, hq'⟩ := exists_rat_btwn h
    have ht : Surjective test := Classical.choose_spec (exists_surjective_nat ℚ)
    obtain ⟨n, rfl⟩ := ht q
    exact fun e ↦ by simpa [cut, hq.not_gt, hq'] using congrFun e n
  intro x y h
  exact Subtype.ext (le_antisymm (le_of_not_gt fun e ↦ aux e h.symm)
    (le_of_not_gt fun e ↦ aux e h))

/-- At some point of every closed set, the coordinates in A are locally constant. -/
def Sparse (A : Set P) : Prop :=
  ∀ (n : ℕ) (F : Set (Fin n → P)), IsClosed F → F.Nonempty →
    ∃ x : F, ∀ i, x.val i ∈ A → ∀ᶠ y : F in 𝓝 x, y.val i = x.val i

theorem exists_sparse : ∃ A : Set P, continuum ≤ #A ∧ Sparse A := by
  have : PolishSpace P := IsGδ.setOfPred_irrational.polishSpace
  obtain ⟨B, hb, hs⟩ := ScottCover.exists_sparse_continuum (fun n ↦ Fin n → P) Fin
    (fun _ i x ↦ (x i).val) (fun _ i ↦ continuous_subtypeVal.comp (continuous_apply i))
  let A : Set P := Subtype.val ⁻¹' B
  refine ⟨A, ?_, fun n F hc hn ↦ ?_⟩
  · by_contra! ha
    have sub : B ⊆ Subtype.val '' A ∪ range (fun q : ℚ ↦ (q : ℝ)) := by
      intro x hx
      by_cases h : Irrational x
      · exact Or.inl ⟨⟨x, h⟩, hx, rfl⟩
      · exact Or.inr (not_not.mp h)
    exact hb.ge.not_gt ((mk_le_mk_of_subset sub).trans_lt ((mk_union_le _ _).trans_lt
      (add_lt_of_lt aleph0_le_continuum (mk_image_le.trans_lt ha)
        (mk_range_le.trans_lt (mk_le_aleph0.trans_lt aleph0_lt_continuum)))))
  · obtain ⟨x, hx⟩ := hs n F hc hn
    exact ⟨x, fun i hi ↦ (hx i hi).mono fun _ hy ↦ Subtype.ext hy⟩

end TopologyByExample.OpenProblems.Resolved.SparseBranches
