/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Norming
public import TopologyByExample.Theorems.Banach.Potential
import Mathlib.Tactic.Linarith

/-!
# Recovering the norm topology on a graph

Each distance to a fixed point is lower semicontinuous in the topology
induced by a norming map. Once the sum of the weighted distances is
continuous, each summand is upper semicontinuous as well. When the
centres are dense this recovers the norm topology.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Metric Topology TopologicalSpace

namespace TopologyByExample.Banach

variable {E F X : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] [TopologicalSpace X]

/-- Pointwise summable series of nonnegative lower semicontinuous functions
have lower semicontinuous sums. -/
theorem lowerSemicontinuous_real_tsum {ι : Type*} {u : ι → X → ℝ}
    (hl : ∀ n, LowerSemicontinuous (u n)) (hn : ∀ n x, 0 ≤ u n x)
    (hs : ∀ x, Summable (fun n ↦ u n x)) :
    LowerSemicontinuous (fun x ↦ ∑' n, u n x) := by
  intro x b hb
  obtain ⟨s, h⟩ := ((hs x).hasSum.eventually (lt_mem_nhds hb)).exists
  have hfin : LowerSemicontinuous (fun y ↦ ∑ i ∈ s, u i y) :=
    lowerSemicontinuous_sum fun i _ ↦ hl i
  exact (hfin x b h).mono fun y hy ↦ hy.trans_le ((hs y).sum_le_tsum s fun i _ ↦ hn i y)

/-- A nonnegative lower semicontinuous series with continuous sum
has continuous summands. -/
theorem continuous_term_of_continuous_tsum {ι : Type*} {u : ι → X → ℝ}
    (hl : ∀ n, LowerSemicontinuous (u n)) (hn : ∀ n x, 0 ≤ u n x)
    (hs : ∀ x, Summable (fun n ↦ u n x))
    (hc : Continuous (fun x ↦ ∑' n, u n x)) (n : ι) : Continuous (u n) := by
  classical
  let v := fun i x ↦ if i = n then 0 else u i x
  have hv : LowerSemicontinuous (fun x ↦ ∑' i, v i x) := by
    apply lowerSemicontinuous_real_tsum
    · intro i
      by_cases h : i = n
      · simpa only [v, ite_eq_left h] using
          (continuous_const (X := X) (y := (0 : ℝ))).lowerSemicontinuous
      · simpa only [v, ite_eq_right h] using hl i
    · intro i x
      exact ite_nonneg le_rfl (hn i x)
    · intro x
      exact (hasSum_ite_sub_hasSum (hs x).hasSum n).summable
  have hneg : LowerSemicontinuous (fun x ↦ -(u n x)) := by
    convert hv.add hc.neg.lowerSemicontinuous using 1
    ext x
    rw [Pi.neg_apply, (hs x).tsum_eq_add_tsum_ite n]
    unfold v
    ring
  refine continuous_iff_lower_upperSemicontinuous.mpr ⟨hl n, fun x a ha ↦ ?_⟩
  exact (hneg x (-a) (neg_lt_neg ha)).mono fun y hy ↦ neg_lt_neg_iff.mp hy

theorem IsNormingMap.continuous_of_distancePotential {J : E →L[ℝ] F}
    (h : IsNormingMap J) {d : ℕ → E} (hd : DenseRange d) {f : X → E}
    (hf : Continuous (fun x ↦ J (f x))) (hp : Continuous (fun x ↦ distancePotential d (f x))) :
    Continuous f := by
  have hu (i : ℕ) : LowerSemicontinuous (fun x ↦ distanceWeight d i * dist (f x) (d i)) := by
    have hJ : Continuous (fun x ↦ J (f x - d i)) := by
      simp_rw [map_sub]
      exact hf.sub (continuous_const (y := J (d i)))
    simp_rw [dist_eq_norm]
    exact (continuous_const.mul continuous_id).comp_lowerSemicontinuous
      (h.lowerSemicontinuous_norm (f := fun x ↦ f x - d i) hJ)
      (fun _ _ h ↦ mul_le_mul_of_nonneg_left h (distanceWeight_pos d i).le)
  have hc (i) := continuous_term_of_continuous_tsum hu
    (fun j _ ↦ mul_nonneg (distanceWeight_pos d j).le dist_nonneg)
    (fun x ↦ summable_distancePotential d (f x)) hp i
  refine continuous_iff_continuousAt.mpr fun x ↦ Metric.tendsto_nhds.mpr fun ε hε ↦ ?_
  obtain ⟨i, hi⟩ := Metric.denseRange_iff.mp hd (f x) _ (half_pos hε)
  have hi' := mul_lt_mul_of_pos_left hi (distanceWeight_pos d i)
  filter_upwards [(hc i).continuousAt.eventually (gt_mem_nhds hi')] with y hy
  have hb : dist (f y) (d i) < ε / 2 := (mul_lt_mul_iff_right₀ (distanceWeight_pos d i)).mp hy
  exact (dist_triangle_right (f y) (f x) (d i)).trans_lt (by linarith)

/-- Adjoining one continuous, convex, coercive height to a norming map
makes a topological embedding. -/
theorem IsNormingMap.isEmbedding_graph {J : E →L[ℝ] F} (h : IsNormingMap J)
    {d : ℕ → E} (hd : DenseRange d) :
    IsEmbedding (fun x ↦ (J x, distancePotential d x)) := by
  let G := fun x ↦ (J x, distancePotential d x)
  have hi : Function.Injective G := fun _ _ he ↦ h.injective (congrArg Prod.fst he)
  let e := Equiv.ofInjective G hi
  have he (x : range G) : G (e.symm x) = x.val := congrArg Subtype.val (e.apply_symm_apply x)
  have hc : Continuous (fun x ↦ G (e.symm x)) := continuous_subtypeVal.congr (fun x ↦ (he x).symm)
  let a : E ≃ₜ range G := ⟨e, (J.continuous.prodMk (continuous_distancePotential d)).subtype_mk _,
    h.continuous_of_distancePotential hd hc.fst hc.snd⟩
  exact IsEmbedding.subtypeVal.comp a.isEmbedding

/-- A continuous convex coercive height whose graph above the image of
a norming operator is a copy of its domain. -/
theorem IsNormingMap.exists_height [SeparableSpace E] {J : E →L[ℝ] F} (h : IsNormingMap J) :
    ∃ p : E → ℝ, Continuous p ∧ ConvexOn ℝ univ p ∧ (∀ x, ‖x‖ ≤ p x) ∧
      IsEmbedding (fun x ↦ (J x, p x)) := by
  let d : ℕ → E := fun n ↦ Nat.casesOn n 0 (denseSeq E)
  have hd : DenseRange d := by
    refine Dense.mono (s₁ := range (denseSeq E)) ?_ (denseRange_denseSeq E)
    rintro _ ⟨n, hn⟩
    exact ⟨n + 1, hn⟩
  exact ⟨distancePotential d, continuous_distancePotential d, convexOn_distancePotential d,
    norm_le_distancePotential d rfl, h.isEmbedding_graph hd⟩

end TopologyByExample.Banach
