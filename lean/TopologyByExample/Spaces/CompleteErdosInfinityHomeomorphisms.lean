/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TinyBundle014
public import TopologyByExample.Spaces.CompleteErdosSpaceSwaps

/-!
# Compact-open composition on the complete Erdős dispersion space

A norm-preserving homeomorphism of complete dyadic Erdős space extends to the space obtained by
adjoining the point at infinity, fixing that point. Applying this to conditional coordinate
swaps shows that composition in `Homeo(X)` is not continuous for the compact-open topology.

Let `x` have coordinates `(1 / 2) ^ n`. A first swap exchanges two far coordinates `i < j` of
`x`; it moves every point by at most `2 (1 / 2) ^ i`. A second swap exchanges the coordinates
`0` and `j` exactly on the points whose values there are `1` and `(1 / 2) ^ i`. Far out, the
points of a compact set that are not close to infinity have small `j`-th coordinates, so the
second swap fixes them, and it moves points close to infinity only a little. But the composite
replaces the first coordinate `1` of `x` by `(1 / 2) ^ i`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric
open scoped lp ENNReal

namespace TopologyByExample.CompleteErdosInfinity

open CompleteErdosSpace

/-- Recovery from an included point gives back the original point. -/
theorem punctureRecover_ofErdos (x : CompleteErdosSpace) :
    punctureRecover ⟨ofErdos x, ofErdos_ne_point x⟩ = x :=
  ofErdos_injective (ofErdos_punctureRecover _)

/-- The distance between two included points of equal norm. -/
theorem dist_ofErdos_of_norm_eq {x y : CompleteErdosSpace} (h : ‖x.val‖ = ‖y.val‖) :
    dist (ofErdos x) (ofErdos y) = NormInfinity.height x.val ^ 2 * dist x y := by
  change dist (NormInfinity.embed x.val) (NormInfinity.embed y.val) = _
  have hh : NormInfinity.height x.val = NormInfinity.height y.val := by
    simp only [NormInfinity.height, h]
  rw [Prod.dist_eq]
  change max (dist (NormInfinity.height x.val ^ 2 • x.val)
    (NormInfinity.height y.val ^ 2 • y.val)) (dist (NormInfinity.height x.val)
      (NormInfinity.height y.val)) = _
  rw [← hh, dist_self, dist_smul₀, Real.norm_of_nonneg (sq_nonneg _)]
  exact max_eq_left (by positivity)

open Classical in
/-- The extension of a self-map of complete dyadic Erdős space fixing infinity. -/
def extendFun (T : CompleteErdosSpace → CompleteErdosSpace) (z : CompleteErdosInfinity) :
    CompleteErdosInfinity :=
  if h : z = point then point else ofErdos (T (punctureRecover ⟨z, h⟩))

/-- The extended map fixes the point at infinity. -/
@[simp] theorem extendFun_point (T : CompleteErdosSpace → CompleteErdosSpace) :
    extendFun T point = point := by
  simp only [extendFun, ↓reduceDIte]

/-- The extended map acts as the given map on original points. -/
@[simp] theorem extendFun_ofErdos (T : CompleteErdosSpace → CompleteErdosSpace)
    (x : CompleteErdosSpace) : extendFun T (ofErdos x) = ofErdos (T x) := by
  simp only [extendFun, ofErdos_ne_point, ↓reduceDIte, ne_eq, punctureRecover_ofErdos]

/-- The extension of a continuous norm-preserving map is continuous. -/
theorem continuous_extendFun {T : CompleteErdosSpace → CompleteErdosSpace} (hT : Continuous T)
    (hn : ∀ x, ‖(T x).val‖ = ‖x.val‖) : Continuous (extendFun T) := by
  apply continuous_iff_continuousAt.mpr
  intro z
  by_cases hz : z = point
  · subst hz
    rw [ContinuousAt, extendFun_point, Metric.tendsto_nhds]
    intro ε hε
    filter_upwards [ball_mem_nhds point hε] with w hw
    obtain rfl | ⟨x, rfl⟩ := eq_point_or_mem_range w
    · simpa only [extendFun_point, dist_self, gt_iff_lt] using hε
    · rw [extendFun_ofErdos, dist_ofErdos_point, hn, ← dist_ofErdos_point]
      exact hw
  · have ho : IsOpen {w : CompleteErdosInfinity | w ≠ point} := isOpen_ne
    have hc : ContinuousOn (extendFun T) {w | w ≠ point} := by
      rw [continuousOn_iff_continuous_domRestrict]
      have he : domRestrict {w | w ≠ point} (extendFun T) =
          fun w : {w : CompleteErdosInfinity // w ≠ point} ↦ ofErdos (T (punctureRecover w)) := by
        funext w
        have hw : w.val ≠ point := w.property
        simp only [domRestrict, extendFun, ne_eq, mem_ofPred_eq, hw, ↓reduceDIte, Subtype.coe_eta]
      rw [he]
      exact continuous_ofErdos.comp (hT.comp continuous_punctureRecover)
    exact hc.continuousAt (ho.mem_nhds hz)

/-- A norm-preserving homeomorphism of complete dyadic Erdős space extends to a homeomorphism
of the complete Erdős dispersion space fixing the point at infinity. -/
def extend (T : CompleteErdosSpace ≃ₜ CompleteErdosSpace) (hn : ∀ x, ‖(T x).val‖ = ‖x.val‖) :
    CompleteErdosInfinity ≃ₜ CompleteErdosInfinity where
  toFun := extendFun T
  invFun := extendFun T.symm
  left_inv z := by
    obtain rfl | ⟨x, rfl⟩ := eq_point_or_mem_range z
    · simp only [extendFun_point]
    · simp only [extendFun_ofErdos, Homeomorph.symm_apply_apply]
  right_inv z := by
    obtain rfl | ⟨x, rfl⟩ := eq_point_or_mem_range z
    · simp only [extendFun_point]
    · simp only [extendFun_ofErdos, Homeomorph.apply_symm_apply]
  continuous_toFun := continuous_extendFun T.continuous hn
  continuous_invFun := continuous_extendFun T.symm.continuous fun x ↦ by
    rw [← hn (T.symm x), Homeomorph.apply_symm_apply]

/-- The extended homeomorphism fixes the point at infinity. -/
@[simp] theorem extend_point (T : CompleteErdosSpace ≃ₜ CompleteErdosSpace)
    (hn : ∀ x, ‖(T x).val‖ = ‖x.val‖) : extend T hn point = point :=
  extendFun_point T

/-- The extended homeomorphism acts as the given one on original points. -/
@[simp] theorem extend_ofErdos (T : CompleteErdosSpace ≃ₜ CompleteErdosSpace)
    (hn : ∀ x, ‖(T x).val‖ = ‖x.val‖) (x : CompleteErdosSpace) :
    extend T hn (ofErdos x) = ofErdos (T x) :=
  extendFun_ofErdos T x

/-- An extended homeomorphism moves an included point by at most the height squared times the
original displacement. -/
theorem dist_extend_ofErdos (T : CompleteErdosSpace ≃ₜ CompleteErdosSpace)
    (hn : ∀ x, ‖(T x).val‖ = ‖x.val‖) (x : CompleteErdosSpace) :
    dist (extend T hn (ofErdos x)) (ofErdos x) =
      dist (ofErdos x) point ^ 2 * dist (T x) x := by
  rw [extend_ofErdos, dist_ofErdos_of_norm_eq (hn x), dist_ofErdos_point]
  simp only [NormInfinity.height, hn, inv_pow]

/-- An extended homeomorphism preserves the distance to infinity. -/
theorem dist_extend_point (T : CompleteErdosSpace ≃ₜ CompleteErdosSpace)
    (hn : ∀ x, ‖(T x).val‖ = ‖x.val‖) (z : CompleteErdosInfinity) :
    dist (extend T hn z) point = dist z point := by
  obtain rfl | ⟨x, rfl⟩ := eq_point_or_mem_range z
  · simp only [extend_point, dist_self]
  · rw [extend_ofErdos, dist_ofErdos_point, dist_ofErdos_point, hn]

/-- The original points fill the complement of infinity. -/
def puncture : CompleteErdosSpace ≃ₜ {z : CompleteErdosInfinity // z ≠ point} where
  toFun x := ⟨ofErdos x, ofErdos_ne_point x⟩
  invFun := punctureRecover
  left_inv := punctureRecover_ofErdos
  right_inv z := Subtype.ext (ofErdos_punctureRecover z)
  continuous_toFun := continuous_ofErdos.subtype_mk _
  continuous_invFun := continuous_punctureRecover

/-- The inclusion of the original points is an open embedding. -/
theorem isOpenEmbedding_ofErdos : IsOpenEmbedding ofErdos :=
  (isOpen_ne (x := point)).isOpenEmbedding_subtypeVal.comp puncture.isOpenEmbedding

/-- The distance of a point to infinity is at most one. -/
theorem dist_point_le_one (z : CompleteErdosInfinity) : dist z point ≤ 1 := by
  obtain rfl | ⟨x, rfl⟩ := eq_point_or_mem_range z
  · simp only [dist_self, zero_le_one]
  · rw [dist_ofErdos_point]
    exact inv_le_one_of_one_le₀ (by linarith [norm_nonneg x.val])

/-- Two norm-preserving conditional swaps, each moving the points of a given compact set by less
than `ε`, whose composite moves the point with coordinates `(1 / 2) ^ n` a definite distance. -/
theorem exists_swaps (K : Set CompleteErdosInfinity) (hK : IsCompact K) {ε : ℝ} (hε : 0 < ε) :
    ∃ (T S : CompleteErdosSpace ≃ₜ CompleteErdosSpace) (hT : ∀ x, ‖(T x).val‖ = ‖x.val‖)
      (hS : ∀ x, ‖(S x).val‖ = ‖x.val‖),
      (∀ k ∈ K, dist (extend T hT k) k < ε) ∧ (∀ k ∈ K, dist (extend S hS k) k < ε) ∧
      dist (ofErdos geometricPoint) point ^ 2 / 2 ≤
        dist (extend S hS (extend T hT (ofErdos geometricPoint))) (ofErdos geometricPoint) := by
  let x₀ := geometricPoint
  set h₀ := dist (ofErdos x₀) point with hh₀
  obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one (show 0 < ε / 2 by positivity)
    (show (1 / 2 : ℝ) < 1 by norm_num)
  set i := n + 1 with hi
  set a : ℝ := (1 / 2) ^ i with ha
  have ha_pos : 0 < a := by positivity
  have ha_lt : a < ε / 2 := by
    calc a = (1 / 2) ^ n * (1 / 2) := by rw [ha, hi, pow_succ]
      _ ≤ (1 / 2) ^ n := by
        have : (0 : ℝ) ≤ (1 / 2) ^ n := by positivity
        linarith
      _ < ε / 2 := hn
  have ha_half : a ≤ 1 / 2 := by
    calc a = (1 / 2) ^ n * (1 / 2) := by rw [ha, hi, pow_succ]
      _ ≤ 1 * (1 / 2) := by
        gcongr
        exact pow_le_one₀ (by norm_num) (by norm_num)
      _ = 1 / 2 := one_mul _
  -- The points of `K` not close to infinity form a compact family.
  let K' : Set CompleteErdosInfinity := K ∩ {z | ε / 2 ≤ dist z point}
  have hK' : IsCompact K' :=
    hK.inter_right (isClosed_le continuous_const (continuous_id.dist continuous_const))
  let S : Set {z : CompleteErdosInfinity // z ≠ point} := Subtype.val ⁻¹' K'
  have hS : IsCompact S := by
    apply Subtype.isCompact_iff.mpr
    change IsCompact (Subtype.val '' (Subtype.val ⁻¹' K'))
    rwa [image_preimage_eq_inter_range, Subtype.range_coe_subtype, inter_eq_left.mpr]
    intro z hz hzp
    have := hz.2
    change ε / 2 ≤ dist z point at this
    rw [hzp, dist_self] at this
    linarith
  have hC : IsCompact (punctureRecover '' S) := hS.image continuous_punctureRecover
  obtain ⟨N, hN⟩ := exists_coordinate_lt_of_isCompact hC (show 0 < a / 2 by positivity)
  set j := max N (i + 1) with hj
  have hij : i < j := by omega
  have hj0 : j ≠ 0 := by omega
  have hi0 : i ≠ 0 := by omega
  -- Points of `K` that are not close to infinity have a small `j`-th coordinate.
  have hsmall (c : CompleteErdosSpace) (hc : ofErdos c ∈ K)
      (hd : ε / 2 ≤ dist (ofErdos c) point) : |c.val j| < a / 2 := by
    apply hN c ⟨⟨ofErdos c, ofErdos_ne_point c⟩, ⟨hc, hd⟩, punctureRecover_ofErdos c⟩
    omega
  let g := extend (condSwap i j i j) (norm_condSwap i j i j)
  let f := extend (condSwap 0 j 0 i) (norm_condSwap 0 j 0 i)
  refine ⟨condSwap i j i j, condSwap 0 j 0 i, norm_condSwap i j i j, norm_condSwap 0 j 0 i,
    ?_, ?_, ?_⟩
  · intro k _
    obtain rfl | ⟨c, rfl⟩ := eq_point_or_mem_range k
    · simpa only [extend_point, dist_self] using hε
    · change dist (g (ofErdos c)) (ofErdos c) < ε
      rw [dist_extend_ofErdos]
      have h1 := dist_condSwap_le i j i j c
      have h2 : |(1 / 2 : ℝ) ^ i - (1 / 2) ^ j| ≤ a := by
        rw [abs_of_nonneg (sub_nonneg.mpr (pow_le_pow_of_le_one (by norm_num) (by norm_num)
          hij.le))]
        have : (0 : ℝ) ≤ (1 / 2) ^ j := by positivity
        linarith
      have h3 := dist_point_le_one (ofErdos c)
      have h4 : dist (ofErdos c) point ^ 2 ≤ 1 := by
        have := dist_nonneg (x := ofErdos c) (y := point); nlinarith
      have h5 := dist_nonneg (x := condSwap i j i j c) (y := c)
      nlinarith
  · intro k hk
    obtain rfl | ⟨c, rfl⟩ := eq_point_or_mem_range k
    · simpa only [extend_point, dist_self] using hε
    · change dist (f (ofErdos c)) (ofErdos c) < ε
      by_cases hd : ε / 2 ≤ dist (ofErdos c) point
      · have hc := hsmall c hk hd
        have hng : c ∉ swapGuard 0 j ((1 / 2 : ℝ) ^ 0) ((1 / 2 : ℝ) ^ i) := by
          rintro (⟨_, h2⟩ | ⟨_, h2⟩)
          · rw [h2, ← ha, abs_of_pos ha_pos] at hc
            linarith
          · rw [h2, pow_zero, abs_one] at hc
            linarith
        change dist (extend _ _ (ofErdos c)) (ofErdos c) < ε
        rw [extend_ofErdos, condSwap_of_notMem hng, dist_self]
        exact hε
      · push Not at hd
        rw [dist_extend_ofErdos]
        have h1 := dist_condSwap_le 0 j 0 i c
        have h2 : |(1 / 2 : ℝ) ^ 0 - (1 / 2) ^ i| ≤ 1 := by
          rw [pow_zero, ← ha, abs_of_nonneg (by linarith)]
          linarith
        have h3 := dist_point_le_one (ofErdos c)
        have h0 := dist_nonneg (x := ofErdos c) (y := point)
        have h5 := dist_nonneg (x := condSwap 0 j 0 i c) (y := c)
        have h6 : dist (condSwap 0 j 0 i c) c ≤ 2 := by nlinarith
        have h7 : dist (ofErdos c) point ^ 2 ≤ dist (ofErdos c) point := by nlinarith
        nlinarith
  · -- The composite replaces the first coordinate of `x₀` by `a`.
    have hgx : x₀ ∈ swapGuard i j ((1 / 2 : ℝ) ^ i) ((1 / 2 : ℝ) ^ j) :=
      Or.inl ⟨geometricPoint_apply i, geometricPoint_apply j⟩
    set y := condSwap i j i j x₀ with hy
    have hy0 : y.val 0 = 1 := by
      rw [hy, condSwap_apply_of_mem hgx, Equiv.swap_apply_of_ne_of_ne (Ne.symm hi0)
        (Ne.symm hj0)]
      simp only [geometricPoint_apply, one_div, pow_zero, x₀]
    have hyj : y.val j = a := by
      rw [hy, condSwap_apply_of_mem hgx, Equiv.swap_apply_right]
      simp only [geometricPoint_apply, one_div, inv_pow, ha, x₀]
    have hfy : y ∈ swapGuard 0 j ((1 / 2 : ℝ) ^ 0) ((1 / 2 : ℝ) ^ i) :=
      Or.inl ⟨by rw [hy0, pow_zero], by rw [hyj]⟩
    set w := condSwap 0 j 0 i y with hw
    have hw0 : w.val 0 = a := by
      rw [hw, condSwap_apply_of_mem hfy, Equiv.swap_apply_left, hyj]
    have hfg : f (g (ofErdos x₀)) = ofErdos w := by
      simp only [extend_ofErdos, hw, hy, f, g]
    change h₀ ^ 2 / 2 ≤ dist (f (g (ofErdos x₀))) (ofErdos x₀)
    rw [hfg]
    have hnorm : ‖w.val‖ = ‖x₀.val‖ := by
      rw [hw, norm_condSwap, hy, norm_condSwap]
    rw [dist_ofErdos_of_norm_eq hnorm]
    have hh : NormInfinity.height w.val = h₀ := by
      rw [hh₀, dist_ofErdos_point, NormInfinity.height, hnorm]
    rw [hh]
    have hcoord : 1 - a ≤ dist w x₀ := by
      have h := lp.norm_apply_le_norm (by norm_num : (2 : ℝ≥0∞) ≠ 0) (w.val - x₀.val) 0
      have hx0 : x₀.val 0 = 1 := by simp only [geometricPoint_apply, one_div, pow_zero, x₀]
      simp only [lp.coeFn_sub, Pi.sub_apply, hw0, hx0, Real.norm_eq_abs] at h
      rw [abs_sub_comm, abs_of_nonneg (by linarith)] at h
      have hd : dist w x₀ = ‖w.val - x₀.val‖ := dist_eq_norm (w.val) (x₀.val)
      rw [hd]
      exact h
    have : 0 ≤ h₀ ^ 2 := sq_nonneg _
    nlinarith

/-- The complete Erdős dispersion space does not have a compact-open topological
homeomorphism group: composition is discontinuous. -/
theorem not_compactOpenHomeoGroup : ¬ CompactOpenHomeoGroup CompleteErdosInfinity := by
  have hh₀pos : 0 < dist (ofErdos geometricPoint) point :=
    dist_pos.mpr (ofErdos_ne_point geometricPoint)
  refine HomeoGroups.not_compactOpenHomeoGroup_of_uniform_composition Topology.IsInducing.id
    (ofErdos geometricPoint) (W := ball (ofErdos geometricPoint)
      (dist (ofErdos geometricPoint) point ^ 2 / 2)) isOpen_ball
    (mem_ball_self (by positivity)) ?_
  intro K hK V hV
  obtain ⟨ε, hε, hεV⟩ := mem_uniformity_dist.mp hV
  obtain ⟨T, S, hT, hS, h₁, h₂, h₃⟩ := exists_swaps K hK hε
  exact ⟨extend T hT, extend S hS, fun k hk ↦ hεV (h₁ k hk), fun k hk ↦ hεV (h₂ k hk),
    fun h ↦ (not_lt.mpr h₃) (mem_ball.mp h)⟩

end TopologyByExample.CompleteErdosInfinity
