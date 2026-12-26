/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ1
public import TopologyByExample.OpenProblems.Resolved.OddGrid
import TopologyByExample.OpenProblems.Resolved.TopologicalGroups
import TopologyByExample.OpenProblems.Resolved.Basic
import TopologyByExample.OpenProblems.Resolved.GraphDim
import TopologyByExample.OpenProblems.Resolved.Ribbon
import Mathlib.Tactic

/-!
# The relative dimension of products of metrizable spaces

For a subset `Q` of a space `X` let `dim*(Q, X) ≤ n` mean that every finite open cover of `X` has a
finite refinement by open subsets of `X` which covers `Q` and has order at most `n + 1` on `X`. We
refute the inequality `dim*(Q × R, X × Y) ≤ dim*(Q, X) + dim*(R, Y)` for metrizable spaces.

Let `X` be the cube `[0, 1]⁵`, let `Q` be the set of the points which for every `i` have at most
two coordinates that are odd multiples of `2⁻ⁱ`, and let `R = Y = ℝ`. Then `dim*(Q, X) ≤ 2`. If
`dim*(Q × ℝ, X × ℝ) ≤ 3`, then the covering dimension of `Q` is at most three. But the
cube contains a double cone whose two vertices lie in different members of the removed sequence of
closed sets, and the trace of `Q` on this double cone has dimension at least four.

The question is Question 3 of a paper of Georgiou and Megaritis on relative dimensions.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.StarProduct

open QagtPartQ1

/-- The coordinates of the double cone with vertices `(1/2, 1/2, 1/2, 1/2, 0)` and
`(1/4, 1/4, 1/4, 1/4, 1)`. -/
private noncomputable def coneVal (y : Cube) (k : Fin 5) : ℝ :=
  if k = 4 then y 4 else 1 / 2 - y 4 / 4 + y 4 * (1 - y 4) * (y k - 1 / 2) / 4

private theorem coneVal_mem (y : Cube) (k : Fin 5) : coneVal y k ∈ unitInterval := by
  unfold coneVal
  split_ifs
  · exact (y 4).property
  · obtain ⟨h0, h1⟩ := (y 4).property
    obtain ⟨h2, h3⟩ := (y k).property
    have h4 : 0 ≤ (y 4 : ℝ) * (1 - y 4) := mul_nonneg h0 (by linarith)
    have h5 : (y 4 : ℝ) * (1 - y 4) ≤ 1 := by nlinarith
    constructor <;> nlinarith

/-- The parametrization of the double cone by the cube. -/
private noncomputable def cone (y : Cube) : Cube := fun k ↦ ⟨coneVal y k, coneVal_mem y k⟩

private theorem continuous_cone : Continuous cone := by
  refine continuous_pi fun k ↦ Continuous.subtype_mk ?_ _
  unfold coneVal
  split_ifs <;> fun_prop

private theorem cone_last (y : Cube) : (cone y 4 : ℝ) = y 4 := by
  simp [cone, coneVal]

private theorem cone_of_ne (y : Cube) {k : Fin 5} (hk : k ≠ 4) :
    (cone y k : ℝ) = 1 / 2 - y 4 / 4 + y 4 * (1 - y 4) * (y k - 1 / 2) / 4 := by
  simp [cone, coneVal, hk]

private theorem cone_mem_one {y : Cube} (hy : y 4 = 0) : cone y ∈ skeleton 1 := by
  refine mem_skeleton {0, 1, 2} (by decide) fun k hk ↦ gap_eq_zero.2 ⟨0, ?_⟩
  rw [cone_of_ne y (by rintro rfl; revert hk; decide), hy]
  norm_num

private theorem cone_mem_two {y : Cube} (hy : y 4 = 1) : cone y ∈ skeleton 2 := by
  refine mem_skeleton {0, 1, 2} (by decide) fun k hk ↦ gap_eq_zero.2 ⟨0, ?_⟩
  rw [cone_of_ne y (by rintro rfl; revert hk; decide), hy]
  norm_num

private theorem cone_injective {x y : Cube} (h0 : x 4 ≠ 0) (h1 : x 4 ≠ 1) (h : cone x = cone y) :
    x = y := by
  have h4 : (x 4 : ℝ) = y 4 := by rw [← cone_last x, ← cone_last y, h]
  have h0' : (y 4 : ℝ) ≠ 0 := fun h ↦ h0 (Subtype.ext (h4.trans h))
  have h1' : 1 - (y 4 : ℝ) ≠ 0 := fun h ↦ h1 (Subtype.ext (h4.trans (sub_eq_zero.1 h).symm))
  refine funext fun k ↦ Subtype.ext ?_
  by_cases hk : k = 4
  · rw [hk, h4]
  · have h5 : (cone x k : ℝ) = cone y k := by rw [h]
    rw [cone_of_ne x hk, cone_of_ne y hk, h4] at h5
    have h6 : (y 4 : ℝ) * (1 - y 4) * (x k - y k) = 0 := by linarith
    exact sub_eq_zero.1 ((mul_eq_zero.1 h6).resolve_left (mul_ne_zero h0' h1'))

/-- The covering dimension of `thin` is at least four. -/
theorem not_coveringDimLe_thin : ¬ CoveringDimLe 3 thin := by
  intro h
  have hS : (⋃ i, cone ⁻¹' skeleton i)ᶜ = cone ⁻¹' thin := by
    rw [thin, preimage_compl, preimage_iUnion]
  refine Ribbon.not_coveringDimLe (m := 3) (R := fun i ↦ cone ⁻¹' skeleton i)
    (fun i ↦ (isClosed_skeleton i).preimage continuous_cone)
    (fun i j hij ↦ (pairwise_disjoint_skeleton hij).preimage cone) (a := 1) (b := 2) (by decide)
    (fun y hy ↦ cone_mem_one hy) (fun y hy ↦ cone_mem_two hy) ?_
  rw [hS]
  have hc : Continuous (thin.restrictPreimage cone) := continuous_cone.restrictPreimage
  have hi : Function.Injective (thin.restrictPreimage cone) := fun x y hxy ↦ by
    have hx : ∀ i, cone x.val ∉ skeleton i := fun i hi ↦ x.property (mem_iUnion.2 ⟨i, hi⟩)
    exact Subtype.ext (cone_injective (fun h ↦ hx 1 (cone_mem_one h))
      (fun h ↦ hx 2 (cone_mem_two h)) (congrArg Subtype.val hxy))
  exact DimBasic.coveringDimLe_of_isClosedEmbedding
    (IsClosedEmbedding.of_continuous_injective_isClosedMap hc hi
      (continuous_cone.isClosedMap.restrictPreimage thin)) h

/-- The product inequality for the relative dimension `dim*` fails for metrizable spaces. -/
theorem op4495 : ¬ GeorgiouMegaritisProductTheoremRelDimStarMetrizable := by
  intro h
  have hline : RelDimStarLe 1 (univ : Set ℝ) := fun k U hU hc ↦ by
    obtain ⟨m, V, hV, hVc, ho⟩ :=
      Solutions.TbeOp0478.realLine_coveringDimLe_one k U hU hc
    exact ⟨m, V, hV, hVc.ge, ho⟩
  exact not_coveringDimLe_thin (coveringDimLe_of_prod_real
    (h Cube ℝ thin univ 2 1 inferInstance inferInstance relDimStarLe_thin hline))

end TopologyByExample.OpenProblems.Resolved.StarProduct
