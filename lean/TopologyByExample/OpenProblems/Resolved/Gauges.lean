/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral
public import Mathlib.Topology.UniformSpace.Uniformizable
public import Mathlib.Topology.Metrizable.ContinuousMap
public import Mathlib.Topology.Algebra.Module.FiniteDimension

/-!
# Continuous gauges on topological vector spaces

Let `V` be a real topological vector space, not necessarily locally convex. A gauge is a continuous
function `g ≥ 0` on `V` with `g (s • x) = |s| * g x`.

Every neighbourhood of `0` contains a set `{x | g x < 1}` for a gauge `g`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology MeasureTheory

namespace TopologyByExample.OpenProblems.Resolved.BasicHomogeneity

/-- An integral depends continuously on a parameter in an arbitrary space, if the integrands are
locally dominated by one integrable function. -/
theorem continuousAt_integral {X : Type*} [TopologicalSpace X] {f : X → ℝ → ℝ}
    (hf : Continuous fun p : X × ℝ => f p.1 p.2) (μ : Measure ℝ) {b : ℝ → ℝ} (hb : Integrable b μ)
    {x₀ : X} (h : ∀ᶠ x in 𝓝 x₀, ∀ t, |f x t| ≤ b t) :
    ContinuousAt (fun x => ∫ t, f x t ∂μ) x₀ := by
  let F : C(X, C(ℝ, ℝ)) := ContinuousMap.curry ⟨fun p => f p.1 p.2, hf⟩
  let S : Set C(ℝ, ℝ) := {u | ∀ t, |u t| ≤ b t}
  have h1 : ContinuousOn (fun u : C(ℝ, ℝ) => ∫ t, u t ∂μ) S :=
    continuousOn_of_dominated (fun u _ => u.continuous.aestronglyMeasurable)
      (fun u hu => Eventually.of_forall hu) hb
      (Eventually.of_forall fun t => (continuous_eval_const t).continuousOn)
  exact (h1 (F x₀) h.self_of_nhds).tendsto.comp
    (tendsto_nhdsWithin_iff.2 ⟨F.continuous.continuousAt, h⟩)

variable {V : Type*} [AddCommGroup V] [Module ℝ V] [TopologicalSpace V]

/-- A continuous nonnegative absolutely homogeneous function. -/
structure IsGauge (g : V → ℝ) : Prop where
  continuous : Continuous g
  nonneg : ∀ x, 0 ≤ g x
  smul : ∀ (c : ℝ) x, g (c • x) = |c| * g x

theorem IsGauge.zero {g : V → ℝ} (hg : IsGauge g) : g 0 = 0 := by
  have := hg.smul 0 0
  rwa [zero_smul, abs_zero, zero_mul] at this

theorem IsGauge.max {g g' : V → ℝ} (hg : IsGauge g) (hg' : IsGauge g') :
    IsGauge fun x => max (g x) (g' x) :=
  ⟨hg.continuous.max hg'.continuous, fun x => (hg.nonneg x).trans (le_max_left _ _), fun c x => by
    rw [hg.smul, hg'.smul, mul_max_of_nonneg _ _ (abs_nonneg c)]⟩

variable [IsTopologicalAddGroup V] [ContinuousSMul ℝ V]

private theorem exists_balanced {O : Set V} (hO : O ∈ 𝓝 0) : ∃ p : V → ℝ, Continuous p ∧
    p 0 = 0 ∧ (∀ x, 0 ≤ p x ∧ p x ≤ 1) ∧ (∀ u : ℝ, |u| ≤ 1 → ∀ x, p (u • x) ≤ p x) ∧
    ∀ x ∉ O, p x = 1 := by
  let : UniformSpace V := IsTopologicalAddGroup.rightUniformSpace V
  obtain ⟨f, hf, hf0, hf1⟩ := CompletelyRegularSpace.completely_regular (0 : V) (interior O)ᶜ
    isOpen_interior.isClosed_compl fun h => h (mem_interior_iff_mem_nhds.2 hO)
  let q : V → ℝ → ℝ := fun x u => (f (u • x) : ℝ)
  have hq : Continuous fun p : V × ℝ => q p.1 p.2 :=
    continuous_subtypeVal.comp (hf.comp (continuous_snd.smul continuous_fst))
  have hne : ∀ x, (q x '' Icc (-1) 1).Nonempty := fun x =>
    (nonempty_Icc.2 (by norm_num)).image _
  have hb : ∀ x, ∀ a ∈ q x '' Icc (-1) 1, a ≤ 1 := by
    rintro x _ ⟨u, -, rfl⟩
    exact (f (u • x)).property.2
  have hle : ∀ x, ∀ u : ℝ, |u| ≤ 1 → q x u ≤ sSup (q x '' Icc (-1) 1) := fun x u hu =>
    le_csSup ⟨1, hb x⟩ (mem_image_of_mem _ (abs_le.1 hu))
  refine ⟨fun x => sSup (q x '' Icc (-1) 1), isCompact_Icc.continuous_sSup hq, ?_, fun x =>
    ⟨(f ((0 : ℝ) • x)).property.1.trans (hle x 0 (by simp)), csSup_le (hne x) (hb x)⟩, ?_, ?_⟩
  · refine le_antisymm (csSup_le (hne 0) ?_) ((f ((0 : ℝ) • (0 : V))).property.1.trans
      (hle 0 0 (by simp)))
    rintro _ ⟨u, -, rfl⟩
    simp [q, hf0]
  · intro u hu x
    refine csSup_le (hne _) ?_
    rintro _ ⟨v, hv, rfl⟩
    have := hle x (v * u) (by
      rw [abs_mul]
      exact (mul_le_mul (abs_le.2 hv) hu (abs_nonneg _) zero_le_one).trans (one_mul 1).le)
    simpa only [q, smul_smul] using this
  · intro x hx
    refine le_antisymm (csSup_le (hne x) (hb x)) ?_
    have := hle x 1 (by simp)
    have h1 : f x = 1 := hf1 fun h => hx (interior_subset h)
    simpa [q, h1] using this

/-- Every neighbourhood of `0` contains the open unit ball of a gauge. -/
theorem exists_gauge {O : Set V} (hO : O ∈ 𝓝 0) : ∃ g : V → ℝ, IsGauge g ∧ {x | g x < 1} ⊆ O := by
  have h2 : Continuous fun x : V => (2 : ℝ) • x := continuous_const_smul 2
  obtain ⟨p, hpc, hp0, hp1, hpu, hpO⟩ := exists_balanced (V := V)
    (h2.continuousAt.preimage_mem_nhds (by rwa [smul_zero]) :
      (fun x : V => (2 : ℝ) • x) ⁻¹' O ∈ 𝓝 0)
  have hpneg : ∀ x, p (-x) = p x := fun x => by
    have h : ∀ x, p (-x) ≤ p x := fun x => by
      rw [← neg_one_smul ℝ x]
      exact hpu (-1) (by simp) x
    refine le_antisymm (h x) ?_
    have := h (-x)
    rwa [neg_neg] at this
  have hline : ∀ x, Continuous fun u : ℝ => p (u • x) := fun x =>
    hpc.comp (continuous_id.smul continuous_const)
  have hint : ∀ x a b, IntervalIntegrable (fun u : ℝ => p (u • x)) volume a b := fun x a b =>
    (hline x).intervalIntegrable a b
  -- monotonicity along rays
  have hmono : ∀ x, ∀ a b : ℝ, 0 ≤ a → a ≤ b → p (a • x) ≤ p (b • x) := by
    intro x a b ha hab
    rcases ha.eq_or_lt with rfl | ha
    · rw [zero_smul, hp0]
      exact (hp1 _).1
    · have hb := ha.trans_le hab
      have := hpu (a / b) (by
        rw [abs_of_nonneg (by positivity)]
        exact (div_le_one hb).2 hab) (b • x)
      rwa [smul_smul, div_mul_cancel₀ _ hb.ne'] at this
  let r : V → ℝ := fun x => ∫ u in (0 : ℝ)..1, p (u • x)
  have hrc : Continuous r := continuous_iff_continuousAt.2 fun x => by
    have h := continuousAt_integral (f := fun (x : V) (u : ℝ) => p (u • x))
      (hpc.comp (continuous_snd.smul continuous_fst)) (volume.restrict (Ioc 0 1))
      (b := fun _ => 1) (integrable_const 1) (x₀ := x)
      (Eventually.of_forall fun x t => abs_le.2 ⟨by linarith [(hp1 (t • x)).1], (hp1 _).2⟩)
    simpa only [r, intervalIntegral.integral_of_le zero_le_one] using h
  have hr0 : r 0 = 0 := by simp [r, hp0]
  have hrneg : ∀ x, r (-x) = r x := fun x => by simp [r, hpneg]
  have hrO : ∀ x, r x < 1 / 4 → x ∈ O := by
    intro x hx
    by_contra hxO
    have h1 : ∀ u ∈ Icc (1 / 2 : ℝ) 1, (1 : ℝ) ≤ p (u • x) := fun u hu => by
      have h3 : p ((1 / 2 : ℝ) • x) = 1 := hpO _ (by
        change (2 : ℝ) • (1 / 2 : ℝ) • x ∉ O
        rw [smul_smul]
        norm_num
        exact hxO)
      rw [← h3]
      exact hmono x _ _ (by norm_num) hu.1
    have h3 : (∫ _ in (1 / 2 : ℝ)..1, (1 : ℝ)) ≤ ∫ u in (1 / 2 : ℝ)..1, p (u • x) :=
      intervalIntegral.integral_mono_on (by norm_num) (by simp) (hint x _ _) h1
    have h4 : 0 ≤ ∫ u in (0 : ℝ)..(1 / 2), p (u • x) :=
      intervalIntegral.integral_nonneg (by norm_num) fun u _ => (hp1 _).1
    have h5 := intervalIntegral.integral_add_adjacent_intervals (hint x 0 (1 / 2))
      (hint x (1 / 2) 1)
    rw [intervalIntegral.integral_const] at h3
    norm_num at h3
    change ∫ u in (0 : ℝ)..1, p (u • x) < 1 / 4 at hx
    norm_num at h4 h5
    linarith
  have hrmono : ∀ x, ∀ a b : ℝ, 0 ≤ a → a ≤ b → r (a • x) ≤ r (b • x) := fun x a b ha hab => by
    refine intervalIntegral.integral_mono_on zero_le_one (hint _ _ _) (hint _ _ _) fun u hu => ?_
    rw [smul_smul, smul_smul]
    exact hmono x _ _ (mul_nonneg hu.1 ha) (mul_le_mul_of_nonneg_left hab hu.1)
  have hrlt : ∀ x, ∀ a b : ℝ, 0 < a → a < b → 0 < r (a • x) → r (a • x) < r (b • x) := by
    intro x a b ha hab hpos
    have hb := ha.trans hab
    refine lt_of_le_of_ne (hrmono x a b ha.le hab.le) fun heq => ?_
    -- otherwise `p` is constant along the ray
    have h1 : ∀ u ∈ Icc (0 : ℝ) 1, p ((u * a) • x) = p ((u * b) • x) := by
      intro u hu
      by_contra hne
      refine absurd heq (ne_of_lt ?_)
      refine intervalIntegral.integral_lt_integral_of_continuousOn_of_le_of_exists_lt zero_lt_one
        (hline _).continuousOn (hline _).continuousOn (fun u hu => ?_) ⟨u, hu, ?_⟩
      · rw [smul_smul, smul_smul]
        exact hmono x _ _ (mul_nonneg hu.1.le ha.le) (mul_le_mul_of_nonneg_left hab.le hu.1.le)
      · rw [smul_smul, smul_smul]
        exact lt_of_le_of_ne (hmono x _ _ (mul_nonneg hu.1 ha.le)
          (mul_le_mul_of_nonneg_left hab.le hu.1)) hne
    have h3 : a / b < 1 := (div_lt_one hb).2 hab
    have h4 : 0 ≤ a / b := by positivity
    have h5 : ∀ v ∈ Icc (0 : ℝ) 1, ∀ n : ℕ, p ((v * b) • x) = p ((v * b * (a / b) ^ n) • x) := by
      intro v hv n
      induction n with
      | zero => rw [pow_zero, mul_one]
      | succ n ih =>
        have h6 := h1 (v * (a / b) ^ n) ⟨mul_nonneg hv.1 (pow_nonneg h4 n),
          (mul_le_mul hv.2 (pow_le_one₀ h4 h3.le) (pow_nonneg h4 n) zero_le_one).trans
            (one_mul 1).le⟩
        rw [ih, show v * b * (a / b) ^ n = v * (a / b) ^ n * b by ring, ← h6,
          show v * (a / b) ^ n * a = v * b * (a / b) ^ (n + 1) by rw [pow_succ]; field_simp]
    have h6 : ∀ v ∈ Icc (0 : ℝ) 1, p ((v * b) • x) = 0 := by
      intro v hv
      have h7 : Tendsto (fun n : ℕ => p ((v * b * (a / b) ^ n) • x)) atTop
          (𝓝 (p ((v * b * 0) • x))) :=
        (hline x).continuousAt.tendsto.comp
          ((tendsto_pow_atTop_nhds_zero_of_lt_one h4 h3).const_mul _)
      rw [mul_zero, zero_smul, hp0] at h7
      exact tendsto_nhds_unique (tendsto_const_nhds.congr (h5 v hv)) h7
    have h7 : r (b • x) = 0 := by
      have : ∀ u ∈ uIcc (0 : ℝ) 1, p (u • b • x) = 0 := fun u hu => by
        rw [smul_smul]
        exact h6 u (by rwa [uIcc_of_le zero_le_one] at hu)
      change ∫ u in (0 : ℝ)..1, p (u • b • x) = 0
      rw [intervalIntegral.integral_congr (g := fun _ => 0) this]
      simp
    rw [heq, h7] at hpos
    exact lt_irrefl _ hpos
  -- the gauge
  let g : V → ℝ := fun x => sInf {s | 0 < s ∧ r (s⁻¹ • x) < 1 / 4}
  have hrs : ∀ x, ∀ s : ℝ, 0 < s → ContinuousAt (fun s : ℝ => r (s⁻¹ • x)) s := fun x s hs =>
    (hrc.comp (continuous_id.smul continuous_const) :
      Continuous fun u : ℝ => r (u • x)).continuousAt.comp (continuousAt_inv₀ hs.ne')
  have hbdd : ∀ x, BddBelow {s : ℝ | 0 < s ∧ r (s⁻¹ • x) < 1 / 4} := fun x =>
    ⟨0, fun s hs => hs.1.le⟩
  have hne : ∀ x, {s : ℝ | 0 < s ∧ r (s⁻¹ • x) < 1 / 4}.Nonempty := fun x => by
    have h1 : Tendsto (fun s : ℝ => r (s⁻¹ • x)) atTop (𝓝 (r ((0 : ℝ) • x))) :=
      (hrc.comp (continuous_id.smul continuous_const) :
        Continuous fun u : ℝ => r (u • x)).continuousAt.tendsto.comp tendsto_inv_atTop_zero
    rw [zero_smul, hr0] at h1
    obtain ⟨s, h2, h3⟩ := ((h1.eventually_lt_const (by norm_num : (0 : ℝ) < 1 / 4)).and
      (eventually_gt_atTop 0)).exists
    exact ⟨s, h3, h2⟩
  have hg0 : ∀ x, 0 ≤ g x := fun x => le_csInf (hne x) fun s hs => hs.1.le
  have hglt : ∀ x, ∀ s : ℝ, 0 < s → (g x < s ↔ r (s⁻¹ • x) < 1 / 4) := by
    intro x s hs
    constructor
    · intro h
      obtain ⟨s', ⟨h0, h1⟩, h2⟩ := (csInf_lt_iff (hbdd x) (hne x)).1 h
      exact (hrmono x _ _ (by positivity) (inv_anti₀ h0 h2.le)).trans_lt h1
    · intro h
      obtain ⟨s', h1, h2⟩ : ∃ s' < s, 0 < s' ∧ r (s'⁻¹ • x) < 1 / 4 := by
        have h3 := ((hrs x s hs).eventually_lt_const h).and (eventually_gt_nhds hs)
        obtain ⟨s', h4, h5⟩ := ((h3.filter_mono nhdsWithin_le_nhds).and
          (self_mem_nhdsWithin (s := Iio s))).exists
        exact ⟨s', h5, h4.2, h4.1⟩
      exact (csInf_le (hbdd x) h2).trans_lt h1
  have hggt : ∀ x, ∀ s : ℝ, 0 < s → (s < g x ↔ 1 / 4 < r (s⁻¹ • x)) := by
    intro x s hs
    constructor
    · intro h
      obtain ⟨s', h1, h2⟩ := exists_between h
      have hs' := hs.trans h1
      have h3 : 1 / 4 ≤ r (s'⁻¹ • x) := not_lt.1 fun h => h2.not_gt ((hglt x s' hs').2 h)
      exact h3.trans_lt (hrlt x _ _ (inv_pos.2 hs') (inv_strictAnti₀ hs h1)
        (lt_of_lt_of_le (by norm_num) h3))
    · intro h
      obtain ⟨s', h1, h2⟩ : ∃ s' > s, 1 / 4 < r (s'⁻¹ • x) := by
        have h3 := (hrs x s hs).eventually_const_lt h
        obtain ⟨s', h4, h5⟩ := ((h3.filter_mono nhdsWithin_le_nhds).and
          (self_mem_nhdsWithin (s := Ioi s))).exists
        exact ⟨s', h5, h4⟩
      exact lt_of_lt_of_le h1 (not_lt.1 fun h => h2.not_gt ((hglt x s' (hs.trans h1)).1 h))
  have hgc : Continuous g := continuous_iff_continuousAt.2 fun x₀ => by
    refine tendsto_order.2 ⟨fun a ha => ?_, fun a ha => ?_⟩
    · by_cases ha0 : a < 0
      · exact Eventually.of_forall fun x => ha0.trans_le (hg0 x)
      · obtain ⟨s, h1, h2⟩ := exists_between ha
        have hs := (not_lt.1 ha0).trans_lt h1
        have h3 := (hrc.comp (continuous_const_smul s⁻¹)).continuousAt.eventually_const_lt
          ((hggt x₀ s hs).1 h2)
        exact h3.mono fun x hx => h1.trans ((hggt x s hs).2 hx)
    · have hs := (hg0 x₀).trans_lt ha
      have h3 := (hrc.comp (continuous_const_smul a⁻¹)).continuousAt.eventually_lt_const
        ((hglt x₀ a hs).1 ha)
      exact h3.mono fun x hx => (hglt x a hs).2 hx
  have hrabs : ∀ (c : ℝ) x, r (|c| • x) = r (c • x) := fun c x => by
    rcases abs_choice c with h | h
    · rw [h]
    · rw [h, neg_smul, hrneg]
  refine ⟨g, ⟨hgc, hg0, fun c x => ?_⟩, fun x hx => ?_⟩
  · have key : ∀ s > 0, g (c • x) < s ↔ |c| * g x < s := fun s hs => by
      rw [hglt _ s hs]
      rcases eq_or_ne c 0 with rfl | hc
      · simp [hr0, hs]
      · have hc' := abs_pos.2 hc
        have h : r (s⁻¹ • c • x) = r ((s / |c|)⁻¹ • x) := by
          rw [smul_smul, ← hrabs, abs_mul, abs_of_pos (inv_pos.2 hs), inv_div, div_eq_inv_mul]
        rw [h, mul_comm, ← lt_div_iff₀ hc', hglt x _ (div_pos hs hc')]
    have h0 : 0 ≤ |c| * g x := mul_nonneg (abs_nonneg _) (hg0 x)
    refine le_antisymm (le_of_forall_gt fun s hs => ?_) (le_of_forall_gt fun s hs => ?_)
    · exact (key s (h0.trans_lt hs)).2 hs
    · exact (key s ((hg0 _).trans_lt hs)).1 hs
  · refine hrO x ?_
    have := (hglt x 1 one_pos).1 hx
    rwa [inv_one, one_smul] at this

end TopologyByExample.OpenProblems.Resolved.BasicHomogeneity
