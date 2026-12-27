/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
import TopologyByExample.OpenProblems.Resolved.CpSelectCount
import Mathlib.Analysis.Normed.Group.FunctionSeries
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic.NormNum

/-!
# A countable obstruction away from any countable set

Suppose all countable prescriptions of interval values away from C extend.
Lindelöfness of the real function space then lets us prescribe values on the
whole complement. For each point of C in the closure of some countable
subset of that complement, discard one such subset. Every countable subset
B of the remainder now has closure disjoint from C. Indeed, the two
prescribed constant values zero and one would separate B from any discarded
set. Thus one can lift unbounded integer prescriptions on B by taking
reciprocals and keeping the denominator positive on C.
This contradicts Lindelöfness when the remainder is uncountable.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace
open TopologyByExample.OpenProblems.QagtPartQ3

namespace TopologyByExample.OpenProblems.Resolved.CpSelect

variable {X : Type} [TopologicalSpace X]

private theorem extend_all [LindelofSpace (CpSpace X)] (C : Set X)
    (h : ∀ B : Set X, B.Countable → Disjoint B C → ∀ z : X → unitInterval,
      ∃ f : CpUnitInterval X, ∀ x ∈ B, f.val x = z x)
    (z : X → unitInterval) : ∃ f : X → ℝ, Continuous f ∧ ∀ x ∉ C, f x = z x := by
  let F (x : ↥Cᶜ) := {f : CpSpace X | f.val x.val = (z x.val).val}
  have ev (x : X) : Continuous (fun f : CpSpace X ↦ f.val x) :=
    (continuous_apply x).comp continuous_subtypeVal
  have hc (x : ↥Cᶜ) : IsClosed (F x) := isClosed_eq (ev x.val) continuous_const
  have hF (s : Set ↥Cᶜ) (hs : s.Countable) :
      ((univ : Set (CpSpace X)) ∩ ⋂ i ∈ s, F i).Nonempty := by
    have hd : Disjoint (Subtype.val '' s) C := by
      rw [disjoint_left]
      rintro _ ⟨x, _, rfl⟩
      exact x.property
    obtain ⟨g, hg⟩ := h _ (hs.image Subtype.val) hd z
    refine ⟨⟨fun x ↦ (g.val x).val, continuous_subtypeVal.comp g.property⟩,
      mem_univ _, mem_iInter₂.mpr fun i hi ↦ ?_⟩
    exact congrArg Subtype.val (hg _ (mem_image_of_mem _ hi))
  obtain ⟨f, _, hf⟩ := isLindelof_univ.inter_iInter_nonempty F hc hF
  exact ⟨f.val, f.property, fun x hx ↦ mem_iInter.mp hf ⟨x, hx⟩⟩

private theorem thin (C : Set X) (hC : C.Countable)
    (h : ∀ z : X → unitInterval, ∃ f : X → ℝ, Continuous f ∧ ∀ x ∉ C, f x = z x) :
    ∃ R : Set X, R.Countable ∧ C ⊆ R ∧
      ∀ B : Set X, B.Countable → B ⊆ Rᶜ → Disjoint C (closure B) := by
  classical
  let := hC.to_subtype
  have pick (x : C) : ∃ S : Set X, S.Countable ∧ S ⊆ Cᶜ ∧
      (∀ B : Set X, B.Countable → B ⊆ Cᶜ → x.val ∈ closure B → x.val ∈ closure S) := by
    by_cases h : ∃ S : Set X, S.Countable ∧ S ⊆ Cᶜ ∧ x.val ∈ closure S
    · obtain ⟨S, hs, ht, hm⟩ := h
      exact ⟨S, hs, ht, fun _ _ _ _ ↦ hm⟩
    exact ⟨∅, countable_empty, empty_subset _, fun B hb hbc hx ↦ (h ⟨B, hb, hbc, hx⟩).elim⟩
  choose S hs ht hm using pick
  let R := C ∪ ⋃ x, S x
  refine ⟨R, hC.union (countable_iUnion hs), subset_union_left, fun B hb hbr ↦ ?_⟩
  rw [disjoint_left]
  intro x hx hxb
  let c : C := ⟨x, hx⟩
  have hbc : B ⊆ Cᶜ := hbr.trans (compl_subset_compl.mpr subset_union_left)
  obtain ⟨f, hf, he⟩ := h (fun y ↦ if y ∈ B then 0 else 1)
  have hz : closure B ⊆ {y | f y = 0} := by
    refine closure_minimal (fun y hy ↦ ?_) (isClosed_eq hf continuous_const)
    change f y = 0
    simp [he y (hbc hy), hy]
  have ho : closure (S c) ⊆ {y | f y = 1} := by
    refine closure_minimal (fun y hy ↦ ?_) (isClosed_eq hf continuous_const)
    have hn : y ∉ B := fun h ↦ hbr h (Or.inr (mem_iUnion.mpr ⟨c, hy⟩))
    change f y = 1
    simp [he y (ht c hy), hn]
  exact zero_ne_one ((show f x = 0 from hz hxb).symm.trans (ho (hm c B hb hbc hxb)))

private theorem bump [T35Space X] (B C : Set X) (hc : C.Countable)
    (hd : Disjoint C (closure B)) :
    ∃ g : X → ℝ, Continuous g ∧ (∀ x, 0 ≤ g x) ∧ (∀ x ∈ B, g x = 0) ∧ ∀ x ∈ C, 0 < g x := by
  rcases C.eq_empty_or_nonempty with rfl | hn
  · exact ⟨fun _ ↦ 0, continuous_const, fun _ ↦ le_rfl, fun _ _ ↦ rfl, by simp⟩
  obtain ⟨e, he⟩ := hc.exists_eq_range hn
  have hx (n : ℕ) : e n ∈ C := he.symm ▸ mem_range_self n
  choose u hu hz ho using fun n ↦ CompletelyRegularSpace.completely_regular (e n)
    (closure B) isClosed_closure (disjoint_left.mp hd (hx n))
  let a (n : ℕ) := (1 / 2 : ℝ) ^ n
  have hp (n : ℕ) : 0 < a n := pow_pos (by norm_num) _
  let t (n : ℕ) (x : X) := a n * (1 - (u n x).val)
  have hs : Summable a := summable_geometric_of_lt_one (by norm_num) (by norm_num)
  have hn (n : ℕ) (x : X) : 0 ≤ t n x :=
    mul_nonneg (hp n).le (sub_nonneg.mpr (u n x).property.2)
  have hle (n : ℕ) (x : X) : ‖t n x‖ ≤ a n := by
    rw [Real.norm_of_nonneg (hn n x)]
    exact mul_le_of_le_one_right (hp n).le (sub_le_self _ (u n x).property.1)
  have ht (n : ℕ) : Continuous (t n) :=
    continuous_const.mul (continuous_const.sub (continuous_subtypeVal.comp (hu n)))
  refine ⟨_, continuous_tsum ht hs hle, fun x ↦ tsum_nonneg fun n ↦ hn n x,
    fun x hx ↦ ?_, fun x hx ↦ ?_⟩
  · have hu' (n : ℕ) : u n x = 1 := ho n (subset_closure hx)
    change ∑' n, t n x = 0
    simp [t, hu']
  obtain ⟨n, rfl⟩ := he ▸ hx
  have hsum : Summable (fun k ↦ t k (e n)) := Summable.of_norm_bounded hs fun k ↦ hle k _
  have heq : t n (e n) = a n := by simp [t, hz]
  exact (hp n).trans_le (heq.ge.trans (hsum.le_tsum n fun k _ ↦ hn k _))

/-- One countable prescription away from C must fail to extend. -/
public theorem exists_bad [T35Space X] (hX : ¬Countable X) [LindelofSpace (CpSpace X)]
    (C : Set X) (hC : C.Countable) :
    ∃ B : Set X, B.Countable ∧ Disjoint B C ∧ ∃ z : X → unitInterval,
      ¬∃ f : CpUnitInterval X, ∀ x ∈ B, f.val x = z x := by
  classical
  by_contra h
  have hall := extend_all C (fun B hb hd z ↦ by
    by_contra hn
    exact h ⟨B, hb, hd, z, hn⟩)
  obtain ⟨R, hr, hc, hd⟩ := thin C hC hall
  suffices h : Rᶜ.Countable by
    exact hX (countable_univ_iff.mp (by simpa using hr.union h))
  apply countable_of_lifts
  intro B hb hbr u
  let w (b : B) := (u b : ℝ) + 1
  have hw (b : B) : 1 ≤ w b := le_add_of_nonneg_left (Nat.cast_nonneg _)
  have hp (b : B) : 0 < w b := zero_lt_one.trans_le (hw b)
  let z (x : X) : unitInterval := if hx : x ∈ B then
    ⟨(w ⟨x, hx⟩)⁻¹, (inv_pos.mpr (hp _)).le, inv_le_one_of_one_le₀ (hw _)⟩ else 1
  obtain ⟨f, hf, he⟩ := hall z
  obtain ⟨g, hg, hn, hz, hpos⟩ := bump B C hC (hd B hb hbr)
  have hne (x : X) : |f x| + g x ≠ 0 := by
    apply ne_of_gt
    by_cases h : x ∈ C
    · exact add_pos_of_nonneg_of_pos (abs_nonneg _) (hpos x h)
    apply add_pos_of_pos_of_nonneg _ (hn x)
    rw [he x h]
    apply abs_pos.mpr
    by_cases h' : x ∈ B
    · simp only [z, dite_eq_left h']
      exact (inv_pos.mpr (hp _)).ne'
    simp [z, h']
  refine ⟨⟨_, (hf.abs.add hg).inv₀ hne⟩, fun b ↦ ?_⟩
  have hbc : b.val ∉ C := fun h ↦ hbr b.property (hc h)
  change (|f b.val| + g b.val)⁻¹ = w b
  rw [he _ hbc, hz _ b.property, add_zero]
  simp only [z, dite_eq_left b.property, abs_of_pos (inv_pos.mpr (hp b)), inv_inv]

end TopologyByExample.OpenProblems.Resolved.CpSelect
