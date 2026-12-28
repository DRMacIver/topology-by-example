/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Topology.Compactification.StoneCech
import Mathlib.Topology.UniformSpace.OfCompactT2

/-!
# Approachable set-valued maps with a composition that is not approachable

Let `G` be the disjoint sum of the intervals `{k} × [0, 1]`, and let `Y` be its Stone–Čech
compactification. The map `(k, u) ↦ exp (i k u)` extends to a continuous map `A` from `Y` to the
circle. For `x` in `(0, 1]` let `Φ x` be the fibre of `A` over `exp (i / x)`, and let `Φ 0` be all
of `Y`. For `z` in `[1, ∞)` let `Ψ z = {1 / z}`.

The map `Φ` is approachable: for large `k` a path that runs through `{k} × [0, 1]` follows the
angle `1 / x` for `x ≥ 1 / k`, and nothing is required near `0`. An approximation of the
composition is a map `s` from `[1, ∞)` to `Y` such that the angle of `s z` is close to `z` for all
`z`. If `s` meets one of the intervals, then it stays in it, and the angle has bounded lifts. If
`s` avoids `G`, then the extension of a function that oscillates more and more rapidly on the
successive intervals is not continuous along `s`.

Here the first and the second of the three spaces are both compact. This refutes the statements of
TBE-OP-4727 and TBE-OP-4728, two forms of a question of Ben-El-Mechaiekh and Saidi.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology Real

namespace TopologyByExample.OpenProblems.Resolved.CompositionApproachable

open TopologyByExample.OpenProblems.QagtPartQ2

/-- The disjoint sum of countably many intervals. -/
private abbrev G : Type := ℕ × unitInterval

/-- The compact target space. -/
private abbrev Y : Type := StoneCech G

private noncomputable instance : UniformSpace Y := uniformSpaceOfCompactR1

/-- The angle on the sum of intervals. -/
private noncomputable def ang (p : G) : Circle := Circle.exp ((p.1 : ℝ) * p.2)

private theorem continuous_ang : Continuous ang := by
  unfold ang
  fun_prop

/-- The angle on the compactification. -/
private noncomputable def A : Y → Circle := stoneCechExtend continuous_ang

private theorem continuous_A : Continuous A := continuous_stoneCechExtend _

private theorem A_unit (p : G) : A (stoneCechUnit p) = ang p := stoneCechExtend_stoneCechUnit _ p

/-- The first map. -/
private def Φ (x : unitInterval) : Set Y := {y | x.val = 0 ∨ A y = Circle.exp (x.val)⁻¹}

/-- The second map. -/
private noncomputable def ψ (z : Ici (1 : ℝ)) : unitInterval :=
  ⟨z.val⁻¹, inv_nonneg.mpr (zero_le_one.trans z.property), inv_le_one_of_one_le₀ z.property⟩

private theorem continuous_ψ : Continuous ψ := by
  refine Continuous.subtype_mk ?_ _
  exact continuous_subtypeVal.inv₀ fun z => (zero_lt_one.trans_le z.property).ne'

/-- The path through the interval of index `k`. -/
private noncomputable def path (k : ℕ) (hk : 0 < k) (x : unitInterval) : G :=
  (k, ⟨((k : ℝ) * max x.val (k : ℝ)⁻¹)⁻¹, by
    have hk' : (0 : ℝ) < k := by exact_mod_cast hk
    have h : 1 ≤ (k : ℝ) * max x.val (k : ℝ)⁻¹ := by
      calc (1 : ℝ) = k * (k : ℝ)⁻¹ := (mul_inv_cancel₀ hk'.ne').symm
        _ ≤ _ := by gcongr; exact le_max_right _ _
    exact ⟨inv_nonneg.mpr (zero_le_one.trans h), inv_le_one_of_one_le₀ h⟩⟩)

private theorem continuous_path (k : ℕ) (hk : 0 < k) : Continuous (path k hk) := by
  have hk' : (0 : ℝ) < k := by exact_mod_cast hk
  refine continuous_const.prodMk (Continuous.subtype_mk ?_ _)
  refine (continuous_const.mul (continuous_subtypeVal.max continuous_const)).inv₀ fun x => ?_
  exact (mul_pos hk' ((inv_pos.mpr hk').trans_le (le_max_right _ _))).ne'

private theorem path_mem (k : ℕ) (hk : 0 < k) (x : unitInterval) (hx : (k : ℝ)⁻¹ ≤ x.val) :
    stoneCechUnit (path k hk x) ∈ Φ x := by
  have hk' : (0 : ℝ) < k := by exact_mod_cast hk
  refine Or.inr ?_
  rw [A_unit]
  unfold ang path
  congr 1
  simp only [max_eq_left hx]
  rw [mul_inv, mul_inv_cancel_left₀ hk'.ne']

private theorem Φ_nonempty (x : unitInterval) : (Φ x).Nonempty := by
  rcases eq_or_ne x.val 0 with h | h
  · exact ⟨stoneCechUnit (0, 0), Or.inl h⟩
  · have hx : 0 < x.val := lt_of_le_of_ne x.property.1 (Ne.symm h)
    obtain ⟨k, hk⟩ := exists_nat_gt x.val⁻¹
    have hk0 : (0 : ℝ) < k := (inv_pos.mpr hx).trans hk
    refine ⟨_, path_mem k (by exact_mod_cast hk0) x ?_⟩
    exact inv_le_of_inv_le₀ hx hk.le

private theorem Φ_usc : IsUniformUsc Φ := by
  intro x V hV
  rcases eq_or_ne x.val 0 with h | h
  · refine ⟨univ, univ_mem, fun x' _ y _ => ⟨y, Or.inl h, refl_mem_uniformity hV⟩⟩
  · have hn : {y' : Y | ∃ y ∈ Φ x, (y, y') ∈ V} ∈ 𝓝ˢ (Φ x) := by
      refine mem_nhdsSet_iff_forall.mpr fun y hy => ?_
      exact mem_of_superset (mem_nhds_left y hV) fun y' hy' => ⟨y, hy, hy'⟩
    obtain ⟨O, hO, hxO, hOV⟩ := mem_nhdsSet_iff_exists.mp hn
    have hC : IsClosed (A '' Oᶜ) := (hO.isClosed_compl.isCompact.image continuous_A).isClosed
    have hx : Circle.exp (x.val)⁻¹ ∉ A '' Oᶜ := by
      rintro ⟨y, hy, hyx⟩
      exact hy (hxO (Or.inr hyx))
    have hc : ContinuousAt (fun x' : unitInterval => Circle.exp (x'.val)⁻¹) x :=
      Circle.exp.continuous.continuousAt.comp (continuous_subtypeVal.continuousAt.inv₀ h)
    have h1 := hc.eventually_mem (hC.isOpen_compl.mem_nhds hx)
    have h2 : ∀ᶠ x' : unitInterval in 𝓝 x, x'.val ≠ 0 :=
      continuous_subtypeVal.continuousAt.eventually_ne h
    refine ⟨_, mem_nhds_uniformity_iff_right.mp (h1.and h2), fun x' hx' y hy => hOV ?_⟩
    obtain ⟨h3, h4⟩ := hx' rfl
    by_contra hyO
    exact h3 ⟨y, hyO, hy.resolve_left h4⟩

private theorem Φ_approachable : IsApproachableMulti Φ := by
  intro U V hU hV
  obtain ⟨ε, hε, hεU⟩ := Metric.mem_uniformity_dist.mp hU
  obtain ⟨k, hk⟩ := exists_nat_gt ε⁻¹
  have hk0 : (0 : ℝ) < k := (inv_pos.mpr hε).trans hk
  have hk1 : 0 < k := by exact_mod_cast hk0
  refine ⟨fun x => stoneCechUnit (path k hk1 x),
    continuous_stoneCechUnit.comp (continuous_path k hk1), fun x => ?_⟩
  rcases le_total (k : ℝ)⁻¹ x.val with h | h
  · exact ⟨x, refl_mem_uniformity hU, _, path_mem k hk1 x h, refl_mem_uniformity hV⟩
  · refine ⟨0, hεU ?_, _, Or.inl rfl, refl_mem_uniformity hV⟩
    rw [Subtype.dist_eq, Real.dist_eq]
    have h0 : ((0 : unitInterval) : ℝ) = 0 := rfl
    rw [h0, sub_zero, abs_of_nonneg x.property.1]
    exact h.trans_lt (inv_lt_of_inv_lt₀ hε hk)

private theorem circle_dist (a b : Circle) : dist a b = ‖(a : ℂ) - b‖ := by
  rw [← dist_eq_norm]
  rfl

/-! ### Maps into the compactification that follow the angle -/

private theorem continuous_index (k : ℕ) : Continuous fun p : G => decide (p.1 = k) :=
  (continuous_of_discreteTopology (f := fun n : ℕ => decide (n = k))).comp continuous_fst

/-- The indicator of the interval of index `k`. -/
private noncomputable def ind (k : ℕ) : Y → Bool := stoneCechExtend (continuous_index k)

private theorem continuous_ind (k : ℕ) : Continuous (ind k) := continuous_stoneCechExtend _

private theorem ind_unit (k : ℕ) (p : G) : ind k (stoneCechUnit p) = decide (p.1 = k) :=
  stoneCechExtend_stoneCechUnit _ p

private theorem of_ind {k : ℕ} {y : Y} (h : ind k y = true) :
    ∃ u : unitInterval, y = stoneCechUnit (k, u) := by
  have ho : IsOpen {y | ind k y = true} := (isOpen_discrete {true}).preimage (continuous_ind k)
  have hc : IsClosed (range fun u : unitInterval => (stoneCechUnit (k, u) : Y)) :=
    (isCompact_range (continuous_stoneCechUnit.comp (by fun_prop))).isClosed
  have hy : y ∈ closure ({y | ind k y = true} ∩ range (stoneCechUnit : G → Y)) :=
    denseRange_stoneCechUnit.open_subset_closure_inter ho h
  obtain ⟨u, hu⟩ := closure_minimal (t := range fun u : unitInterval => (stoneCechUnit (k, u) : Y))
    (by
      rintro _ ⟨h1, ⟨j, u⟩, rfl⟩
      have h2 : j = k := by simpa [ind_unit] using h1
      exact ⟨u, by rw [h2]⟩) hc hy
  exact ⟨u, hu.symm⟩

private instance : PreconnectedSpace (Ici (1 : ℝ)) :=
  isPreconnected_iff_preconnectedSpace.mp isPreconnected_Ici

/-- The coordinate in the interval of index `k`. -/
private noncomputable def coord : Y → unitInterval :=
  stoneCechExtend (g := fun p : G => p.2) continuous_snd

private theorem continuous_coord : Continuous coord := continuous_stoneCechExtend _

private theorem coord_unit (p : G) : coord (stoneCechUnit p) = p.2 :=
  stoneCechExtend_stoneCechUnit _ p

private theorem no_follow_of_ind (s : Ici (1 : ℝ) → Y) (hs : Continuous s)
    (hd : ∀ z, dist (A (s z)) (Circle.exp z) < 1) (k : ℕ) (z : Ici (1 : ℝ))
    (hz : ind k (s z) = true) : False := by
  have hall : ∀ z, ind k (s z) = true := fun w => by
    rw [← hz]
    exact ((continuous_ind k).comp hs).isConst_of_preconnectedSpace w z
  have hA : ∀ z, A (s z) = Circle.exp (k * (coord (s z)).val) := fun w => by
    obtain ⟨u, hu⟩ := of_ind (hall w)
    rw [hu, A_unit, coord_unit]
    rfl
  let f : Ici (1 : ℝ) → ℝ := fun z => z.val - k * (coord (s z)).val
  have hf : Continuous f := by
    have := continuous_coord.comp hs
    fun_prop
  have hk : (0 : ℝ) ≤ k := Nat.cast_nonneg k
  have h1 : f ⟨1, le_rfl⟩ ≤ π := by
    have := mul_nonneg hk (coord (s ⟨1, le_rfl⟩)).property.1
    simp only [f]
    linarith [pi_gt_three]
  have hkπ : (k : ℝ) + π ∈ Ici (1 : ℝ) := by
    have := pi_gt_three
    simp only [mem_Ici]
    linarith
  have h2 : π ≤ f ⟨k + π, hkπ⟩ := by
    have := mul_le_of_le_one_right hk (coord (s ⟨k + π, hkπ⟩)).property.2
    simp only [f]
    linarith
  obtain ⟨w, hw⟩ := mem_range_of_exists_le_of_exists_ge hf ⟨_, h1⟩ ⟨_, h2⟩
  have h3 := hd w
  have h4 : (w : ℝ) = k * (coord (s w)).val + π := by simp only [f] at hw; linarith
  rw [hA, h4, Circle.exp_add, circle_dist] at h3
  simp only [Circle.coe_mul, Circle.coe_exp, Complex.exp_pi_mul_I] at h3
  rw [mul_neg_one, sub_neg_eq_add, ← two_mul, norm_mul,
    Complex.norm_exp_ofReal_mul_I] at h3
  norm_num at h3

/-- The cosine of the angle. -/
private noncomputable def re (y : Y) : ℝ := (A y : ℂ).re

private theorem continuous_re : Continuous re :=
  Complex.continuous_re.comp (continuous_subtypeVal.comp continuous_A)

private theorem inv_succ_pos (k : ℕ) : (0 : ℝ) < ((k : ℝ) + 1)⁻¹ := by positivity

/-- A function that oscillates rapidly on the intervals of large index. -/
private noncomputable def wave (p : G) : Icc (-1 : ℝ) 1 :=
  ⟨cos (max (ang p : ℂ).re ((p.1 : ℝ) + 1)⁻¹)⁻¹, neg_one_le_cos _, cos_le_one _⟩

private theorem continuous_wave : Continuous wave := by
  refine Continuous.subtype_mk (continuous_cos.comp ?_) _
  have h : Continuous fun p : G => (ang p : ℂ).re :=
    Complex.continuous_re.comp (continuous_subtypeVal.comp continuous_ang)
  have h' : Continuous fun p : G => ((p.1 : ℝ) + 1)⁻¹ :=
    (continuous_of_discreteTopology (f := fun n : ℕ => ((n : ℝ) + 1)⁻¹)).comp continuous_fst
  exact (h.max h').inv₀ fun p => ((inv_succ_pos p.1).trans_le (le_max_right _ _)).ne'

/-- The extension of the oscillating function. -/
private noncomputable def osc (y : Y) : ℝ := (stoneCechExtend continuous_wave y).val

private theorem continuous_osc : Continuous osc :=
  continuous_subtypeVal.comp (continuous_stoneCechExtend _)

private theorem osc_unit (p : G) :
    osc (stoneCechUnit p) = cos (max (ang p : ℂ).re ((p.1 : ℝ) + 1)⁻¹)⁻¹ := by
  unfold osc
  rw [stoneCechExtend_stoneCechUnit]
  rfl

private theorem osc_eq {y : Y} (hy : ∀ k, ind k y = false) (h : 0 < re y) :
    osc y = cos (re y)⁻¹ := by
  obtain ⟨K, hK⟩ := exists_nat_one_div_lt h
  rw [one_div] at hK
  let W : Set Y := {y | ((K : ℝ) + 1)⁻¹ < re y} ∩ ⋂ k ∈ Finset.range K, {y | ind k y = false}
  have hW : IsOpen W := (isOpen_lt continuous_const continuous_re).inter
    (isOpen_biInter_finset fun k _ => (isOpen_discrete {false}).preimage (continuous_ind k))
  have hyW : y ∈ closure (W ∩ range (stoneCechUnit : G → Y)) :=
    denseRange_stoneCechUnit.open_subset_closure_inter hW ⟨hK, by simpa using fun k _ => hy k⟩
  have hc : IsClosed {y : Y | osc y = cos (max (re y) ((K : ℝ) + 1)⁻¹)⁻¹} := by
    refine isClosed_eq continuous_osc (continuous_cos.comp ?_)
    exact (continuous_re.max continuous_const).inv₀ fun p =>
      ((inv_succ_pos K).trans_le (le_max_right _ _)).ne'
  have h1 : y ∈ {y : Y | osc y = cos (max (re y) ((K : ℝ) + 1)⁻¹)⁻¹} := by
    refine closure_minimal ?_ hc hyW
    rintro _ ⟨⟨h1, h2⟩, ⟨k, u⟩, rfl⟩
    have h3 : K ≤ k := by
      by_contra h4
      have h5 := mem_iInter₂.mp h2 k (Finset.mem_range.mpr (not_le.mp h4))
      simp [ind_unit] at h5
    have h4 : ((k : ℝ) + 1)⁻¹ ≤ ((K : ℝ) + 1)⁻¹ := by gcongr
    have h5 : ((K : ℝ) + 1)⁻¹ < (ang (k, u) : ℂ).re := by
      have h1' : ((K : ℝ) + 1)⁻¹ < re (stoneCechUnit (k, u)) := h1
      unfold re at h1'
      rwa [A_unit] at h1'
    simp only [mem_ofPred_eq, osc_unit, re, A_unit]
    rw [max_eq_left h5.le, max_eq_left (h4.trans h5.le)]
  rw [h1, max_eq_left hK.le]

private theorem no_follow_of_avoid (s : Ici (1 : ℝ) → Y) (hs : Continuous s)
    (hd : ∀ z, dist (A (s z)) (Circle.exp z) < 1) (hz : ∀ k z, ind k (s z) = false) : False := by
  have hπ := pi_gt_three
  let e : ℝ → Ici (1 : ℝ) := fun t => ⟨max t 1, le_max_right _ _⟩
  have he : Continuous e := Continuous.subtype_mk (by fun_prop) _
  let H : ℝ → ℝ := fun t => re (s (e t))
  have hH : Continuous H := continuous_re.comp (hs.comp he)
  have hdist : ∀ t, 1 ≤ t → |H t - cos t| < 1 := by
    intro t ht
    have h1 := hd (e t)
    have h2 : ((e t : Ici (1 : ℝ)) : ℝ) = t := max_eq_left ht
    rw [h2, circle_dist] at h1
    refine lt_of_le_of_lt ?_ h1
    have h3 := Complex.abs_re_le_norm ((A (s (e t)) : ℂ) - (Circle.exp t : ℂ))
    rwa [Complex.sub_re, Circle.coe_exp, Complex.exp_ofReal_mul_I_re] at h3
  have h1 : H π < 0 := by
    have := (abs_lt.mp (hdist π (by linarith))).2
    rw [cos_pi] at this
    linarith
  have h2 : 0 < H (2 * π) := by
    have := (abs_lt.mp (hdist (2 * π) (by linarith))).1
    rw [cos_two_pi] at this
    linarith
  obtain ⟨t, ⟨⟨ht1, ht2⟩, ht⟩, hmax⟩ := ((isCompact_Icc (a := π) (b := 2 * π)).inter_right
    (isClosed_le hH continuous_const : IsClosed {t | H t ≤ 0})).exists_isGreatest
      ⟨π, ⟨le_rfl, by linarith⟩, h1.le⟩
  have ht : H t ≤ 0 := ht
  have hlt : t < 2 * π := lt_of_le_of_ne ht2 fun h => by rw [h] at ht; linarith
  have hpos : ∀ r, t < r → r ≤ 2 * π → 0 < H r := fun r hr hr2 => by
    by_contra h
    exact (hmax ⟨⟨ht1.trans hr.le, hr2⟩, not_lt.mp h⟩).not_gt hr
  let O : ℝ → ℝ := fun t => osc (s (e t))
  have hO : Continuous O := continuous_osc.comp (hs.comp he)
  obtain ⟨δ, hδ, hOδ⟩ := Metric.continuousAt_iff.mp hO.continuousAt 1 one_pos
  let r := min (t + δ / 2) (2 * π)
  have hr : t < r := lt_min (by linarith) hlt
  have hr2 := hpos r hr (min_le_right _ _)
  have hval : ∀ v, 0 < v → v < H r → dist (cos v⁻¹) (O t) < 1 := by
    intro v hv hvr
    obtain ⟨q, ⟨hq1, hq2⟩, hq⟩ := intermediate_value_Icc hr.le hH.continuousOn
      ⟨ht.trans hv.le, hvr.le⟩
    have h3 : O q = cos v⁻¹ := by
      have := osc_eq (fun k => hz k (e q)) (by change 0 < H q; rw [hq]; exact hv)
      change O q = cos (H q)⁻¹ at this
      rwa [hq] at this
    rw [← h3]
    refine hOδ ?_
    rw [Real.dist_eq, abs_of_nonneg (by linarith)]
    have : r ≤ t + δ / 2 := min_le_left _ _
    linarith
  obtain ⟨n, hn⟩ := exists_nat_gt (H r)⁻¹
  have hn0 : (0 : ℝ) < n := (inv_pos.mpr hr2).trans hn
  have h2n : (n : ℝ) < n * (2 * π) := by nlinarith
  have h3 := hval (n * (2 * π))⁻¹ (by positivity)
    (inv_lt_of_inv_lt₀ hr2 (hn.trans h2n))
  have h4 := hval (n * (2 * π) + π)⁻¹ (by positivity)
    (inv_lt_of_inv_lt₀ hr2 (hn.trans (by linarith)))
  rw [inv_inv, cos_nat_mul_two_pi, Real.dist_eq] at h3
  rw [inv_inv, cos_add_pi, cos_nat_mul_two_pi, Real.dist_eq] at h4
  have h5 := (abs_lt.mp h3).2
  have h6 := (abs_lt.mp h4).1
  linarith

private theorem dist_exp_le (a b : ℝ) : dist (Circle.exp a) (Circle.exp b) ≤ |a - b| := by
  rw [circle_dist]
  have h : (Circle.exp a : ℂ) - Circle.exp b =
      Circle.exp b * (Complex.exp (Complex.I * ((a - b : ℝ) : ℂ)) - 1) := by
    rw [mul_sub, mul_one, Circle.coe_exp, Circle.coe_exp, ← Complex.exp_add]
    congr 2
    push_cast
    ring
  rw [h, norm_mul, Circle.norm_coe, one_mul]
  exact Real.norm_exp_I_mul_ofReal_sub_one_le

private theorem comp_not_approachable :
    ¬ IsApproachableMulti (fun z : Ici (1 : ℝ) => ⋃ x ∈ ({ψ z} : Set unitInterval), Φ x) := by
  intro h
  have hA := CompactSpace.uniformContinuous_of_continuous continuous_A
  obtain ⟨s, hs, hsd⟩ := h _ _ (Metric.dist_mem_uniformity (α := Ici (1 : ℝ)) one_half_pos)
    (hA (Metric.dist_mem_uniformity (α := Circle) one_half_pos))
  have hd : ∀ z, dist (A (s z)) (Circle.exp z) < 1 := by
    intro z
    obtain ⟨z', hz', y, hy, hyz⟩ := hsd z
    have h1 : dist (A y) (A (s z)) < 1 / 2 := hyz
    have h2 : A y = Circle.exp z' := by
      obtain ⟨x, hx, hyx⟩ := mem_iUnion₂.mp hy
      rw [mem_singleton_iff.mp hx] at hyx
      have h3 : (ψ z').val ≠ 0 := (inv_pos.mpr (zero_lt_one.trans_le z'.property)).ne'
      rw [hyx.resolve_left h3]
      unfold ψ
      rw [inv_inv]
    have h3 : dist z z' < 1 / 2 := hz'
    rw [Subtype.dist_eq, Real.dist_eq, abs_sub_comm] at h3
    have h4 := dist_exp_le z' z
    have h5 := dist_triangle (A (s z)) (A y) (Circle.exp z)
    rw [h2, dist_comm (A (s z)) (Circle.exp z')] at h5
    rw [h2] at h1
    linarith
  by_cases hz : ∃ k z, ind k (s z) = true
  · obtain ⟨k, z, hz⟩ := hz
    exact no_follow_of_ind s hs hd k z hz
  · refine no_follow_of_avoid s hs hd fun k z => ?_
    by_contra h1
    exact hz ⟨k, z, by simpa using h1⟩

private theorem counterexample :
    ∃ (Φ : unitInterval → Set Y) (Ψ : Ici (1 : ℝ) → Set unitInterval),
      IsUniformUsc Φ ∧ IsApproachableMulti Φ ∧ (∀ x, (Φ x).Nonempty) ∧
      IsUniformUsc Ψ ∧ IsApproachableMulti Ψ ∧ (∀ z, (Ψ z).Nonempty ∧ IsCompact (Ψ z)) ∧
      ¬ IsApproachableMulti (fun z => ⋃ x ∈ Ψ z, Φ x) := by
  refine ⟨Φ, fun z => {ψ z}, Φ_usc, Φ_approachable, Φ_nonempty, ?_, ?_,
    fun z => ⟨singleton_nonempty _, isCompact_singleton⟩, comp_not_approachable⟩
  · intro z V hV
    have := continuous_ψ.continuousAt.eventually_mem (mem_nhds_left (ψ z) hV)
    refine ⟨_, mem_nhds_uniformity_iff_right.mp this, fun x' hx' y hy => ?_⟩
    rw [mem_singleton_iff.mp hy]
    exact ⟨ψ z, rfl, hx' rfl⟩
  · intro U V hU hV
    exact ⟨ψ, continuous_ψ, fun z => ⟨z, refl_mem_uniformity hU, ψ z, rfl,
      refl_mem_uniformity hV⟩⟩

/-- A composition of approachable set-valued maps with compact intermediate space need not be
approachable. -/
theorem op4727 : ¬ BenElMechaiekhSaidiCompositionApproachableCompactMiddle := by
  intro h
  obtain ⟨Φ, Ψ, h1, h2, h3, h4, h5, h6, h7⟩ := counterexample
  exact h7 (h unitInterval Y (Ici (1 : ℝ)) inferInstance inferInstance inferInstance inferInstance
    Φ Ψ h1 h2 h3 h4 h5 h6)

/-- A composition of approachable set-valued maps with compact target space need not be
approachable. -/
theorem op4728 : ¬ BenElMechaiekhSaidiCompositionApproachableCompactTarget := by
  intro h
  obtain ⟨Φ, Ψ, h1, h2, h3, h4, h5, h6, h7⟩ := counterexample
  exact h7 (h unitInterval Y (Ici (1 : ℝ)) inferInstance inferInstance inferInstance inferInstance
    Φ Ψ h1 h2 h3 h4 h5 h6)

end TopologyByExample.OpenProblems.Resolved.CompositionApproachable
