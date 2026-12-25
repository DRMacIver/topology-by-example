/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Algebra.Module.ContinuousLinearMap.PiProd
public import Mathlib.Topology.MetricSpace.Basic
public import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Topology.PartitionOfUnity
import Mathlib.Topology.MetricSpace.HausdorffDistance
import Mathlib.Topology.EMetricSpace.Paracompact

/-!
# A linear extension operator which is continuous for pointwise convergence

Let `Q` be a closed subset of a metric space `X`. There is a linear map of all real functions on
`X`, continuous for pointwise convergence, which only uses the values on `Q`, turns functions
which are continuous on `Q` into continuous functions with the same values on `Q`, and does not
increase bounds. This is Dugundji's theorem (J. Dugundji, *An extension of Tietze's theorem*,
Pacific J. Math. 1 (1951), 353–367), with Dugundji's proof: outside `Q` the extension is a locally
finite average of values at nearby points of `Q`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Filter Metric

namespace TopologyByExample.OpenProblems.Resolved.PointwiseExtender

private theorem abs_average_sub_le {ι : Type*} {s : Finset ι} {w b : ι → ℝ} {c ε : ℝ}
    (hw : ∀ i, 0 ≤ w i) (hs : ∑ i ∈ s, w i = 1) (hb : ∀ i ∈ s, |b i - c| ≤ ε) :
    |∑ i ∈ s, w i * b i - c| ≤ ε := by
  have h : ∑ i ∈ s, w i * b i - c = ∑ i ∈ s, w i * (b i - c) := by
    simp only [mul_sub, Finset.sum_sub_distrib, ← Finset.sum_mul, hs, one_mul]
  rw [h]
  calc |∑ i ∈ s, w i * (b i - c)| ≤ ∑ i ∈ s, |w i * (b i - c)| := Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ i ∈ s, w i * ε := Finset.sum_le_sum fun i hi ↦ by
        rw [abs_mul, abs_of_nonneg (hw i)]
        exact mul_le_mul_of_nonneg_left (hb i hi) (hw i)
    _ = ε := by rw [← Finset.sum_mul, hs, one_mul]

/-- **Dugundji's extension theorem** for the topology of pointwise convergence. -/
theorem exists_extender {X : Type*} [MetricSpace X] {Q : Set X} (hQ : IsClosed Q) :
    ∃ e : (X → ℝ) →L[ℝ] (X → ℝ), (∀ f, ∀ x ∈ Q, e f x = f x) ∧
      (∀ f, ContinuousOn f Q → Continuous (e f)) ∧
      ∀ f b, 0 ≤ b → (∀ x ∈ Q, |f x| ≤ b) → ∀ x, |e f x| ≤ b := by
  classical
  rcases Q.eq_empty_or_nonempty with rfl | hne
  · exact ⟨0, fun _ _ h ↦ h.elim, fun _ _ ↦ continuous_const, fun f b hb _ x ↦ by simpa using hb⟩
  have hpos (x : ↥Qᶜ) : 0 < infDist x.val Q := (hQ.notMem_iff_infDist_pos hne).1 x.property
  have ha (i : ↥Qᶜ) : ∃ a ∈ Q, dist i.val a < 2 * infDist i.val Q :=
    (infDist_lt_iff hne).1 (by linarith [hpos i])
  choose a haQ ha using ha
  let U : ↥Qᶜ → Set ↥Qᶜ := fun i ↦ ball i (infDist i.val Q / 4)
  obtain ⟨p, hp⟩ := PartitionOfUnity.exists_isSubordinate isClosed_univ U (fun _ ↦ isOpen_ball)
    fun x _ ↦ mem_iUnion.2 ⟨x, mem_ball_self (by linarith [hpos x])⟩
  have hsum (x : ↥Qᶜ) : ∑ i ∈ p.finsupport x, p i x = 1 := p.sum_finsupport (mem_univ x)
  -- the points used at `x` are close to `x`
  have hclose (x i : ↥Qᶜ) (hi : i ∈ p.finsupport x) (y : X) (hy : y ∈ Q) :
      dist (a i) y ≤ 4 * dist x.val y := by
    have h1 : x ∈ U i := hp i (subset_tsupport _ ((p.mem_finsupport x).1 hi))
    have h1 : dist x.val i.val < infDist i.val Q / 4 := h1
    have h2 : infDist i.val Q ≤ infDist x.val Q + dist i.val x.val := infDist_le_infDist_add_dist
    have h3 : infDist x.val Q ≤ dist x.val y := infDist_le_dist_of_mem hy
    have h4 := ha i
    have h5 := dist_triangle4 (a i) i.val x.val y
    rw [dist_comm i.val x.val] at h2 h5
    rw [dist_comm (a i) i.val] at h5
    linarith
  let e : (X → ℝ) →L[ℝ] (X → ℝ) := ContinuousLinearMap.pi fun x ↦
    if h : x ∈ Q then ContinuousLinearMap.proj x
    else ∑ i ∈ p.finsupport ⟨x, h⟩, p i ⟨x, h⟩ • ContinuousLinearMap.proj (a i)
  have he1 (f : X → ℝ) (x : X) (hx : x ∈ Q) : e f x = f x := by
    simp only [e, ContinuousLinearMap.coe_pi', dite_eq_left hx, ContinuousLinearMap.proj_apply]
  have he2 (f : X → ℝ) (x : ↥Qᶜ) : e f x = ∑ i ∈ p.finsupport x, p i x * f (a i) := by
    have hx : x.val ∉ Q := x.property
    simp only [e, ContinuousLinearMap.coe_pi', dite_eq_right hx, sum_apply,
      smul_apply, ContinuousLinearMap.proj_apply, smul_eq_mul, Subtype.coe_eta]
  refine ⟨e, he1, fun f hf ↦ continuous_iff_continuousAt.2 fun x ↦ ?_, fun f b hb hfb x ↦ ?_⟩
  · by_cases hx : x ∈ Q
    · refine Metric.continuousAt_iff.2 fun ε hε ↦ ?_
      obtain ⟨δ, hδ, hfδ⟩ := Metric.continuousWithinAt_iff.1 (hf x hx) (ε / 2) (half_pos hε)
      refine ⟨δ / 4, by positivity, fun {y} hy ↦ ?_⟩
      rw [he1 f x hx, Real.dist_eq]
      by_cases hyQ : y ∈ Q
      · rw [he1 f y hyQ, ← Real.dist_eq]
        exact (hfδ hyQ (by linarith)).trans (by linarith)
      · refine lt_of_le_of_lt ?_ (half_lt_self hε)
        have h1 := he2 f ⟨y, hyQ⟩
        rw [h1]
        refine abs_average_sub_le (fun i ↦ p.nonneg i _) (hsum _) fun i hi ↦ ?_
        rw [← Real.dist_eq]
        exact (hfδ (haQ i) ((hclose _ i hi x hx).trans_lt (by
          change 4 * dist y x < δ
          linarith))).le
    · have hc : Continuous fun x : ↥Qᶜ ↦ e f x := by
        have h : (fun x : ↥Qᶜ ↦ e f x) = fun x ↦ ∑ᶠ i, p i x • f (a i) := funext fun x ↦ by
          rw [he2, ← p.sum_finsupport_smul_eq_finsum (x₀ := x) fun i _ ↦ f (a i)]
          rfl
        rw [h]
        exact p.continuous_finsum_smul fun i _ _ ↦ continuousAt_const
      exact (continuousOn_iff_continuous_domRestrict.2 hc).continuousAt
        (hQ.isOpen_compl.mem_nhds hx)
  · by_cases hx : x ∈ Q
    · rw [he1 f x hx]
      exact hfb x hx
    · have h1 := he2 f ⟨x, hx⟩
      rw [h1, ← sub_zero (∑ i ∈ _, _)]
      refine abs_average_sub_le (fun i ↦ p.nonneg i _) (hsum _) fun i _ ↦ ?_
      rw [sub_zero]
      exact hfb _ (haQ i)

end TopologyByExample.OpenProblems.Resolved.PointwiseExtender

end
