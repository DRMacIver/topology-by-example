/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
public import TopologyByExample.OpenProblems.Resolved.LineEnds
public import TopologyByExample.OpenProblems.Resolved.Rays

/-!
# Two real curves which are not images of one real curve

A real curve is a compact one-to-one continuous image of the line. The ray used here begins with an
arc and later oscillates towards a part of this arc. In the first curve both ends of the line do
this, towards two disjoint arcs. In the second curve one end oscillates towards an arc, and the
other end approaches the whole of the first one. The ends of a real curve are bounded or nested. A
real curve with bounded ends does not map onto the second curve, since a path on a compact interval
does not run arbitrarily far along an oscillating ray. If the ends are nested, then a map onto the
first curve sends the smaller end into both arcs, which is impossible.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology Metric
open TopologyByExample.LineCurve TopologyByExample.LineEnds

namespace TopologyByExample.RealCurves

/-- A wave which starts at `1`, with zeros at the positive integers. -/
@[expose] noncomputable def wave (t : ℝ) : ℝ := Real.sin (Real.pi * max t 1) ^ 2

/-- A wave with growing height. -/
@[expose] noncomputable def swing (t : ℝ) : ℝ := max t 1 * wave t

/-- The first coordinate of the ray. -/
@[expose] noncomputable def rayBase (t : ℝ) : ℝ := max (min t 0 - wave t) (-2)

/-- A ray which begins at `-2` with an arc and oscillates towards a part of this arc. -/
@[expose] noncomputable def ray : ℝ → ℝ × ℝ × ℝ := curve rayBase

/-- The first coordinate of the second curve, which runs back and forth on the ray. -/
@[expose] noncomputable def chaseBase (t : ℝ) : ℝ × ℝ × ℝ := ray (-2 - min t 0 + swing t)

/-- A line whose negative part is the ray and whose positive end approaches the whole ray. -/
@[expose] noncomputable def chase : ℝ → (ℝ × ℝ × ℝ) × ℝ × ℝ := curve chaseBase

/-- Two copies of the ray joined at their first points. -/
@[expose] noncomputable def double (t : ℝ) : (ℝ × ℝ × ℝ) × ℝ × ℝ × ℝ :=
  (ray (t - 2), ray (-t - 2))

@[fun_prop]
theorem continuous_wave : Continuous wave := by unfold wave; fun_prop

@[fun_prop]
theorem continuous_swing : Continuous swing := by unfold swing; fun_prop

@[fun_prop]
theorem continuous_rayBase : Continuous rayBase := by unfold rayBase; fun_prop

@[fun_prop]
theorem continuous_ray : Continuous ray := continuous_curve continuous_rayBase

@[fun_prop]
theorem continuous_chaseBase : Continuous chaseBase := by unfold chaseBase; fun_prop

@[fun_prop]
theorem continuous_chase : Continuous chase := continuous_curve continuous_chaseBase

theorem continuous_double : Continuous double := by unfold double; fun_prop

theorem wave_nonneg (t : ℝ) : 0 ≤ wave t := sq_nonneg _

theorem wave_le_one (t : ℝ) : wave t ≤ 1 := Real.sin_sq_le_one _

theorem wave_of_le {t : ℝ} (h : t ≤ 1) : wave t = 0 := by simp [wave, max_eq_right h]

theorem wave_natCast (n : ℕ) : wave (n + 1) = 0 := by
  have h : (1 : ℝ) ≤ n + 1 := by have : (0 : ℝ) ≤ n := n.cast_nonneg; linarith
  have := Real.sin_nat_mul_pi (n + 1)
  push_cast at this
  rw [wave, max_eq_left h, mul_comm, this]
  norm_num

theorem wave_half (n : ℕ) : wave (n + 1 + 1 / 2) = 1 := by
  have h : (1 : ℝ) ≤ n + 1 + 1 / 2 := by have : (0 : ℝ) ≤ n := n.cast_nonneg; linarith
  have := Real.cos_nat_mul_pi (n + 1)
  push_cast at this
  rw [wave, max_eq_left h, mul_add, show Real.pi * (1 / 2) = Real.pi / 2 by ring,
    Real.sin_add_pi_div_two, mul_comm, this, ← pow_mul, mul_comm, pow_mul]
  norm_num

theorem swing_of_le {t : ℝ} (h : t ≤ 1) : swing t = 0 := by rw [swing, wave_of_le h, mul_zero]

theorem swing_nonneg (t : ℝ) : 0 ≤ swing t :=
  mul_nonneg (zero_le_one.trans (le_max_right _ _)) (wave_nonneg t)

theorem swing_natCast (n : ℕ) : swing (n + 1) = 0 := by rw [swing, wave_natCast, mul_zero]

/-- The growing wave takes all nonnegative values arbitrarily far out. -/
theorem exists_swing {v : ℝ} (hv : 0 ≤ v) (U : ℝ) : ∃ s ≥ U, 1 ≤ s ∧ swing s = v := by
  obtain ⟨n, hn⟩ := exists_nat_ge (max U v)
  have h0 : (0 : ℝ) ≤ n := n.cast_nonneg
  have h1 : swing (n + 1 + 1 / 2) = n + 1 + 1 / 2 := by
    rw [swing, wave_half, mul_one, max_eq_left (by linarith)]
  obtain ⟨s, hs, hsv⟩ := intermediate_value_Icc (a := (n : ℝ) + 1) (b := n + 1 + 1 / 2)
    (by linarith) continuous_swing.continuousOn (show v ∈ Icc _ _ by
      rw [swing_natCast, h1]
      exact ⟨hv, by linarith [le_max_right U v]⟩)
  exact ⟨s, by linarith [hs.1, le_max_left U v], by linarith [hs.1], hsv⟩

theorem rayBase_of_mem {t : ℝ} (h : t ∈ Icc (-2 : ℝ) 0) : rayBase t = t := by
  rw [rayBase, wave_of_le (by linarith [h.2]), min_eq_left h.2, sub_zero, max_eq_left h.1]

theorem rayBase_of_nonneg {t : ℝ} (h : 0 ≤ t) : rayBase t = -wave t := by
  rw [rayBase, min_eq_right h, zero_sub, max_eq_left (by linarith [wave_le_one t])]

theorem rayBase_mem (t : ℝ) : rayBase t ∈ Icc (-2 : ℝ) 0 :=
  ⟨le_max_right _ _, max_le (by linarith [min_le_right t 0, wave_nonneg t]) (by norm_num)⟩

theorem ray_of_le {t : ℝ} (h : t ≤ -2) : ray t = ray (-2) := by
  have h1 : rayBase t = -2 := by
    rw [rayBase, wave_of_le (by linarith), min_eq_left (by linarith), sub_zero, max_eq_right h]
  have h2 : rayBase (-2) = -2 := rayBase_of_mem ⟨le_rfl, by norm_num⟩
  unfold ray curve
  rw [h1, h2, lev_of_nonpos (by linarith), mid_of_nonpos (by linarith),
    lev_of_nonpos (by norm_num), mid_of_nonpos (by norm_num)]

theorem ray_neg_two : ray (-2) = (-2, 0, 0) := by
  unfold ray curve
  rw [rayBase_of_mem ⟨le_rfl, by norm_num⟩, lev_of_nonpos (by norm_num),
    mid_of_nonpos (by norm_num)]

theorem injOn_ray : InjOn ray (Ici (-2)) := injOn_curve fun s hs t ht h ↦ by
  rwa [rayBase_of_mem hs, rayBase_of_mem ht] at h

theorem isCompact_range_ray : IsCompact (range ray) := by
  refine isCompact_range_curve continuous_rayBase ?_ fun t ↦
    ⟨rayBase t, (rayBase_mem t).2, rayBase_of_mem (rayBase_mem t)⟩
  have h : range rayBase = Icc (-2) 0 := Subset.antisymm
    (by rintro _ ⟨t, rfl⟩; exact rayBase_mem t) fun t ht ↦ ⟨t, rayBase_of_mem ht⟩
  rw [h]
  exact isCompact_Icc

theorem oscillates_rayBase : Oscillates rayBase := by
  refine ⟨1, one_pos, fun U ↦ ?_⟩
  obtain ⟨n, hn⟩ := exists_nat_ge U
  have h0 : (0 : ℝ) ≤ n := n.cast_nonneg
  refine ⟨n + 1, by linarith, n + 1 + 1 / 2, by linarith, ?_⟩
  rw [rayBase_of_nonneg (by linarith), rayBase_of_nonneg (by linarith), wave_natCast, wave_half,
    Real.dist_eq]
  norm_num

theorem chaseBase_of_nonpos {t : ℝ} (h : t ≤ 0) : chaseBase t = ray (-2 - t) := by
  rw [chaseBase, min_eq_left h, swing_of_le (by linarith), add_zero]

theorem chaseBase_of_nonneg {t : ℝ} (h : 0 ≤ t) : chaseBase t = ray (swing t - 2) := by
  rw [chaseBase, min_eq_right h, sub_zero, neg_add_eq_sub]

theorem exists_chaseBase (s : ℝ) : ∃ t ≤ 0, chaseBase t = ray s := by
  rcases le_total s (-2) with h | h
  · exact ⟨0, le_rfl, by rw [chaseBase_of_nonpos le_rfl, sub_zero, ray_of_le h]⟩
  · refine ⟨-2 - s, by linarith, ?_⟩
    rw [chaseBase_of_nonpos (by linarith), sub_sub_cancel]

theorem isCompact_range_chase : IsCompact (range chase) := by
  refine isCompact_range_curve continuous_chaseBase ?_ fun t ↦ exists_chaseBase _
  have h : range chaseBase = range ray := Subset.antisymm
    (by rintro _ ⟨t, rfl⟩; exact mem_range_self _) fun z ⟨s, hs⟩ ↦ by
      obtain ⟨t, -, ht⟩ := exists_chaseBase s
      exact ⟨t, ht.trans hs⟩
  rw [h]
  exact isCompact_range_ray

theorem injective_chase : Function.Injective chase := by
  rw [← injOn_univ]
  refine injOn_curve fun s hs t ht h ↦ ?_
  have hs : s ≤ 0 := hs.2
  have ht : t ≤ 0 := ht.2
  rw [chaseBase_of_nonpos hs, chaseBase_of_nonpos ht] at h
  have := injOn_ray (by linarith : (-2 : ℝ) ≤ -2 - s) (by linarith : (-2 : ℝ) ≤ -2 - t) h
  linarith

theorem oscillates_chaseBase : Oscillates chaseBase := by
  refine ⟨1, one_pos, fun U ↦ ?_⟩
  obtain ⟨s, hs, h1, hsv⟩ := exists_swing le_rfl U
  obtain ⟨t, ht, h2, htv⟩ := exists_swing zero_le_two U
  refine ⟨s, hs, t, ht, ?_⟩
  rw [chaseBase_of_nonneg (by linarith), chaseBase_of_nonneg (by linarith), hsv, htv, zero_sub,
    sub_self]
  refine le_trans ?_ (le_max_left _ _ : dist (rayBase (-2)) (rayBase 0) ≤ _)
  rw [rayBase_of_mem ⟨le_rfl, by norm_num⟩, rayBase_of_mem ⟨by norm_num, le_rfl⟩, Real.dist_eq]
  norm_num

theorem double_of_nonneg {t : ℝ} (h : 0 ≤ t) : double t = (ray (t - 2), ray (-2)) := by
  rw [double, ray_of_le (by linarith : -t - 2 ≤ -2)]

theorem double_of_nonpos {t : ℝ} (h : t ≤ 0) : double t = (ray (-2), ray (-t - 2)) := by
  rw [double, ray_of_le (by linarith : t - 2 ≤ -2)]

theorem range_double : range double = range ray ×ˢ {ray (-2)} ∪ {ray (-2)} ×ˢ range ray := by
  have hr (s : ℝ) : ∃ t ≥ 0, ray (t - 2) = ray s := by
    rcases le_total s (-2) with h | h
    · exact ⟨0, le_rfl, by rw [zero_sub, ray_of_le h]⟩
    · exact ⟨s + 2, by linarith, by rw [add_sub_cancel_right]⟩
  refine Subset.antisymm ?_ ?_
  · rintro _ ⟨t, rfl⟩
    rcases le_total 0 t with h | h
    · rw [double_of_nonneg h]
      exact .inl ⟨mem_range_self _, rfl⟩
    · rw [double_of_nonpos h]
      exact .inr ⟨rfl, mem_range_self _⟩
  · rintro ⟨x, y⟩ (⟨⟨s, hs⟩, hy⟩ | ⟨hx, s, hs⟩)
    · obtain ⟨t, ht, h⟩ := hr s
      exact ⟨t, by rw [double_of_nonneg ht, h, hs]; exact Prod.ext rfl hy.symm⟩
    · obtain ⟨t, ht, h⟩ := hr s
      refine ⟨-t, ?_⟩
      rw [double_of_nonpos (by linarith), neg_neg, h, hs]
      exact Prod.ext hx.symm rfl

theorem isCompact_range_double : IsCompact (range double) := by
  rw [range_double]
  exact (isCompact_range_ray.prod isCompact_singleton).union
    (isCompact_singleton.prod isCompact_range_ray)

theorem injective_double : Function.Injective double := by
  have key {s t : ℝ} (hs : 0 ≤ s) (h : double s = double t) : s = t := by
    have h1 : ray (s - 2) = ray (t - 2) := congrArg Prod.fst h
    rcases le_total 0 t with ht | ht
    · linarith [injOn_ray (by linarith : (-2 : ℝ) ≤ s - 2) (by linarith : (-2 : ℝ) ≤ t - 2) h1]
    · have h2 : ray (-s - 2) = ray (-t - 2) := congrArg Prod.snd h
      rw [ray_of_le (by linarith : -s - 2 ≤ -2)] at h2
      rw [ray_of_le (by linarith : t - 2 ≤ -2)] at h1
      have h3 := injOn_ray (le_refl (-2 : ℝ)) (by linarith : (-2 : ℝ) ≤ -t - 2) h2
      have h4 := injOn_ray (by linarith : (-2 : ℝ) ≤ s - 2) (le_refl (-2 : ℝ)) h1
      linarith
  have hswap (t : ℝ) : double (-t) = (double t).swap := by
    unfold double
    rw [neg_neg]
    rfl
  intro s t h
  rcases le_total 0 s with hs | hs
  · exact key hs h
  · have := key (s := -s) (t := -t) (by linarith) (by rw [hswap, hswap, h])
    linarith

open OpenProblems OpenProblems.HoustonAndNadlerContinua in
/-- A compact one-to-one continuous image of the line in a metric space is a real curve. -/
theorem isRealCurve_range {Z : Type} [MetricSpace Z] {g : ℝ → Z} (hg : Continuous g)
    (hi : Function.Injective g) (hc : IsCompact (range g)) : IsRealCurve ↥(range g) := by
  have : CompactSpace (range g) := isCompact_iff_compactSpace.mp hc
  have : ConnectedSpace (range g) := isConnected_iff_connectedSpace.mp (isConnected_range hg)
  have : Nontrivial (range g) := ⟨⟨g 0, mem_range_self _⟩, ⟨g 1, mem_range_self _⟩, fun h ↦
    zero_ne_one (hi (congrArg Subtype.val h))⟩
  exact ⟨⟨⟨inferInstance, inferInstance, inferInstance, inferInstance⟩, inferInstance⟩,
    rangeFactorization g, hg.subtype_mk _, fun s t h ↦ hi (congrArg Subtype.val h),
    rangeFactorization_surjective⟩

/-- The part of the first arc which the ray approaches. -/
@[expose] def limitArc : Set (ℝ × ℝ × ℝ) := {z | z.2.1 = 0 ∧ -1 ≤ z.1}

private theorem exists_away {w : ℝ × ℝ × ℝ} (hw : w ∈ range ray) (hwl : w ∉ limitArc) :
    ∃ S ≥ 0, ∃ O : Set (ℝ × ℝ × ℝ), IsOpen O ∧ w ∈ O ∧ ∀ t > S, ray t ∉ O := by
  obtain ⟨v, rfl⟩ := hw
  rcases le_or_gt v 0 with h | h
  · refine ⟨0, le_rfl, {z | z.1 < -1}, isOpen_lt (by fun_prop) (by fun_prop), ?_, fun t ht h ↦ ?_⟩
    · by_contra hlt
      exact hwl ⟨lev_of_nonpos h, not_lt.mp hlt⟩
    · change rayBase t < -1 at h
      rw [rayBase_of_nonneg ht.le] at h
      linarith [wave_le_one t]
  · refine ⟨v + 1, by linarith, {z | z.2.2 < (v + 1) * z.2.1}, isOpen_lt (by fun_prop)
      (by fun_prop), ?_, fun t ht h' ↦ ?_⟩
    · exact mul_lt_mul_of_pos_right (lt_add_one v) (lev_pos h)
    · have h1 := lev_pos (h.trans (by linarith : v < t))
      have h2 : t * lev t < (v + 1) * lev t := h'
      linarith [lt_of_mul_lt_mul_right h2 h1.le]

section Maps

variable {X : Type*} [TopologicalSpace X] {e : ℝ → X} {F : X → ℝ × ℝ × ℝ}

/-- Points far out on the ray are values at parameters near `-∞`. -/
private def Covers (e : ℝ → X) (F : X → ℝ × ℝ × ℝ) : Prop :=
  ∀ U B : ℝ, ∃ t < B, ∃ u ≥ U, F (e t) = ray u

private theorem covers_of (he : Continuous e) (hF : Continuous F) (hr : ∀ x, F x ∈ range ray)
    {d U₀ : ℝ} (h : ∀ u ≥ U₀, ∃ t ≤ d, F (e t) = ray u) : Covers e F := by
  intro U B
  obtain ⟨U', hU'⟩ := exists_bound oscillates_rayBase (hF.comp he) (fun t ↦ hr _) (max (-B) d)
  obtain ⟨t, ht, htu⟩ := h (max U₀ (max U U')) (le_max_left _ _)
  refine ⟨t, ?_, _, (le_max_left _ _).trans (le_max_right _ _), htu⟩
  by_contra hlt
  exact hU' _ ((le_max_right _ _).trans (le_max_right _ _)) t
    ⟨by linarith [le_max_left (-B) d, not_lt.mp hlt], ht.trans (le_max_right _ _)⟩ htu

private theorem ends_subset_or [CompactSpace X] (he : Continuous e) (hF : Continuous F)
    (hr : ∀ x, F x ∈ range ray) (hc : Covers e F) :
    (∀ x ∈ ends e atBot, F x ∈ limitArc) ∨ ∃ S, ∀ u > S, ∃ x ∈ ends e atBot, F x = ray u := by
  by_cases h : ∀ x ∈ ends e atBot, F x ∈ limitArc
  · exact .inl h
  push Not at h
  obtain ⟨x, hx, hxl⟩ := h
  obtain ⟨S, hS, O, hO, hxO, hSO⟩ := exists_away (hr x) hxl
  refine .inr ⟨S, fun u hu ↦ ?_⟩
  have hZ : IsClosed (F ⁻¹' {ray u}) := isClosed_singleton.preimage hF
  obtain ⟨y, hy, hye⟩ := hZ.isCompact.exists_mapClusterPt_of_frequently (l := atBot) (f := e) <| by
    refine frequently_atBot.mpr fun B ↦ ?_
    obtain ⟨t, ht, u', hu', htu⟩ := hc u B
    obtain ⟨t', ht', htO⟩ := frequently_atBot.mp
      (hx.frequently ((hO.preimage hF).mem_nhds hxO)) B
    have hK : IsPreconnected (F ∘ e '' uIcc t t') :=
      isPreconnected_uIcc.image _ (hF.comp he).continuousOn
    have hB {r : ℝ} (hr : r ∈ uIcc t t') : r ≤ B := hr.2.trans (max_le ht.le ht')
    rcases ray_subset hK (by rintro _ ⟨r, -, rfl⟩; exact hr _) hS ⟨t, left_mem_uIcc, htu⟩
      ⟨t', right_mem_uIcc, rfl⟩ (fun r hr h ↦ hSO r hr (h.subst htO)) with h | h
    · obtain ⟨r, hr, hru⟩ := h u hu hu'
      exact ⟨r, hB hr, hru⟩
    · obtain ⟨U, hU⟩ := exists_bound oscillates_rayBase (hF.comp he) (fun t ↦ hr _)
        (max |t| |t'|)
      obtain ⟨r, hr, hru⟩ := h (max u' U) (le_max_left _ _)
      refine (hU _ (le_max_right _ _) r ⟨?_, ?_⟩ hru).elim
      · refine le_trans ?_ hr.1
        exact le_min (by linarith [le_max_left |t| |t'|, neg_abs_le t])
          (by linarith [le_max_right |t| |t'|, neg_abs_le t'])
      · exact hr.2.trans (max_le ((le_abs_self t).trans (le_max_left _ _))
          ((le_abs_self t').trans (le_max_right _ _)))
  exact ⟨y, hye, hy⟩

/-- If the ends of a real curve are nested, then a map onto the ray sends the smaller end to the arc
which the ray approaches. -/
theorem mem_limitArc [CompactSpace X] (he : Continuous e) (hs : Function.Surjective e)
    (hn : Nested e) (hF : Continuous F) (hr : range F = range ray) {x : X}
    (hx : x ∈ ends e atBot) : F x ∈ limitArc := by
  have hr' (x : X) : F x ∈ range ray := hr ▸ mem_range_self x
  obtain ⟨⟨N, hN⟩, hsub, d, hd⟩ := hn
  by_cases hc : Covers e F
  · rcases ends_subset_or he hF hr' hc with h | ⟨S, hS⟩
    · exact h x hx
    obtain ⟨U, hU⟩ := exists_bound oscillates_rayBase (hF.comp he) (fun t ↦ hr' _) N
    obtain ⟨y, hy, hyu⟩ := hS (max U (S + 1)) (lt_of_lt_of_le (lt_add_one S) (le_max_right _ _))
    obtain ⟨t, ht, rfl⟩ := hN hy
    exact (hU _ (le_max_left _ _) t ht hyu).elim
  · have hc' := hc
    unfold Covers at hc'
    push Not at hc'
    obtain ⟨U₀, B, hB⟩ := hc'
    have he' : Continuous fun t ↦ e (-t) := he.comp continuous_neg
    have hneg : Covers (fun t ↦ e (-t)) F := by
      refine covers_of he' hF hr' (d := -B) (U₀ := U₀) fun u hu ↦ ?_
      obtain ⟨y, hy⟩ : ray u ∈ range F := hr ▸ mem_range_self u
      obtain ⟨t, rfl⟩ := hs y
      refine ⟨-t, ?_, by rwa [neg_neg]⟩
      by_contra hlt
      exact hB t (by linarith) u hu hy
    rcases ends_subset_or he' hF hr' hneg with h | ⟨S, hS⟩
    · exact h x (by rw [ends_neg_atBot]; exact hsub hx)
    · refine (hc (covers_of he hF hr' (d := d) (U₀ := S + 1) fun u hu ↦ ?_)).elim
      obtain ⟨y, hy, hyu⟩ := hS u (by linarith)
      rw [ends_neg_atBot] at hy
      obtain ⟨t, ht, rfl⟩ := hd hy
      exact ⟨t, ht, hyu⟩

/-- A real curve with nested ends does not map onto the first curve. -/
theorem not_surjective_double [CompactSpace X] (he : Continuous e) (hs : Function.Surjective e)
    (hn : Nested e) {f : X → range double} (hf : Continuous f) : ¬ Function.Surjective f := by
  intro hfs
  have h1 : Continuous fun x ↦ (f x).val.1 := by fun_prop
  have h2 : Continuous fun x ↦ (f x).val.2 := by fun_prop
  have hr1 : (range fun x ↦ (f x).val.1) = range ray := by
    refine Subset.antisymm ?_ ?_
    · rintro _ ⟨x, rfl⟩
      obtain ⟨t, ht⟩ := (f x).property
      exact ⟨t - 2, congrArg Prod.fst ht⟩
    · rintro _ ⟨s, rfl⟩
      obtain ⟨x, hx⟩ := hfs ⟨double (s + 2), mem_range_self _⟩
      refine ⟨x, ?_⟩
      change (f x).val.1 = _
      rw [hx]
      change ray (s + 2 - 2) = _
      rw [add_sub_cancel_right]
  have hr2 : (range fun x ↦ (f x).val.2) = range ray := by
    refine Subset.antisymm ?_ ?_
    · rintro _ ⟨x, rfl⟩
      obtain ⟨t, ht⟩ := (f x).property
      exact ⟨-t - 2, congrArg Prod.snd ht⟩
    · rintro _ ⟨s, rfl⟩
      obtain ⟨x, hx⟩ := hfs ⟨double (-(s + 2)), mem_range_self _⟩
      refine ⟨x, ?_⟩
      change (f x).val.2 = _
      rw [hx]
      change ray (- -(s + 2) - 2) = _
      rw [neg_neg, add_sub_cancel_right]
  obtain ⟨x, -, hx⟩ := isCompact_univ.exists_mapClusterPt_of_frequently (l := atBot) (f := e)
    (Eventually.frequently (Eventually.of_forall fun _ ↦ mem_univ _))
  have h3 := (mem_limitArc he hs hn h1 hr1 hx).2
  have h4 := (mem_limitArc he hs hn h2 hr2 hx).2
  obtain ⟨t, ht⟩ := (f x).property
  rw [← ht] at h3 h4
  rcases le_total 0 t with h | h
  · rw [double_of_nonneg h, ray_neg_two] at h4
    norm_num at h4
  · rw [double_of_nonpos h, ray_neg_two] at h3
    norm_num at h3

/-- A real curve with bounded ends does not map onto the second curve. -/
theorem not_surjective_chase [CompactSpace X] (he : Continuous e) (hs : Function.Surjective e)
    {N : ℝ} (hN : ends e atBot ∪ ends e atTop ⊆ e '' Icc (-N) N) {f : X → range chase}
    (hf : Continuous f) : ¬ Function.Surjective f := by
  intro hfs
  have h1 : Continuous fun t ↦ (f (e t)).val := by fun_prop
  have hr (t : ℝ) : (f (e t)).val.1 ∈ range ray := by
    obtain ⟨s, hs⟩ := (f (e t)).property
    exact ⟨_, congrArg Prod.fst hs⟩
  obtain ⟨U, hU⟩ := exists_bound oscillates_rayBase h1.fst hr N
  let v := max U 0 + 2
  have hv : 0 ≤ v := by linarith [le_max_right U 0]
  let Z : Set X := {x | (f x).val.1 = ray (v - 2)}
  have hZ : IsClosed Z := isClosed_eq (by fun_prop) continuous_const
  have key (M : ℝ) : ∃ t, t ∉ Icc (-M) M ∧ e t ∈ Z := by
    obtain ⟨U', hU'⟩ := exists_bound oscillates_chaseBase h1 (fun t ↦ (f (e t)).property) M
    obtain ⟨s, hsU, h1, hsv⟩ := exists_swing hv U'
    obtain ⟨x, hx⟩ := hfs ⟨chase s, mem_range_self s⟩
    obtain ⟨t, rfl⟩ := hs x
    refine ⟨t, fun ht ↦ hU' s hsU t ht (congrArg Subtype.val hx), ?_⟩
    change (f (e t)).val.1 = _
    rw [hx]
    change chaseBase s = _
    rw [chaseBase_of_nonneg (by linarith), hsv]
  have hends : ∃ x ∈ ends e atBot ∪ ends e atTop, x ∈ Z := by
    by_cases hb : ∃ᶠ t in atBot, e t ∈ Z
    · obtain ⟨x, hx, hxe⟩ := hZ.isCompact.exists_mapClusterPt_of_frequently hb
      exact ⟨x, .inl hxe, hx⟩
    by_cases ht : ∃ᶠ t in atTop, e t ∈ Z
    · obtain ⟨x, hx, hxe⟩ := hZ.isCompact.exists_mapClusterPt_of_frequently ht
      exact ⟨x, .inr hxe, hx⟩
    rw [not_frequently] at hb ht
    obtain ⟨a, ha⟩ := eventually_atBot.mp hb
    obtain ⟨b, hb⟩ := eventually_atTop.mp ht
    obtain ⟨t, ht, htZ⟩ := key (max (-a) b)
    refine (ht ⟨?_, ?_⟩).elim
    · by_contra hlt
      exact ha t (by linarith [le_max_left (-a) b]) htZ
    · by_contra hlt
      exact hb t (by linarith [le_max_right (-a) b]) htZ
  obtain ⟨x, hx, hxZ⟩ := hends
  obtain ⟨t, ht, rfl⟩ := hN hx
  exact hU (v - 2) (by simp [v]) t ht hxZ

end Maps

end TopologyByExample.RealCurves
