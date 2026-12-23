/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TwistedLongRay
public import Mathlib.Analysis.Real.Cardinality
import TopologyByExample.Spaces.LongSpaceCardinalities

/-!
# Long line bundles with points at infinity

Three spaces given by twisted products with the long ray. The fibre is the real line with the
scaling action, or the half-line `[-1, ∞)` with the action that scales the positive numbers and
fixes the others.

* `LongLineBundleEnd`: the fibre is the line, and one point at infinity sees all nonzero numbers.
* `LongLineBundleTwoEnds`: the fibre is the line, and there is one point at infinity for the
  positive and one for the negative numbers.
* `LongLineBundleOneSidedEnd`: the fibre is `[-1, ∞)`, and one point at infinity sees the positive
  numbers.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology Cardinal

namespace TopologyByExample

noncomputable instance : ScaledSpace ℝ where
  act a r := a * r
  size r := |r|
  act_one := one_mul
  act_mul a b r _ _ := (mul_assoc a b r).symm
  continuousOn_act := (by fun_prop : Continuous fun q : ℝ × ℝ ↦ q.1 * q.2).continuousOn
  continuous_size := continuous_abs
  size_nonneg := abs_nonneg
  size_act a r ha := by rw [abs_mul, abs_of_pos ha]
  isCompact_size_le n := by
    convert isCompact_Icc (a := -n) (b := n) using 1
    ext r
    exact abs_le (a := r) (b := n)

/-- The half-line `[-1, ∞)`. -/
abbrev HalfLine : Type := Ici (-1 : ℝ)

theorem act_half_mem {a r : ℝ} (hr : -1 ≤ r) : -1 ≤ max a 0 * max r 0 + min r 0 := by
  have h1 : 0 ≤ max a 0 * max r 0 := mul_nonneg (le_max_right _ _) (le_max_right _ _)
  have h2 : -1 ≤ min r 0 := le_min hr (by norm_num)
  linarith

theorem max_act {a r : ℝ} (ha : 0 < a) : max (max a 0 * max r 0 + min r 0) 0 = a * max r 0 := by
  rw [max_eq_left ha.le]
  rcases le_total r 0 with h | h
  · simp [h]
  · simp [max_eq_left h, min_eq_right h, mul_nonneg ha.le h]

theorem min_act {a r : ℝ} (ha : 0 < a) : min (max a 0 * max r 0 + min r 0) 0 = min r 0 := by
  rw [max_eq_left ha.le]
  rcases le_total r 0 with h | h
  · simp [h]
  · simp [max_eq_left h, min_eq_right h, mul_nonneg ha.le h]

noncomputable instance : ScaledSpace HalfLine where
  act a r := ⟨max a 0 * max r.val 0 + min r.val 0, act_half_mem r.property⟩
  size r := max r.val 0
  act_one r := Subtype.ext (by simp [max_add_min])
  act_mul a b r ha hb := Subtype.ext (by
    simp only [max_act hb, min_act hb, max_eq_left ha.le, max_eq_left (mul_pos ha hb).le]
    ring)
  continuousOn_act := (Continuous.subtype_mk (by fun_prop) _).continuousOn
  continuous_size := by fun_prop
  size_nonneg r := le_max_right _ _
  size_act a r ha := max_act ha
  isCompact_size_le n := by
    rw [Subtype.isCompact_iff]
    by_cases hn : 0 ≤ n
    · convert isCompact_Icc (a := (-1 : ℝ)) (b := n) using 1
      ext r
      constructor
      · rintro ⟨s, hs, rfl⟩
        exact ⟨s.property, (le_max_left _ _).trans hs⟩
      · exact fun h ↦ ⟨⟨r, h.1⟩, max_le h.2 hn, rfl⟩
    · convert isCompact_empty (X := ℝ) using 1
      refine image_eq_empty.2 (eq_empty_of_forall_notMem fun r hr ↦ hn ?_)
      exact (le_max_right _ _).trans hr

instance : PathConnectedSpace HalfLine :=
  isPathConnected_iff_pathConnectedSpace.1 ((convex_Ici (-1 : ℝ)).isPathConnected ⟨0, by simp⟩)

theorem halfLine_nhds (x : HalfLine) (U : Set HalfLine) (hU : U ∈ 𝓝 x) :
    ∃ V, (V ∈ 𝓝 x ∧ IsPathConnected V) ∧ V ⊆ U := by
  obtain ⟨W, hW, hWU⟩ := mem_nhds_subtype _ _ _ |>.1 hU
  obtain ⟨ε, hε, hb⟩ := Metric.mem_nhds_iff.1 hW
  refine ⟨Subtype.val ⁻¹' Metric.ball x.val ε, ⟨continuous_subtypeVal.continuousAt
    (Metric.ball_mem_nhds _ hε), ?_⟩, (preimage_mono hb).trans hWU⟩
  rw [IsEmbedding.subtypeVal.isInducing.isPathConnected_iff, Subtype.image_preimage_coe]
  exact ((convex_Ici _).inter (convex_ball _ _)).isPathConnected
    ⟨x, x.property, Metric.mem_ball_self hε⟩

instance : LocallyPathConnectedSpace HalfLine :=
  ⟨fun x ↦ hasBasis_self.2 fun U hU ↦ by
    obtain ⟨V, ⟨hV, hVp⟩, hVU⟩ := halfLine_nhds x U hU
    exact ⟨V, hV, hVp, hVU⟩⟩

/-- The nonzero numbers as the only side. -/
noncomputable def lineSides : Sides ℝ Unit where
  side _ := {r | r ≠ 0}
  isOpen_side _ := isOpen_ne
  disjoint _ _ h := (h rfl).elim
  act_mem _ a r ha := by simp [ScaledSpace.act, ha.ne']
  size_pos r := by simp [ScaledSpace.size]
  zero := 0
  size_zero := abs_zero
  zero_mem_closure _ := dense_compl_singleton (0 : ℝ) 0

/-- The positive and the negative numbers as two sides. -/
noncomputable def lineTwoSides : Sides ℝ Bool where
  side i := if i then Ioi 0 else Iio 0
  isOpen_side i := by cases i <;> simp [isOpen_Iio, isOpen_Ioi]
  disjoint i j h := by
    have h1 : Disjoint (Iio (0 : ℝ)) (Ioi 0) :=
      Set.disjoint_left.2 fun r hr hr' ↦ lt_asymm hr hr'
    cases i <;> cases j <;> simp_all [Function.onFun, h1.symm]
  act_mem i a r ha := by
    have hn : a * r < 0 ↔ r < 0 := by simpa using mul_pos_iff_of_pos_left (b := -r) ha
    cases i <;> simp [ScaledSpace.act, mul_pos_iff_of_pos_left ha, hn]
  size_pos r := by simp [ScaledSpace.size, abs_pos, lt_or_lt_iff_ne]
  zero := 0
  size_zero := abs_zero
  zero_mem_closure i := by cases i <;> simp

/-- The positive numbers as the only side of the half-line. -/
noncomputable def halfSides : Sides HalfLine Unit where
  side _ := {r | 0 < r.val}
  isOpen_side _ := isOpen_lt continuous_const continuous_subtypeVal
  disjoint _ _ h := (h rfl).elim
  act_mem _ a r ha := by
    have h : 0 < a * max r.val 0 ↔ 0 < r.val := by simp [ha]
    have h' (x : ℝ) : 0 < x ↔ 0 < max x 0 := by simp
    exact (h' _).trans ((max_act (r := r.val) ha).symm ▸ h)
  size_pos r := by simp [ScaledSpace.size]
  zero := ⟨0, by simp⟩
  size_zero := max_self 0
  zero_mem_closure _ := by
    refine mem_closure_iff_seq_limit.2 ⟨fun n ↦ ⟨1 / ((n : ℝ) + 1), ?_⟩, fun n ↦ ?_, ?_⟩
    · exact (by norm_num : (-1 : ℝ) ≤ 0).trans (by positivity)
    · change (0 : ℝ) < 1 / ((n : ℝ) + 1)
      positivity
    · exact tendsto_subtype_rng.2 tendsto_one_div_add_atTop_nhds_zero_nat

/-- The long line bundle with one point at infinity. -/
abbrev LongLineBundleEnd : Type := lineSides.Space

/-- The long line bundle with two points at infinity. -/
abbrev LongLineBundleTwoEnds : Type := lineTwoSides.Space

/-- The bundle of half-lines with one point at infinity. -/
abbrev LongLineBundleOneSidedEnd : Type := halfSides.Space

theorem mk_space {Φ I : Type} [TopologicalSpace Φ] [ScaledSpace Φ] (s : Sides Φ I)
    (hΦ : #Φ = 𝔠) (hI : #I ≤ 𝔠) : #s.Space = 𝔠 := by
  have h : #s.Space = #LongRay * #Φ + #I := by
    change #((LongRay × Φ) ⊕ I) = _
    simp
  rw [h, show #LongRay = 𝔠 from LongSpaceCardinalities.longRay, hΦ, continuum_mul_self]
  exact add_eq_left aleph0_le_continuum hI

namespace LongLineBundleEnd

theorem not_semiregularSpace : ¬SemiregularSpace LongLineBundleEnd :=
  lineSides.not_semiregularSpace fun _ ↦ dense_compl_singleton (0 : ℝ)

theorem mk_eq_continuum : #LongLineBundleEnd = 𝔠 :=
  mk_space _ mk_real ((mk_le_aleph0 (α := Unit)).trans aleph0_le_continuum)

end LongLineBundleEnd

namespace LongLineBundleTwoEnds

theorem semiregularSpace : SemiregularSpace LongLineBundleTwoEnds :=
  lineTwoSides.semiregularSpace fun i ↦ by cases i <;> simp [lineTwoSides]

theorem mk_eq_continuum : #LongLineBundleTwoEnds = 𝔠 :=
  mk_space _ mk_real ((mk_le_aleph0 (α := Bool)).trans aleph0_le_continuum)

end LongLineBundleTwoEnds

namespace LongLineBundleOneSidedEnd

theorem semiregularSpace : SemiregularSpace LongLineBundleOneSidedEnd := by
  refine halfSides.semiregularSpace fun _ ↦ Subset.antisymm (fun r hr ↦ ?_)
    (interior_maximal subset_closure (halfSides.isOpen_side ()))
  have h1 : closure (halfSides.side ()) ⊆ {r : HalfLine | 0 ≤ r.val} :=
    closure_minimal (fun r hr ↦ (show 0 < r.val from hr).le)
      (isClosed_le continuous_const continuous_subtypeVal)
  have h3 : 0 ≤ r.val := h1 (interior_subset hr)
  refine lt_of_le_of_ne h3 fun h0 ↦ ?_
  obtain ⟨ε, hε, hb⟩ := Metric.mem_nhds_iff.1 (mem_interior_iff_mem_nhds.1 hr)
  let δ := min (ε / 2) 1
  have hδ : 0 < δ := lt_min (half_pos hε) one_pos
  have hδ1 : -1 ≤ -δ := neg_le_neg (min_le_right _ _)
  have h2 : (⟨-δ, hδ1⟩ : HalfLine) ∈ Metric.ball r ε := by
    rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, ← h0, sub_zero, abs_neg, abs_of_pos hδ]
    exact (min_le_left _ _).trans_lt (half_lt_self hε)
  exact not_lt.2 (h1 (hb h2)) (neg_lt_zero.2 hδ)

theorem mk_eq_continuum : #LongLineBundleOneSidedEnd = 𝔠 :=
  mk_space _ (mk_Ici_real _) ((mk_le_aleph0 (α := Unit)).trans aleph0_le_continuum)

end LongLineBundleOneSidedEnd

end TopologyByExample
