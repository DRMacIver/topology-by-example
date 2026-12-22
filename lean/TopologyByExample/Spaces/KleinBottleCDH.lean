/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.MetricSpace.Contracting
public import TopologyByExample.Spaces.SparseTwin042
import TopologyByExample.Theorems.PolishSpacesCDHAndTail
import TopologyByExample.Theorems.SparseTwin085
import Mathlib.Tactic.TypeStar

/-!
# The Klein bottle is countable dense homogeneous

The Klein bottle is the orbit space of an action of a group on the plane by isometries moving
every point by at least `1`, so the projection is injective on balls of radius `1 / 2` and is an
open map; it restricts to an open embedding of such a ball. Transporting the plane's bump
homeomorphisms `z ↦ z + ψ(z) v` (with `ψ` a tent function supported on a small ball around
`p₀`) through this chart, and extending by the identity off the image of the closed ball, moves
the image of `p₀` to any nearby point by a homeomorphism supported in a given neighbourhood. The
Klein bottle is compact metrizable, so the local bump criterion makes it countable dense
homogeneous.

The tent bump homeomorphism of a complete normed space is the construction used for the plane in
`TopologyByExample.Theorems.PolishSpacesCDHAndTail`, repeated here because it is private there.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function
open scoped NNReal

namespace TopologyByExample.KleinBottleCDH

/-! ### Tent bump homeomorphisms -/

section Bump

variable {E : Type*} [NormedAddCommGroup E]

/-- The tent function `max 0 (1 - ‖z - x₀‖ / r)`. -/
def tent (x₀ : E) (r : ℝ) (z : E) : ℝ := max 0 (1 - ‖z - x₀‖ / r)

/-- The tent function is continuous. -/
theorem continuous_tent (x₀ : E) (r : ℝ) : Continuous (tent x₀ r) :=
  continuous_const.max
    (continuous_const.sub ((continuous_id.sub continuous_const).norm.div_const r))

/-- The tent function is `1` at its centre. -/
theorem tent_self (x₀ : E) (r : ℝ) : tent x₀ r x₀ = 1 := by simp [tent]

/-- The tent function is at most `1`. -/
theorem tent_le_one (x₀ : E) {r : ℝ} (hr : 0 < r) (z : E) : tent x₀ r z ≤ 1 :=
  max_le zero_le_one (by have := div_nonneg (norm_nonneg (z - x₀)) hr.le; linarith)

/-- The tent function is nonnegative. -/
theorem tent_nonneg (x₀ : E) (r : ℝ) (z : E) : 0 ≤ tent x₀ r z := le_max_left _ _

/-- The tent function vanishes off the ball of radius `r`. -/
theorem tent_eq_zero (x₀ : E) {r : ℝ} (hr : 0 < r) {z : E} (hz : z ∉ Metric.ball x₀ r) :
    tent x₀ r z = 0 := by
  rw [Metric.mem_ball, dist_eq_norm, not_lt] at hz
  have h1 : 1 ≤ ‖z - x₀‖ / r := (one_le_div hr).2 hz
  exact max_eq_left (by linarith)

/-- The tent function is `1 / r`-Lipschitz. -/
theorem abs_tent_sub_le (x₀ : E) {r : ℝ} (hr : 0 < r) (z w : E) :
    |tent x₀ r z - tent x₀ r w| ≤ ‖z - w‖ / r := by
  have h1 : |tent x₀ r z - tent x₀ r w| ≤ |(1 - ‖z - x₀‖ / r) - (1 - ‖w - x₀‖ / r)| := by
    rw [tent, tent, max_comm 0, max_comm 0]
    exact abs_max_sub_max_le_abs _ _ _
  have h2 : (1 - ‖z - x₀‖ / r) - (1 - ‖w - x₀‖ / r) = (‖w - x₀‖ - ‖z - x₀‖) / r := by ring
  rw [h2, abs_div, abs_of_pos hr] at h1
  have h3 : |‖w - x₀‖ - ‖z - x₀‖| ≤ ‖z - w‖ := by
    have h4 := abs_norm_sub_norm_le (w - x₀) (z - x₀)
    have heq : (w - x₀) - (z - x₀) = w - z := by abel
    rw [heq, norm_sub_rev w z] at h4
    exact h4
  exact h1.trans (div_le_div_of_nonneg_right h3 hr.le)

variable [NormedSpace ℝ E] [CompleteSpace E]

/-- The homeomorphism `z ↦ z + tent x₀ r z • v` of a complete normed space, for `‖v‖ ≤ r / 2`. -/
def bump (x₀ : E) (r : ℝ) (hr : 0 < r) (v : E) (hv : ‖v‖ ≤ r / 2) : E ≃ₜ E := by
  let f : E → E := fun z ↦ z + tent x₀ r z • v
  have hlip : ∀ z w : E, ‖tent x₀ r z • v - tent x₀ r w • v‖ ≤ (1 / 2 : ℝ) * ‖z - w‖ := by
    intro z w
    rw [← sub_smul, norm_smul, Real.norm_eq_abs]
    calc |tent x₀ r z - tent x₀ r w| * ‖v‖
        ≤ (‖z - w‖ / r) * (r / 2) :=
          mul_le_mul (abs_tent_sub_le x₀ hr z w) hv (norm_nonneg v)
            (div_nonneg (norm_nonneg _) hr.le)
      _ = (1 / 2 : ℝ) * ‖z - w‖ := by field_simp
  let T : E → E → E := fun y z ↦ y - tent x₀ r z • v
  have hT : ∀ y : E, ContractingWith (1 / 2 : ℝ≥0) (T y) := by
    intro y
    refine ⟨by norm_num, LipschitzWith.of_dist_le_mul fun z w ↦ ?_⟩
    rw [dist_eq_norm, dist_eq_norm]
    have heq : T y z - T y w = -(tent x₀ r z • v - tent x₀ r w • v) := by
      dsimp [T]; abel
    rw [heq, norm_neg]
    exact hlip z w
  have _ : Nonempty E := ⟨x₀⟩
  let g : E → E := fun y ↦ (hT y).fixedPoint (T y)
  have hright : ∀ y : E, f (g y) = y := fun y ↦ by
    have hfix : y - tent x₀ r (g y) • v = g y := (hT y).fixedPoint_isFixedPt
    change g y + tent x₀ r (g y) • v = y
    exact (eq_add_of_sub_eq hfix).symm
  have hleft : ∀ z : E, g (f z) = z := fun z ↦ by
    have hfix : IsFixedPt (T (f z)) z := by
      change f z - tent x₀ r z • v = z
      dsimp [f]; abel
    exact ((hT (f z)).fixedPoint_unique hfix).symm
  have hg : Continuous g := by
    refine LipschitzWith.continuous (K := 2) (LipschitzWith.of_dist_le_mul fun y₁ y₂ ↦ ?_)
    rw [dist_eq_norm, dist_eq_norm]
    have h1 : g y₁ = y₁ - tent x₀ r (g y₁) • v := ((hT y₁).fixedPoint_isFixedPt).symm
    have h2 : g y₂ = y₂ - tent x₀ r (g y₂) • v := ((hT y₂).fixedPoint_isFixedPt).symm
    have heq : g y₁ - g y₂ = (y₁ - y₂) - (tent x₀ r (g y₁) • v - tent x₀ r (g y₂) • v) := by
      conv_lhs => rw [h1, h2]
      abel
    have hle : ‖g y₁ - g y₂‖ ≤ ‖y₁ - y₂‖ + (1 / 2 : ℝ) * ‖g y₁ - g y₂‖ :=
      calc ‖g y₁ - g y₂‖
          = ‖(y₁ - y₂) - (tent x₀ r (g y₁) • v - tent x₀ r (g y₂) • v)‖ := congrArg norm heq
        _ ≤ ‖y₁ - y₂‖ + ‖tent x₀ r (g y₁) • v - tent x₀ r (g y₂) • v‖ := norm_sub_le _ _
        _ ≤ ‖y₁ - y₂‖ + (1 / 2 : ℝ) * ‖g y₁ - g y₂‖ := add_le_add le_rfl (hlip _ _)
    norm_num
    linarith
  exact
    { toFun := f
      invFun := g
      left_inv := hleft
      right_inv := hright
      continuous_toFun := continuous_id.add ((continuous_tent x₀ r).smul continuous_const)
      continuous_invFun := hg }

/-- The formula for the bump homeomorphism. -/
theorem bump_apply (x₀ : E) (r : ℝ) (hr : 0 < r) (v : E) (hv : ‖v‖ ≤ r / 2) (z : E) :
    bump x₀ r hr v hv z = z + tent x₀ r z • v := rfl

/-- The bump homeomorphism moves the centre by `v`. -/
theorem bump_self (x₀ : E) (r : ℝ) (hr : 0 < r) (v : E) (hv : ‖v‖ ≤ r / 2) :
    bump x₀ r hr v hv x₀ = x₀ + v := by
  simp [bump_apply, tent_self]

/-- The bump homeomorphism fixes the complement of the ball of radius `r`. -/
theorem bump_eq_self (x₀ : E) (r : ℝ) (hr : 0 < r) (v : E) (hv : ‖v‖ ≤ r / 2) {z : E}
    (hz : z ∉ Metric.ball x₀ r) : bump x₀ r hr v hv z = z := by
  simp [bump_apply, tent_eq_zero x₀ hr hz]

/-- The bump homeomorphism moves every point by at most `r / 2`. -/
theorem dist_bump_le (x₀ : E) (r : ℝ) (hr : 0 < r) (v : E) (hv : ‖v‖ ≤ r / 2) (z : E) :
    dist (bump x₀ r hr v hv z) z ≤ r / 2 := by
  rw [bump_apply, dist_eq_norm, add_sub_cancel_left, norm_smul, Real.norm_eq_abs,
    abs_of_nonneg (tent_nonneg x₀ r z)]
  calc tent x₀ r z * ‖v‖ ≤ 1 * (r / 2) :=
        mul_le_mul (tent_le_one x₀ hr z) hv (norm_nonneg v) zero_le_one
    _ = r / 2 := one_mul _

end Bump

/-- A map continuous on an open set `W` and equal to the identity off a closed set `K ⊆ W` is
continuous. -/
theorem continuous_of_eq_id_outside {X : Type*} [TopologicalSpace X] {W K : Set X}
    (hWo : IsOpen W) (hKc : IsClosed K) (hKW : K ⊆ W) {f : X → X} (hf : ContinuousOn f W)
    (hsupp : ∀ x ∉ K, f x = x) : Continuous f := by
  rw [continuous_iff_continuousAt]
  intro x
  by_cases hxW : x ∈ W
  · exact hf.continuousAt (hWo.mem_nhds hxW)
  · refine continuousAt_id.congr ?_
    filter_upwards [hKc.isOpen_compl.mem_nhds fun hxK => hxW (hKW hxK)] with y hy
    exact (hsupp y hy).symm

/-! ### Charts of the Klein bottle -/

open KleinBottle

/-- The projection is injective on balls of radius `1 / 2`. -/
theorem injOn_mk_ball (p₀ : ℝ × ℝ) : InjOn mk (Metric.ball p₀ (1 / 2)) := by
  intro a ha b hb hab
  obtain ⟨g, hg⟩ := mk_eq_iff.1 hab
  by_cases h1 : g = 1
  · rw [h1, one_smul] at hg; exact hg.symm
  · have h2 := KleinGroup.one_le_dist_smul h1 b
    rw [hg] at h2
    have h3 : dist a b < 1 := by
      have := dist_triangle a p₀ b
      rw [Metric.mem_ball] at ha hb
      rw [dist_comm p₀ b] at this
      linarith
    linarith

/-- The Klein bottle is second countable. -/
theorem secondCountableTopology : SecondCountableTopology KleinBottle :=
  IsOpenQuotientMap.secondCountableTopology (π := mk)
    ⟨surjective_mk, continuous_mk, isOpenMap_mk⟩

/-- Bump homeomorphisms of the Klein bottle. -/
theorem exists_bump (x : KleinBottle) (U : Set KleinBottle) (hU : IsOpen U) (hx : x ∈ U) :
    ∃ V : Set KleinBottle, IsOpen V ∧ x ∈ V ∧ V ⊆ U ∧
      ∀ y ∈ V, ∃ h : KleinBottle ≃ₜ KleinBottle, h x = y ∧ ∀ z ∉ U, h z = z := by
  obtain ⟨p₀, rfl⟩ := surjective_mk x
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 (hU.preimage continuous_mk) p₀ hx
  set r : ℝ := min (ε / 2) (1 / 4) with hr_def
  have hr : 0 < r := lt_min (half_pos hε) (by norm_num)
  have hrε : r < ε := (min_le_left _ _).trans_lt (half_lt_self hε)
  have hr4 : r ≤ 1 / 4 := min_le_right _ _
  let B : Set (ℝ × ℝ) := Metric.ball p₀ (1 / 2)
  let f : B → KleinBottle := fun b => mk b.val
  have hfc : Continuous f := continuous_mk.comp continuous_subtypeVal
  have hfi : Injective f := fun a b h => Subtype.ext (injOn_mk_ball p₀ a.property b.property h)
  have hfo : IsOpenMap f := isOpenMap_mk.comp Metric.isOpen_ball.isOpenMap_subtypeVal
  have hfe : IsOpenEmbedding f := .of_continuous_injective_isOpenMap hfc hfi hfo
  let Φ : B ≃ₜ range f := hfe.isEmbedding.toHomeomorph
  let W : Set KleinBottle := range f
  have hWo : IsOpen W := hfe.isOpen_range
  let K : Set KleinBottle := mk '' Metric.closedBall p₀ r
  have hKc : IsClosed K := ((isCompact_closedBall p₀ r).image continuous_mk).isClosed
  have hcB : Metric.closedBall p₀ r ⊆ B := Metric.closedBall_subset_ball (by linarith)
  have hKW : K ⊆ W := by
    rintro _ ⟨q, hq, rfl⟩
    exact ⟨⟨q, hcB hq⟩, rfl⟩
  have hKU : K ⊆ U := by
    rintro _ ⟨q, hq, rfl⟩
    exact hball (Metric.closedBall_subset_ball hrε hq)
  refine ⟨mk '' Metric.ball p₀ (r / 2), isOpenMap_mk _ Metric.isOpen_ball,
    ⟨p₀, Metric.mem_ball_self (half_pos hr), rfl⟩, ?_, ?_⟩
  · rintro _ ⟨q, hq, rfl⟩
    exact hball (Metric.ball_subset_ball (by linarith) hq)
  rintro _ ⟨q, hq, rfl⟩
  have hv : ‖q - p₀‖ ≤ r / 2 := (dist_eq_norm q p₀ ▸ (Metric.mem_ball.1 hq)).le
  let E := bump p₀ r hr (q - p₀) hv
  have hEB : ∀ b ∈ B, E b ∈ B := by
    intro b hb
    by_cases hbr : b ∈ Metric.ball p₀ r
    · rw [Metric.mem_ball] at hbr ⊢
      have := dist_bump_le p₀ r hr (q - p₀) hv b
      have := dist_triangle (E b) b p₀
      linarith
    · rw [show E b = b from bump_eq_self p₀ r hr _ hv hbr]; exact hb
  have hEsB : ∀ b ∈ B, E.symm b ∈ B := by
    intro b hb
    by_cases hbr : E.symm b ∈ Metric.ball p₀ r
    · exact Metric.ball_subset_ball (by linarith) hbr
    · have := bump_eq_self p₀ r hr _ hv hbr
      rw [Homeomorph.apply_symm_apply] at this
      rw [← this]; exact hb
  let EB : B → B := fun b => ⟨E b, hEB b b.property⟩
  let EBs : B → B := fun b => ⟨E.symm b, hEsB b b.property⟩
  have hEB_c : Continuous EB := (E.continuous.comp continuous_subtypeVal).subtype_mk _
  have hEBs_c : Continuous EBs := (E.symm.continuous.comp continuous_subtypeVal).subtype_mk _
  have hEBs_EB : ∀ b, EBs (EB b) = b := fun b => Subtype.ext (E.symm_apply_apply b.val)
  have hEB_EBs : ∀ b, EB (EBs b) = b := fun b => Subtype.ext (E.apply_symm_apply b.val)
  classical
  let F : (B → B) → KleinBottle → KleinBottle := fun G z =>
    if hz : z ∈ W then f (G (Φ.symm ⟨z, hz⟩)) else z
  have hF_f : ∀ (G : B → B) (b : B), F G (f b) = f (G b) := by
    intro G b
    have hmem : f b ∈ W := ⟨b, rfl⟩
    simp only [F, hmem, dite_true]
    congr 2
    exact Φ.symm_apply_eq.2 (Subtype.ext rfl)
  have hF_out : ∀ G : B → B, (∀ b : B, b.val ∉ Metric.ball p₀ r → G b = b) →
      ∀ z ∉ K, F G z = z := by
    intro G hG z hz
    by_cases hzW : z ∈ W
    · obtain ⟨b, rfl⟩ := hzW
      rw [hF_f, hG b fun hb => hz ⟨b.val, Metric.ball_subset_closedBall hb, rfl⟩]
    · simp [F, hzW]
  have hF_cont : ∀ G : B → B, Continuous G →
      (∀ b : B, b.val ∉ Metric.ball p₀ r → G b = b) → Continuous (F G) := by
    intro G hG hGs
    refine continuous_of_eq_id_outside hWo hKc hKW ?_ (hF_out G hGs)
    rw [continuousOn_iff_continuous_domRestrict]
    have : W.domRestrict (F G) = fun z : W => f (G (Φ.symm z)) := by
      funext z
      simp [F, domRestrict, z.property]
    rw [this]
    exact hfc.comp (hG.comp Φ.symm.continuous)
  have hEB_s : ∀ b : B, b.val ∉ Metric.ball p₀ r → EB b = b := fun b hb =>
    Subtype.ext (bump_eq_self p₀ r hr _ hv hb)
  have hEBs_s : ∀ b : B, b.val ∉ Metric.ball p₀ r → EBs b = b := fun b hb => by
    have h1 := hEB_s b hb
    conv_lhs => rw [← h1]
    exact hEBs_EB b
  have hinv1 : ∀ z, F EBs (F EB z) = z := by
    intro z
    by_cases hzW : z ∈ W
    · obtain ⟨b, rfl⟩ := hzW
      rw [hF_f, hF_f, hEBs_EB]
    · simp [F, hzW]
  have hinv2 : ∀ z, F EB (F EBs z) = z := by
    intro z
    by_cases hzW : z ∈ W
    · obtain ⟨b, rfl⟩ := hzW
      rw [hF_f, hF_f, hEB_EBs]
    · simp [F, hzW]
  refine ⟨⟨⟨F EB, F EBs, hinv1, hinv2⟩, hF_cont EB hEB_c hEB_s, hF_cont EBs hEBs_c hEBs_s⟩,
    ?_, fun z hz => hF_out EB hEB_s z fun hzK => hz (hKU hzK)⟩
  change F EB (f ⟨p₀, Metric.mem_ball_self (by norm_num)⟩) = mk q
  rw [hF_f]
  change mk (E p₀) = mk q
  rw [show E p₀ = p₀ + (q - p₀) from bump_self p₀ r hr _ hv, add_sub_cancel]

/-- The Klein bottle is countable dense homogeneous. -/
theorem countableDenseHomogeneousSpace : CountableDenseHomogeneousSpace KleinBottle := by
  have := secondCountableTopology
  have : MetrizableSpace KleinBottle := metrizableSpace_of_t3_secondCountable _
  let _ := metrizableSpaceMetric KleinBottle
  have : IsCompletelyMetrizableSpace KleinBottle := inferInstance
  exact PolishSpaces.cdh_of_local_bump_homeomorphs exists_bump

end TopologyByExample.KleinBottleCDH
