/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FoldedFan
public import Mathlib.Topology.Homotopy.Contractible
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# A contraction of the folded fan fixing the vertex

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function

namespace TopologyByExample.PlanarLipschitz

open TopologyByExample.FoldedFan
open scoped unitInterval

namespace Flatten

/-- This map collapses the whole possible range of each family of
folds to its centre. -/
def compress (t : ℝ) := max (min (2 * t) 1) (min (2 * t - 2) 3)

private theorem compress_mem (t : Height) : compress t.val ∈ Height := by
  exact ⟨le_max_of_le_left (le_min (mul_nonneg (by norm_num) t.property.1) zero_le_one),
    max_le (min_le_of_right_le (by norm_num)) (min_le_of_right_le (by norm_num))⟩

private theorem compress_fold {c : Address} {t u : ℝ} (h : Fold c t u) :
    compress t = level c := by
  have hr := (bounds c).2
  unfold Fold low high at h
  unfold compress
  rcases level_cases c with e | e
  · rw [min_eq_right (by linarith : 1 ≤ 2 * t),
      max_eq_left (min_le_of_left_le (by linarith)), e]
  rw [min_eq_right (by linarith : 3 ≤ 2 * t - 2),
    max_eq_right (min_le_of_right_le (by norm_num)), e]

/-- First interpolate from the original height to the compressed
height. Then interpolate to zero. -/
def move (s : I) (t : ℝ) : ℝ :=
  max (1 - 2 * s.val) 0 * t + min (2 * s.val) (2 - 2 * s.val) * compress t

private theorem move_first {s : I} (hs : 2 * s.val ≤ 1) (t : ℝ) :
    move s t = (1 - 2 * s.val) * t + 2 * s.val * compress t := by
  rw [move, max_eq_left (by linarith), min_eq_left (by linarith)]

private theorem move_last {s : I} (hs : 1 ≤ 2 * s.val) (t : ℝ) :
    move s t = (2 - 2 * s.val) * compress t := by
  rw [move, max_eq_right (by linarith), min_eq_right (by linarith), zero_mul, zero_add]

private theorem blend_mem {a b x y v : ℝ} (hx : x ∈ Icc a b) (hy : y ∈ Icc a b)
    (hv : 0 ≤ v) (hv' : v ≤ 1) : (1 - v) * x + v * y ∈ Icc a b :=
  convex_Icc a b hx hy (sub_nonneg.mpr hv') hv (sub_add_cancel _ _)

private theorem move_mem (s : I) (t : Height) : move s t.val ∈ Height := by
  rcases le_total (2 * s.val) 1 with h | h
  · rw [move_first h]
    exact blend_mem t.property (compress_mem t) (by linarith [s.property.1]) h
  rw [move_last h]
  have ht := compress_mem t
  exact ⟨mul_nonneg (by linarith [s.property.2]) ht.1,
    (mul_le_of_le_one_left ht.1 (by linarith)).trans ht.2⟩

/-- The new height agrees at the vertex and carries every identified
pair to another identified pair. -/
private def shift (s : I) (t : Height) : Height := ⟨_, move_mem s t⟩

private theorem move_zero (s : I) {t : Height} (ht : t.val = 0) : (shift s t).val = 0 := by
  simp [shift, move, ht, compress]

private theorem compatible (s : I) {p q : Address × Height} (h : Rel p q) :
    point p.1 (shift s p.2) = point q.1 (shift s q.2) := by
  apply FoldedFan.eq_iff.mpr
  rcases h with h | ⟨e, h⟩
  · exact .inl ⟨move_zero s h.1, move_zero s h.2⟩
  refine .inr ⟨e, ?_⟩
  rcases h with h | h
  · exact .inl (congrArg (fun t ↦ move s t) h)
  change move s p.2.val = move s q.2.val ∨ Fold p.1 (move s p.2.val) (move s q.2.val)
  rcases le_total (2 * s.val) 1 with hs | hs
  · right
    rw [move_first hs, move_first hs, compress_fold h, compress_fold h.symm]
    refine ⟨?_, ?_⟩
    · linear_combination (1 - 2 * s.val) * h.1
    exact blend_mem h.2 ⟨(limits p.1).2.1, (limits p.1).2.2.1⟩
      (by linarith [s.property.1]) hs
  left
  rw [move_last hs, move_last hs, compress_fold h, compress_fold h.symm]

/-- The two-stage motion on the quotient. -/
private def contract (s : I) : Space → Space :=
  Quotient.lift (s := gluing) (fun p ↦ point p.1 (shift s p.2)) fun _ _ h ↦ compatible s h

private theorem continuous_contract : Continuous (uncurry contract) := by
  let q : I × (Address × Height) → I × Space :=
    Prod.map id (fun p ↦ point p.1 p.2)
  have hq : IsQuotientMap q := by
    have h : Continuous q := continuous_fst.prodMk (continuous_quot.comp continuous_snd)
    apply h.isClosedMap.isQuotientMap h
    refine Surjective.prodMap surjective_id fun y ↦ ?_
    obtain ⟨c, t, he⟩ := exists_rep y
    exact ⟨(c, t), he⟩
  rw [hq.continuous_iff]
  change Continuous (fun z : I × (Address × Height) ↦ point z.2.1 (shift z.1 z.2.2))
  suffices h : Continuous (fun z : I × (Address × Height) ↦ shift z.1 z.2.2) from
    continuous_quot.comp ((continuous_fst.comp continuous_snd).prodMk h)
  apply Continuous.subtype_mk
  unfold move compress
  fun_prop

end Flatten

open Flatten

/-- The folded fan admits a strong deformation retraction to the vertex. -/
theorem folded_pointed :
    (ContinuousMap.id Space).HomotopicRel (ContinuousMap.const _ apex) {apex} := by
  refine ⟨⟨⟨⟨uncurry contract, continuous_contract⟩, ?_, ?_⟩, ?_⟩⟩
  · intro x
    obtain ⟨c, t, rfl⟩ := exists_rep x
    change point c (shift 0 t) = point c t
    exact congrArg (point c) (Subtype.ext (by norm_num [shift, move]))
  · intro x
    obtain ⟨c, t, rfl⟩ := exists_rep x
    change point c (shift 1 t) = apex
    rw [show shift 1 t = start from Subtype.ext (by norm_num [shift, move, start]), point_start]
  intro s x hx
  rw [mem_singleton_iff.mp hx]
  change point (fun _ ↦ false) (shift s start) = apex
  rw [show shift s start = start from Subtype.ext (move_zero s rfl), point_start]

/-- The folded fan is contractible. -/
theorem folded_contractible : ContractibleSpace Space :=
  (contractible_iff_id_nullhomotopic _).mpr ⟨apex, folded_pointed.homotopic⟩

end TopologyByExample.PlanarLipschitz
