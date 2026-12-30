/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.SelectionAndReals
public import TopologyByExample.Forcing.Orthogonal.Principle
public import TopologyByExample.Forcing.Certificates.Basic
import TopologyByExample.Forcing.Orthogonal.Universe
import TopologyByExample.Forcing.LongMixedTower.MixedRows
import TopologyByExample.Axioms.Independence.Witnesses
import TopologyByExample.Theorems.OrdinalCardinalities

/-!
# TBE-OP-0143. Small Q-sets by weak separation

At each scale cover a compact interval by finitely many balls. The sets of indices
of balls containing distinct reals are almost disjoint. Thus weak separation of
orthogonal families gives a relative Gδ for any part of a set of ℵ₁ reals.
The mixed iteration for weak separation also gives a small splitting number,
and hence a small pseudointersection number.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Filter Topology Cardinal

namespace TopologyByExample.OpenProblems.Resolved.TbeOp0143

open Forcing CardinalCharacteristics

/-- The mixed iteration gives weak separation and a small splitting number together. -/
public noncomputable def consistent : ConsistentWithZFC (WeakSeparation ∧
    CardinalCharacteristics.splittingNumber = ℵ₁) := by
  apply Classical.choice
  obtain ⟨M, hM, -, -, -, hw⟩ := LongMixedTower.realised_hechler_qset_weakSeparation.{0} false
  have hw' : M.Witnesses WeakSeparation :=
    .of_sentence WeakSeparationIn.exists_sentence WeakSeparationIn.univ_iff hw
  exact (hw'.and (.splitting_eq (hM.smallSplitting.mp rfl))).consistent

private theorem rows :
    ∃ R : ℝ → Set ℕ, (∀ x, (R x).Infinite) ∧
      (∀ x y, x ≠ y → (R x ∩ R y).Finite) ∧ ∀ k, IsOpen {x | k ∈ R x} := by
  classical
  obtain ⟨r, -, hr, ht⟩ := exists_seq_strictAnti_tendsto (0 : ℝ)
  choose s hs using fun n : ℕ ↦
    (isCompact_Icc (a := -(n : ℝ)) (b := n)).elim_finite_subcover
      (fun x : ℝ ↦ Metric.ball x (r n)) (fun _ ↦ Metric.isOpen_ball)
      (fun x _ ↦ mem_iUnion.mpr ⟨x, Metric.mem_ball_self (hr n)⟩)
  let J := Σ n, ↥(s n)
  have hJ : Countable J := inferInstanceAs (Countable (Σ n, ↥(s n)))
  obtain ⟨e, he⟩ := hJ
  let U (j : J) := Metric.ball j.2.val (r j.1)
  let R (x : ℝ) := e '' {j | x ∈ U j}
  refine ⟨R, fun x ↦ ?_, fun x y hxy ↦ ?_, fun k ↦ ?_⟩
  · have hi : {j | x ∈ U j}.Infinite := by
      intro hf
      obtain ⟨m, hm⟩ := (hf.image (fun j : J ↦ j.1)).bddAbove
      obtain ⟨n, hn⟩ := exists_nat_gt |x|
      let k := n + m + 1
      have h : |x| ≤ (k : ℝ) := hn.le.trans (by exact_mod_cast (show n ≤ k by dsimp [k]; lia))
      obtain ⟨z, hz, hx⟩ := mem_iUnion₂.mp (hs k (abs_le.mp h))
      exact (not_le.mpr (show m < k by dsimp [k]; lia))
        (hm ⟨⟨k, z, hz⟩, hx, rfl⟩)
    exact hi.image he.injOn
  · have hev : ∀ᶠ n in atTop, r n + r n < dist x y :=
      (ht.add ht).eventually (gt_mem_nhds (by simpa using dist_pos.mpr hxy))
    obtain ⟨N, hn⟩ := eventually_atTop.mp hev
    have hf : (⋃ n ∈ Iio N, range fun z : ↥(s n) ↦ e (⟨n, z⟩ : J)).Finite :=
      (finite_Iio N).biUnion fun n _ ↦ finite_range _
    apply hf.subset
    rintro _ ⟨⟨j, hx, rfl⟩, ⟨j', hy, h⟩⟩
    obtain rfl := he h
    refine mem_iUnion₂.mpr ⟨j'.1, ?_, j'.2, rfl⟩
    have hl := (dist_triangle_right x y j'.2.val).trans_lt
      (add_lt_add (Metric.mem_ball.mp hx) (Metric.mem_ball.mp hy))
    exact not_le.mp fun h ↦ (hn _ h).not_ge hl.le
  · have heq : {x | k ∈ R x} = ⋃ j, ⋃ _ : e j = k, U j := by
      ext x
      simp [R, and_comm]
    rw [heq]
    exact isOpen_iUnion fun _ ↦ isOpen_iUnion fun _ ↦ Metric.isOpen_ball

private theorem qset (h : WeakSeparation) {X : Set ℝ} (hc : #X = ℵ₁) : IsQSet X := by
  obtain ⟨R, hi, hd, ho⟩ := rows
  obtain ⟨e⟩ := Cardinal.eq.mp (OrdinalCardinalities.omegaOne.trans hc.symm)
  refine ⟨fun h ↦ aleph0_lt_aleph_one.not_ge (hc ▸ mk_le_aleph0_iff.mpr h),
    inferInstance, inferInstance, fun A ↦ ?_⟩
  obtain ⟨H, h₀, h₁⟩ := h (fun i ↦ R (e i).val) {i | e i ∉ A}
  have he : A = ⋂ n : ℕ, ⋃ k ∈ H, ⋃ _ : n < k, {x : X | k ∈ R x.val} := by
    ext x
    obtain ⟨i, rfl⟩ := e.surjective x
    rw [show e i ∈ A ↔ (H ∩ R (e i).val).Infinite from ?_, infinite_iff_exists_gt]
    · simp only [mem_iInter, mem_iUnion, exists_prop, mem_ofPred, Set.mem_inter_iff]
      exact forall_congr' fun _ ↦ exists_congr fun _ ↦ by tauto
    constructor
    · intro ha
      refine h₁ i (hi _) fun j hj ↦ hd _ _ ?_
      exact fun hh ↦ hj (Subtype.ext hh ▸ ha)
    exact fun hh ↦ by_contra fun ha ↦ hh (h₀ i ha)
  rw [he]
  exact IsGδ.iInter_of_isOpen fun _ ↦ isOpen_iUnion fun k ↦ isOpen_iUnion fun _ ↦
    isOpen_iUnion fun _ ↦ (ho k).preimage continuous_subtypeVal

/-- Weak separation and a small splitting number refute the catalogue implication. -/
public theorem disproved (h : WeakSeparation ∧ CardinalCharacteristics.splittingNumber = ℵ₁) :
    ¬ SelectionAndReals.AllAlephOneRealsQSetImpliesPGreaterAlephOne :=
  fun hp ↦ (hp fun _ ↦ qset h.1).not_ge (pseudoIntersectionNumber_le_splittingNumber.trans h.2.le)

end TopologyByExample.OpenProblems.Resolved.TbeOp0143
