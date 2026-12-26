/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
import TopologyByExample.OpenProblems.Resolved.TwoInvolutions
import TopologyByExample.OpenProblems.Resolved.WavePatterns
import Mathlib.Tactic

/-!
# Two involutions of a chainable continuum which are not conjugate

The continuum `X` is an arc approached by two rays. The map `h₁ = - id` and the involution `h₂`
which is `y ↦ - twist y` on the arc have the same fixed point set, a single point, and the same
set of least periods. Suppose that a homeomorphism `k` satisfies `k ∘ h₁ = h₂ ∘ k`. It maps the
arc onto itself, by a map `u` with `u (-y) = - twist (u y)`, and we may assume that it maps the
first ray onto itself. Far out on this ray the wave runs through `1, 1/2, 1, -1/2, 1` without
other turns, so `u` of these values is approximately such a pattern of the wave. If `u` is
increasing this gives `u (-1/2) = u (1/2) - 1` approximately, where `u (1/2)` is close to one of
the levels, but this contradicts `u (-1/2) = - twist (u (1/2))`. If `u` is decreasing the pattern
does not occur at all.

The question is a problem of Brechner, Lewis and Toledo in a list by Lewis.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.ZigzagPath

section Local

/-- Arbitrarily small connected neighbourhoods exist at the point. -/
private def Loc (q : X) : Prop := ∀ U ∈ 𝓝 q, ∃ V ∈ 𝓝 q, V ⊆ U ∧ IsPreconnected V

private theorem Loc.map (h : X ≃ₜ X) {q : X} (hq : Loc q) : Loc (h q) := by
  intro U hU
  obtain ⟨V, hV, hVU, hVc⟩ := hq (h ⁻¹' U) (h.continuous.continuousAt hU)
  exact ⟨h '' V, h.isOpenMap.image_mem_nhds hV, image_subset_iff.2 hVU,
    hVc.image _ h.continuous.continuousOn⟩

/-- The parametrisation of the first ray. -/
private noncomputable def ray (s : ℝ) : X := ⟨(pos |s|, wave |s|), right_mem (abs_nonneg s)⟩

private theorem continuous_ray : Continuous ray :=
  ((continuous_pos.comp continuous_abs).prodMk (continuous_wave.comp continuous_abs)).subtype_mk _

private theorem ray_val {s : ℝ} (h : 0 ≤ s) : (ray s).val = (pos s, wave s) := by
  change (pos |s|, wave |s|) = _
  rw [abs_of_nonneg h]

private theorem exists_ray {q : X} (h : 0 < q.val.1) :
    0 ≤ 1 / q.val.1 - 1 ∧ ray (1 / q.val.1 - 1) = q := by
  obtain ⟨s, hs, e⟩ := right_of_pos q.property h
  have : 1 / q.val.1 - 1 = s := by rw [e]; exact inv_pos_sub hs
  rw [this]
  exact ⟨hs, Subtype.ext ((ray_val hs).trans e.symm)⟩

private theorem loc_of_pos {q : X} (h : 0 < q.val.1) : Loc q := by
  intro U hU
  obtain ⟨hs, e⟩ := exists_ray h
  obtain ⟨δ, hδ, h1⟩ := Metric.mem_nhds_iff.1 (continuous_ray.continuousAt (e ▸ hU))
  refine ⟨ray '' Metric.ball (1 / q.val.1 - 1) δ, ?_, image_subset_iff.2 h1, ?_⟩
  · have hf : ContinuousAt (fun p : X ↦ p.val.1) q := by fun_prop
    have hc : ContinuousAt (fun p : X ↦ 1 / p.val.1 - 1) q :=
      (continuousAt_const.div hf h.ne').sub continuousAt_const
    filter_upwards [hc (Metric.ball_mem_nhds _ hδ), hf.eventually (lt_mem_nhds h)] with p hp hp'
    exact ⟨_, hp, (exists_ray hp').2⟩
  · rw [Real.ball_eq_Ioo]
    exact isPreconnected_Ioo.image _ continuous_ray.continuousOn

private theorem not_loc {q : X} (h : q.val.1 = 0) : ¬ Loc q := by
  intro hq
  obtain ⟨⟨x, y⟩, hqX⟩ := q
  obtain rfl : x = 0 := h
  have hy : y ∈ Icc (-1 : ℝ) 1 := abs_le.1 hqX.1.2
  obtain ⟨V, hV, hVU, hVc⟩ := hq {p | |p.val.2 - y| < 1 / 2} (by
    refine IsOpen.mem_nhds (isOpen_lt (by fun_prop) continuous_const) ?_
    change |y - y| < 1 / 2
    norm_num)
  choose s hs hsy using exists_wave_eq hy
  have hs0 (n : ℕ) : 0 ≤ s n := (by positivity : (0 : ℝ) ≤ 12 * n).trans (hs n)
  have ht : Tendsto (fun n ↦ ray (s n)) atTop (𝓝 ⟨(0, y), hqX⟩) := by
    rw [tendsto_subtype_rng]
    exact (tendsto_right hs hsy).congr fun n ↦ (ray_val (hs0 n)).symm
  obtain ⟨n, hn⟩ := (ht.eventually hV).exists
  obtain ⟨z, hz, hzy⟩ : ∃ z ∈ Icc (-1 : ℝ) 1, 1 / 2 ≤ |z - y| := by
    rcases le_total 0 y with h | h
    · exact ⟨-1, by norm_num, le_abs.2 (Or.inr (by linarith))⟩
    · exact ⟨1, by norm_num, le_abs.2 (Or.inl (by linarith))⟩
  obtain ⟨m, hm⟩ := exists_nat_gt (s n)
  obtain ⟨r, hr, hrz⟩ := exists_wave_eq hz m
  have hm0 : (0 : ℝ) ≤ m := Nat.cast_nonneg m
  have hr0 : 0 ≤ r := by linarith
  have h1 : pos r < pos (s n) := by
    have := hs0 n
    rw [pos_of_nonneg hr0, pos_of_nonneg this]
    exact one_div_lt_one_div_of_lt (by linarith) (by linarith)
  have h2 := (hVc.image (fun p : X ↦ p.val.1) (by fun_prop)).ordConnected.out
    ⟨_, mem_of_mem_nhds hV, rfl⟩ ⟨_, hn, rfl⟩
  obtain ⟨p, hp, hpr⟩ := h2 ⟨(pos_pos r).le, by
    change pos r ≤ (ray (s n)).val.1
    rw [ray_val (hs0 n)]
    exact h1.le⟩
  change p.val.1 = pos r at hpr
  have h3 : p.val.2 = z := by
    rw [p.property.2.1 (hpr ▸ pos_pos r), hpr, inv_pos_sub hr0, hrz]
  have h4 : |p.val.2 - y| < 1 / 2 := hVU hp
  rw [h3] at h4
  linarith

private theorem fst_eq_zero (h : X ≃ₜ X) (g : X ≃ₜ X) (hg : ∀ q : X, (g q).val = -q.val) {q : X}
    (hq : q.val.1 = 0) : (h q).val.1 = 0 := by
  by_contra h0
  have h1 : Loc (h q) := by
    rcases lt_or_gt_of_ne h0 with h1 | h1
    · have h2 : Loc (g (h q)) := loc_of_pos (by rw [hg]; exact neg_pos.2 h1)
      have h3 := h2.map g
      rwa [show g (g (h q)) = h q from Subtype.ext (by rw [hg, hg, neg_neg])] at h3
    · exact loc_of_pos h1
  have h2 := h1.map h.symm
  rw [h.symm_apply_apply] at h2
  exact not_loc hq h2

end Local

/-- The involution `- id`. -/
private noncomputable def flip : X ≃ₜ X where
  toFun q := ⟨-q.val, neg_mem q.property⟩
  invFun q := ⟨-q.val, neg_mem q.property⟩
  left_inv q := Subtype.ext (neg_neg q.val)
  right_inv q := Subtype.ext (neg_neg q.val)
  continuous_toFun := by fun_prop
  continuous_invFun := by fun_prop

private theorem flip_val (q : X) : (flip q).val = -q.val := rfl

private theorem flip_flip (q : X) : flip (flip q) = q := Subtype.ext (neg_neg q.val)

/-- The parametrisation of the arc. -/
private noncomputable def mid (y : ℝ) : X :=
  ⟨(0, projIcc (-1 : ℝ) 1 (by norm_num) y), mid_mem (projIcc (-1 : ℝ) 1 (by norm_num) y).property⟩

private theorem continuous_mid : Continuous mid :=
  (continuous_const.prodMk (continuous_subtypeVal.comp continuous_projIcc)).subtype_mk _

private theorem mid_val {y : ℝ} (h : y ∈ Icc (-1 : ℝ) 1) : (mid y).val = (0, y) := by
  change ((0 : ℝ), ((projIcc (-1 : ℝ) 1 (by norm_num) y : Icc (-1 : ℝ) 1) : ℝ)) = _
  rw [projIcc_of_mem _ h]

private theorem mid_fst (y : ℝ) : (mid y).val.1 = 0 := rfl

private theorem eq_mid {q : X} (h : q.val.1 = 0) : q.val.2 ∈ Icc (-1 : ℝ) 1 ∧ q = mid q.val.2 := by
  have h1 : q.val.2 ∈ Icc (-1 : ℝ) 1 := abs_le.1 q.property.1.2
  exact ⟨h1, Subtype.ext ((Prod.ext h rfl : q.val = (0, q.val.2)).trans (mid_val h1).symm)⟩

private theorem dist_ray_mid {s : ℝ} (h : 0 ≤ s) : dist (ray s) (mid (wave s)) = pos s := by
  rw [Subtype.dist_eq, ray_val h, mid_val (wave_mem h), Prod.dist_eq, dist_self, Real.dist_eq,
    sub_zero, abs_of_pos (pos_pos s), max_eq_left (pos_pos s).le]

section Conjugate

variable {h k : X ≃ₜ X}

/-- The values of the wave on the pattern at the beginning of a block with level `1/2`. -/
private theorem wave_half {i : ℕ} (hi : expo i = 0) :
    wave (12 * i + 0) = 1 ∧ wave (12 * i + 1 / 2) = 1 / 2 ∧ wave (12 * i + 1) = 1 ∧
    wave (12 * i + 5 / 2) = -1 / 2 ∧ wave (12 * i + 4) = 1 ∧
    (∀ s ∈ Icc (12 * (i : ℝ) + 0) (12 * i + 1), 1 / 2 ≤ wave s) ∧
    ∀ s ∈ Icc (12 * (i : ℝ) + 1) (12 * i + 4), -1 / 2 ≤ wave s := by
  have h1 : (1 / 2 : ℝ) ≤ 1 := by norm_num
  have h2 (t : ℝ) (h0 : 0 ≤ t) (h1 : t ≤ 12) : wave (12 * i + t) = zig (1 / 2) t := by
    rw [wave_add i h0 h1, hi, ex_zero]
  refine ⟨?_, ?_, ?_, ?_, ?_, fun s hs ↦ ?_, fun s hs ↦ ?_⟩
  · rw [h2 _ le_rfl (by norm_num), zig_zero h1]
  · rw [h2 _ (by norm_num) (by norm_num), zig_one h1 (by norm_num) (by norm_num)]; norm_num
  · rw [h2 _ (by norm_num) (by norm_num), zig_two h1 (by norm_num) (by norm_num)]; norm_num
  · rw [h2 _ (by norm_num) (by norm_num), zig_three h1 (by norm_num) (by norm_num)]; norm_num
  · rw [h2 _ (by norm_num) (by norm_num), zig_four h1 (by norm_num) (by norm_num)]; norm_num
  · have h3 := h2 (s - 12 * i) (by linarith [hs.1]) (by linarith [hs.2])
    rw [add_sub_cancel] at h3
    rw [h3]
    rcases le_total (s - 12 * i) (1 / 2) with h | h
    · rw [zig_one h1 (by linarith [hs.1]) (by linarith)]; linarith
    · rw [zig_two h1 (by linarith) (by linarith [hs.2])]; linarith
  · have h3 := h2 (s - 12 * i) (by linarith [hs.1]) (by linarith [hs.2])
    rw [add_sub_cancel] at h3
    rw [h3]
    rcases le_total (s - 12 * i) (5 / 2) with h | h
    · rw [zig_three h1 (by linarith [hs.1]) (by linarith)]; linarith
    · rw [zig_four h1 (by linarith) (by linarith [hs.2])]; linarith

/-- A conjugation which maps the first ray to itself induces a reparametrisation. -/
private theorem exists_param (hk0 : ∀ s, 0 ≤ s → 0 < (k (ray s)).val.1) (N : ℕ) {ε : ℝ}
    (hε : 0 < ε) : ∃ (i : ℕ) (η : ℝ → ℝ), expo i = 0 ∧ N ≤ i ∧
      StrictMonoOn η (Ici 0) ∧ ContinuousOn η (Ici 0) ∧
      (∀ s, 12 * (i : ℝ) ≤ s → 12 ≤ η s) ∧
      ∀ s, 12 * (i : ℝ) ≤ s → |wave (η s) - (k (mid (wave s))).val.2| < ε := by
  have huc := CompactSpace.uniformContinuous_of_continuous k.continuous
  have key {ε : ℝ} (hε : 0 < ε) : ∃ M : ℝ, 0 ≤ M ∧ ∀ s, M ≤ s →
      dist (k (ray s)) (k (mid (wave s))) < ε := by
    obtain ⟨δ, hδ, h1⟩ := Metric.uniformContinuous_iff.1 huc ε hε
    obtain ⟨M, hM⟩ := Metric.tendsto_atTop.1 tendsto_pos δ hδ
    refine ⟨max M 0, le_max_right _ _, fun s hs ↦ h1 ?_⟩
    have hs0 : 0 ≤ s := (le_max_right _ _).trans hs
    have h2 := hM s ((le_max_left _ _).trans hs)
    rw [dist_zero_right, Real.norm_of_nonneg (pos_pos s).le] at h2
    rwa [dist_ray_mid hs0]
  let η : ℝ → ℝ := fun s ↦ 1 / (k (ray s)).val.1 - 1
  have hη {s : ℝ} (hs : 0 ≤ s) : 0 ≤ η s ∧ ray (η s) = k (ray s) := exists_ray (hk0 s hs)
  have hηc : ContinuousOn η (Ici 0) := by
    have h1 : Continuous fun s ↦ (k (ray s)).val.1 :=
      continuous_fst.comp (continuous_subtypeVal.comp (k.continuous.comp continuous_ray))
    exact (continuousOn_const.div h1.continuousOn fun s hs ↦ (hk0 s hs).ne').sub continuousOn_const
  have hηi : InjOn η (Ici 0) := by
    intro s hs t ht hst
    have h1 : k (ray s) = k (ray t) := by rw [← (hη hs).2, ← (hη ht).2, hst]
    have h2 := congrArg (fun q : X ↦ 1 / q.val.1 - 1) (k.injective h1)
    simpa only [ray_val hs, ray_val ht, inv_pos_sub (mem_Ici.1 hs), inv_pos_sub (mem_Ici.1 ht)]
      using h2
  have hbig : ∃ M : ℝ, 0 ≤ M ∧ ∀ s, M ≤ s → 12 ≤ η s ∧ η 0 < η s := by
    have hc : 0 < 1 / (13 + η 0) := by
      have := (hη le_rfl).1
      positivity
    obtain ⟨M, hM0, hM⟩ := key hc
    refine ⟨M, hM0, fun s hs ↦ ?_⟩
    have h1 := hM s hs
    rw [Subtype.dist_eq, Prod.dist_eq, max_lt_iff, Real.dist_eq,
      fst_eq_zero k flip flip_val (mid_fst _), sub_zero, abs_of_pos (hk0 s (hM0.trans hs))] at h1
    have h2 : 13 + η 0 < 1 / (k (ray s)).val.1 := by
      rw [lt_one_div (by have := (hη le_rfl).1; positivity) (hk0 s (hM0.trans hs))]
      exact h1.1
    have h3 := (hη le_rfl).1
    have h4 : η s = 1 / (k (ray s)).val.1 - 1 := rfl
    constructor <;> linarith
  obtain ⟨M₁, hM₁0, hM₁⟩ := hbig
  obtain ⟨M₂, hM₂0, hM₂⟩ := key hε
  have hηm : StrictMonoOn η (Ici 0) := by
    intro s hs t ht hst
    obtain ⟨b, hb1, hb2⟩ : ∃ b, t < b ∧ M₁ ≤ b := ⟨max (t + 1) M₁, by
      exact lt_of_lt_of_le (by linarith) (le_max_left _ _), le_max_right _ _⟩
    have hb0 : 0 ≤ b := (mem_Ici.1 ht).trans hb1.le
    have hsub : Icc 0 b ⊆ Ici (0 : ℝ) := fun x hx ↦ hx.1
    rcases (hηc.mono hsub).strictMonoOn_of_injOn_Icc' hb0 (hηi.mono hsub) with h | h
    · exact h ⟨hs, by linarith⟩ ⟨ht, hb1.le⟩ hst
    · have h1 := h.antitoneOn ⟨le_rfl, hb0⟩ ⟨hb0, le_rfl⟩ hb0
      exact absurd (hM₁ b hb2).2 (not_lt.2 h1)
  obtain ⟨m, hm⟩ := exists_nat_ge (max M₁ M₂)
  obtain ⟨i, hi, hi0⟩ := exists_expo_zero (max m N)
  have hi' : max M₁ M₂ ≤ 12 * i := by
    have : (m : ℝ) ≤ i := by exact_mod_cast (le_max_left _ _).trans hi
    linarith [(Nat.cast_nonneg i : (0 : ℝ) ≤ i)]
  refine ⟨i, η, hi0, (le_max_right _ _).trans hi, hηm, hηc,
    fun s hs ↦ (hM₁ s ((le_max_left _ _).trans (hi'.trans hs))).1, fun s hs ↦ ?_⟩
  have hs1 : M₂ ≤ s := (le_max_right _ _).trans (hi'.trans hs)
  have h1 := hM₂ s hs1
  have h2 := hη (hM₂0.trans hs1)
  rw [Subtype.dist_eq, Prod.dist_eq, max_lt_iff, Real.dist_eq, Real.dist_eq, ← h2.2,
    ray_val h2.1] at h1
  exact h1.2

private theorem not_conj (hh : ∀ y (hy : y ∈ Icc (-1 : ℝ) 1),
    (h ⟨(0, y), mid_mem hy⟩).val = (0, -twist y)) (hk : ∀ q, k (flip q) = h (k q))
    (hk0 : ∀ s, 0 ≤ s → 0 < (k (ray s)).val.1) : False := by
  let u : ℝ → ℝ := fun y ↦ (k (mid y)).val.2
  have hu0 (y : ℝ) : (k (mid y)).val.1 = 0 := fst_eq_zero k flip flip_val (mid_fst y)
  have hum (y : ℝ) : u y ∈ Icc (-1 : ℝ) 1 ∧ k (mid y) = mid (u y) := eq_mid (hu0 y)
  have huc : Continuous u :=
    continuous_snd.comp (continuous_subtypeVal.comp (k.continuous.comp continuous_mid))
  have hinj : InjOn u (Icc (-1) 1) := by
    intro y hy z hz e
    have h1 : k (mid y) = k (mid z) := by rw [(hum y).2, (hum z).2, e]
    have h2 := congrArg (fun q : X ↦ q.val.2) (k.injective h1)
    simpa only [mid_val hy, mid_val hz] using h2
  have hsurj {z : ℝ} (hz : z ∈ Icc (-1 : ℝ) 1) : ∃ w ∈ Icc (-1 : ℝ) 1, u w = z := by
    obtain ⟨h1, h2⟩ := eq_mid (fst_eq_zero k.symm flip flip_val (mid_fst z))
    refine ⟨_, h1, ?_⟩
    change (k (mid _)).val.2 = z
    rw [← h2, k.apply_symm_apply, mid_val hz]
  have hrel {y : ℝ} (hy : y ∈ Icc (-1 : ℝ) 1) : u (-y) = -twist (u y) := by
    have hy' : -y ∈ Icc (-1 : ℝ) 1 := ⟨by linarith [hy.2], by linarith [hy.1]⟩
    have h1 : flip (mid y) = mid (-y) := by
      refine Subtype.ext ?_
      rw [flip_val, mid_val hy, mid_val hy']
      simp
    have h2 := hk (mid y)
    rw [h1, (hum y).2] at h2
    have h3 : (h (mid (u y))).val = (0, -twist (u y)) := by
      rw [← hh (u y) (hum y).1]
      exact congrArg (fun q ↦ (h q).val) (Subtype.ext (mid_val (hum y).1))
    exact congrArg Prod.snd ((congrArg Subtype.val h2).trans h3)
  have hzero : u 0 = 0 := by
    have h1 := hrel (y := 0) (by norm_num)
    rw [neg_zero] at h1
    rcases lt_trichotomy (u 0) 0 with h2 | h2 | h2
    · have := twist_nonpos (hum 0).1.1 h2.le
      linarith
    · exact h2
    · have := twist_nonneg h2.le
      linarith
  have m1 : (1 : ℝ) ∈ Icc (-1 : ℝ) 1 := by norm_num
  have m1' : (-1 : ℝ) ∈ Icc (-1 : ℝ) 1 := by norm_num
  have mh : (1 / 2 : ℝ) ∈ Icc (-1 : ℝ) 1 := by norm_num
  have mh' : (-1 / 2 : ℝ) ∈ Icc (-1 : ℝ) 1 := by norm_num
  have m0 : (0 : ℝ) ∈ Icc (-1 : ℝ) 1 := by norm_num
  have hy : u (-1 / 2) = -twist (u (1 / 2)) := by rw [← hrel mh]; congr 1; norm_num
  have range {i : ℕ} {η : ℝ → ℝ} (hηc : ContinuousOn η (Ici 0)) {a b s' : ℝ}
      (ha : 12 * (i : ℝ) ≤ a) (hab : a ≤ b) (hs' : s' ∈ Icc (η a) (η b)) :
      ∃ s ∈ Icc a b, 12 * (i : ℝ) ≤ s ∧ η s = s' := by
    have ha0 : 0 ≤ a := le_trans (by positivity) ha
    obtain ⟨s, hs, e⟩ := intermediate_value_Icc hab
      (hηc.mono fun x hx ↦ ha0.trans hx.1) hs'
    exact ⟨s, hs, ha.trans hs.1, e⟩
  rcases huc.continuousOn.strictMonoOn_of_injOn_Icc' (by norm_num) hinj with hm | hm
  · have hu1 : u 1 = 1 := by
      obtain ⟨w, hw, e⟩ := hsurj m1
      have h1 := hm.monotoneOn hw m1 hw.2
      rw [e] at h1
      exact le_antisymm (hum 1).1.2 h1
    have x0 : 0 < u (1 / 2) := hzero ▸ hm m0 mh (by norm_num)
    have x1 : u (1 / 2) < 1 := (hm mh m1 (by norm_num)).trans_eq hu1
    have y0 : u (-1 / 2) < 0 := by
      have := hm mh' m0 (by norm_num)
      rwa [hzero] at this
    have y1 : -1 < u (-1 / 2) := lt_of_le_of_lt (hum _).1.1 (hm m1' mh' (by norm_num))
    obtain ⟨x, hx⟩ : ∃ x, x = u (1 / 2) := ⟨_, rfl⟩
    obtain ⟨y, hy'⟩ : ∃ y, y = u (-1 / 2) := ⟨_, rfl⟩
    rw [← hx] at x0 x1 hy
    rw [← hy'] at y0 y1 hy
    obtain ⟨ε, hε, e1, e2, e3, e4⟩ : ∃ ε : ℝ, 0 < ε ∧ ε ≤ 1 / 100 ∧ ε ≤ (1 - x) / 5 ∧
        ε ≤ -y / 2 ∧ ε ≤ (1 + y) / 2 := by
      refine ⟨min (1 / 100) (min ((1 - x) / 5) (min (-y / 2) ((1 + y) / 2))), ?_,
        min_le_left _ _, (min_le_right _ _).trans (min_le_left _ _),
        (min_le_right _ _).trans ((min_le_right _ _).trans (min_le_left _ _)),
        (min_le_right _ _).trans ((min_le_right _ _).trans (min_le_right _ _))⟩
      refine lt_min (by norm_num) (lt_min (by linarith) (lt_min (by linarith) (by linarith)))
    obtain ⟨i, η, hi, -, hηm, hηc, hη12, hηw⟩ := exists_param hk0 0 hε
    obtain ⟨w0, w1, w2, w3, w4, W1, W2⟩ := wave_half hi
    have hi0 : (0 : ℝ) ≤ 12 * i := by positivity
    have ap {t : ℝ} (ht : 0 ≤ t) := abs_lt.1 (hηw (12 * i + t) (by linarith))
    have a0 := ap (t := 0) le_rfl
    have a1 := ap (t := 1 / 2) (by norm_num)
    have a2 := ap (t := 1) (by norm_num)
    have a3 := ap (t := 5 / 2) (by norm_num)
    have a4 := ap (t := 4) (by norm_num)
    rw [w0] at a0; rw [w1] at a1; rw [w2] at a2; rw [w3] at a3; rw [w4] at a4
    change -ε < _ - u 1 ∧ _ - u 1 < ε at a0 a2 a4
    change -ε < _ - u (1 / 2) ∧ _ - u (1 / 2) < ε at a1
    change -ε < _ - u (-1 / 2) ∧ _ - u (-1 / 2) < ε at a3
    rw [hu1] at a0 a2 a4
    rw [← hx] at a1
    rw [← hy'] at a3
    obtain ⟨j, j1, j2⟩ := pattern_right (x := x) (y := y) (hη12 (12 * i + 0) (by linarith)) hε
      (hηm (by change (0 : ℝ) ≤ _; linarith) (by change (0 : ℝ) ≤ _; linarith)
        (by linarith : 12 * (i : ℝ) + 0 < 12 * i + 1 / 2))
      (hηm (by change (0 : ℝ) ≤ _; linarith) (by change (0 : ℝ) ≤ _; linarith)
        (by linarith : 12 * (i : ℝ) + 1 / 2 < 12 * i + 1))
      (hηm (by change (0 : ℝ) ≤ _; linarith) (by change (0 : ℝ) ≤ _; linarith)
        (by linarith : 12 * (i : ℝ) + 1 < 12 * i + 5 / 2))
      (hηm (by change (0 : ℝ) ≤ _; linarith) (by change (0 : ℝ) ≤ _; linarith)
        (by linarith : 12 * (i : ℝ) + 5 / 2 < 12 * i + 4))
      x0 (by linarith) (by linarith) (by linarith) (by linarith) (by linarith [a0.1])
      (by linarith [a1.2]) (by linarith [a2.1]) (by linarith [a3.2]) (by linarith [a4.1])
      (fun s' hs' ↦ by
        obtain ⟨s, hs, hs0, rfl⟩ := range (i := i) hηc (by linarith) (by linarith) hs'
        have b1 := (abs_lt.1 (hηw s hs0)).1
        have b2 : u (1 / 2) ≤ u (wave s) :=
          hm.monotoneOn mh (wave_mem (hi0.trans hs0)) (W1 s hs)
        change -ε < _ - u (wave s) at b1
        linarith)
      (fun s' hs' ↦ by
        obtain ⟨s, hs, hs0, rfl⟩ := range (i := i) hηc (by linarith) (by linarith) hs'
        have b1 := (abs_lt.1 (hηw s hs0)).1
        have b2 : u (-1 / 2) ≤ u (wave s) :=
          hm.monotoneOn mh' (wave_mem (hi0.trans hs0)) (W2 s hs)
        change -ε < _ - u (wave s) at b1
        linarith)
    rw [abs_le] at j1 j2
    rw [twist_of_nonneg x0.le] at hy
    have hy2 : y * (1 + x) = -(2 * x) := by
      rw [hy]; field_simp
    rcases ex_cases j with h1 | h1 <;> nlinarith [j1.1, j1.2, j2.1, j2.2]
  · have hu1 : u 1 = -1 := by
      obtain ⟨w, hw, e⟩ := hsurj m1'
      have h1 := hm.antitoneOn hw m1 hw.2
      rw [e] at h1
      exact le_antisymm h1 (hum 1).1.1
    have x0 : u (1 / 2) < 0 := by
      have := hm m0 mh (by norm_num)
      rwa [hzero] at this
    have x1 : -1 < u (1 / 2) := hu1.symm.trans_lt (hm mh m1 (by norm_num))
    have y0 : 0 < u (-1 / 2) := hzero ▸ hm mh' m0 (by norm_num)
    have y1 : u (-1 / 2) < 1 := lt_of_lt_of_le (hm m1' mh' (by norm_num)) (hum _).1.2
    obtain ⟨x, hx⟩ : ∃ x, x = u (1 / 2) := ⟨_, rfl⟩
    obtain ⟨y, hy'⟩ : ∃ y, y = u (-1 / 2) := ⟨_, rfl⟩
    rw [← hx] at x0 x1
    rw [← hy'] at y0 y1
    obtain ⟨ε, hε, e1, e2, e3, e4⟩ : ∃ ε : ℝ, 0 < ε ∧ ε ≤ 1 / 100 ∧ ε ≤ (1 + x) / 5 ∧
        ε ≤ y / 2 ∧ ε ≤ min ((1 - y) / 2) (-x / 2) := by
      refine ⟨min (1 / 100) (min ((1 + x) / 5) (min (y / 2) (min ((1 - y) / 2) (-x / 2)))), ?_,
        min_le_left _ _, (min_le_right _ _).trans (min_le_left _ _),
        (min_le_right _ _).trans ((min_le_right _ _).trans (min_le_left _ _)),
        (min_le_right _ _).trans ((min_le_right _ _).trans (min_le_right _ _))⟩
      exact lt_min (by norm_num) (lt_min (by linarith) (lt_min (by linarith)
        (lt_min (by linarith) (by linarith))))
    have e5 := e4.trans (min_le_left _ _)
    have e6 := e4.trans (min_le_right _ _)
    obtain ⟨i, η, hi, -, hηm, hηc, hη12, hηw⟩ := exists_param hk0 0 hε
    obtain ⟨w0, w1, w2, w3, w4, W1, W2⟩ := wave_half hi
    have hi0 : (0 : ℝ) ≤ 12 * i := by positivity
    have ap {t : ℝ} (ht : 0 ≤ t) := abs_lt.1 (hηw (12 * i + t) (by linarith))
    have a0 := ap (t := 0) le_rfl
    have a1 := ap (t := 1 / 2) (by norm_num)
    have a2 := ap (t := 1) (by norm_num)
    have a3 := ap (t := 5 / 2) (by norm_num)
    have a4 := ap (t := 4) (by norm_num)
    rw [w0] at a0; rw [w1] at a1; rw [w2] at a2; rw [w3] at a3; rw [w4] at a4
    change -ε < _ - u 1 ∧ _ - u 1 < ε at a0 a2 a4
    change -ε < _ - u (1 / 2) ∧ _ - u (1 / 2) < ε at a1
    change -ε < _ - u (-1 / 2) ∧ _ - u (-1 / 2) < ε at a3
    rw [hu1] at a0 a2 a4
    rw [← hx] at a1
    rw [← hy'] at a3
    refine pattern_left (x := x) (y := y) (s₀ := η (12 * i + 0)) (s₁ := η (12 * i + 1 / 2))
      (s₂ := η (12 * i + 1)) (s₃ := η (12 * i + 5 / 2)) (s₄ := η (12 * i + 4))
      (by linarith [hη12 (12 * i + 0) (by linarith)]) hε
      (hηm (by change (0 : ℝ) ≤ _; linarith) (by change (0 : ℝ) ≤ _; linarith) (by linarith))
      (hηm (by change (0 : ℝ) ≤ _; linarith) (by change (0 : ℝ) ≤ _; linarith) (by linarith))
      (hηm (by change (0 : ℝ) ≤ _; linarith) (by change (0 : ℝ) ≤ _; linarith) (by linarith))
      (hηm (by change (0 : ℝ) ≤ _; linarith) (by change (0 : ℝ) ≤ _; linarith) (by linarith))
      (by linarith) (by linarith) (by linarith) (by linarith) (by linarith) (by linarith [a0.2])
      (by linarith [a1.1]) (by linarith [a2.2]) (by linarith [a3.1]) (by linarith [a4.2])
      (fun s' hs' ↦ ?_) (fun s' hs' ↦ ?_)
    · obtain ⟨s, hs, hs0, rfl⟩ := range (i := i) hηc (by linarith) (by linarith) hs'
      have b1 := (abs_lt.1 (hηw s hs0)).2
      have b2 : u (wave s) ≤ u (1 / 2) :=
        hm.antitoneOn mh (wave_mem (hi0.trans hs0)) (W1 s hs)
      change _ - u (wave s) < ε at b1
      linarith
    · obtain ⟨s, hs, hs0, rfl⟩ := range (i := i) hηc (by linarith) (by linarith) hs'
      have b1 := (abs_lt.1 (hηw s hs0)).2
      have b2 : u (wave s) ≤ u (-1 / 2) :=
        hm.antitoneOn mh' (wave_mem (hi0.trans hs0)) (W2 s hs)
      change _ - u (wave s) < ε at b1
      linarith

end Conjugate

/-- The least periods of an involution with a fixed point and a point which is not fixed. -/
private theorem periods {h : X ≃ₜ X} (hi : ∀ q, h (h q) = q) (hf : ∃ q, h q = q)
    (hn : ∃ q, h q ≠ q) (k : ℕ) (hk : 0 < k) :
    (∃ x : X, (h : X → X)^[k] x = x ∧ ∀ j, 0 < j → j < k → (h : X → X)^[j] x ≠ x) ↔
      k = 1 ∨ k = 2 := by
  constructor
  · rintro ⟨x, -, hx⟩
    by_contra! hc
    exact hx 2 (by norm_num) (by omega) (hi x)
  · rintro (rfl | rfl)
    · obtain ⟨q, hq⟩ := hf
      exact ⟨q, hq, fun j h0 h1 ↦ by omega⟩
    · obtain ⟨q, hq⟩ := hn
      refine ⟨q, hi q, fun j h0 h1 ↦ ?_⟩
      obtain rfl : j = 1 := by omega
      exact hq

/-- There is a chainable continuum with two involutions which have the same fixed point set and
the same least periods, and are not conjugate. -/
public theorem op4038 : PearlTopologyProceedings2.Lewis1ChainableTwoNonConjugatePeriodicHomeos := by
  obtain ⟨h, hi, hp, hn, hm⟩ := exists_involution
  have h0 : ((0 : ℝ), (0 : ℝ)) ∈ X := mid_mem (by norm_num)
  have e1 (q : X) : flip q = q ↔ q = ⟨(0, 0), h0⟩ := by
    constructor
    · intro e
      have e2 := congrArg Subtype.val e
      rw [flip_val] at e2
      have e3 := congrArg Prod.fst e2
      have e4 := congrArg Prod.snd e2
      change -q.val.1 = q.val.1 at e3
      change -q.val.2 = q.val.2 at e4
      exact Subtype.ext (Prod.ext (by change q.val.1 = 0; linarith)
        (by change q.val.2 = 0; linarith))
    · rintro rfl
      exact Subtype.ext (by rw [flip_val]; simp)
  have e2 (q : X) : h q = q ↔ q = ⟨(0, 0), h0⟩ := by
    constructor
    · intro e
      rcases lt_trichotomy q.val.1 0 with hq | hq | hq
      · have := hn q hq
        rw [e] at this
        linarith
      · obtain ⟨h1, h2⟩ := eq_mid hq
        have h3 : (h q).val = (0, -twist q.val.2) := by
          rw [← hm _ h1]
          exact congrArg (fun q ↦ (h q).val) (Subtype.ext (Prod.ext hq rfl))
        rw [e] at h3
        have h4 : q.val.2 = -twist q.val.2 := congrArg Prod.snd h3
        refine Subtype.ext (Prod.ext hq ?_)
        change q.val.2 = 0
        rcases lt_trichotomy q.val.2 0 with h5 | h5 | h5
        · have := twist_nonpos h1.1 h5.le
          linarith
        · exact h5
        · have := twist_nonneg h5.le
          linarith
      · have := hp q hq
        rw [e] at this
        linarith
    · rintro rfl
      refine Subtype.ext ?_
      rw [hm 0 (by norm_num), twist_zero, neg_zero]
  have hne : (⟨_, mid_mem (y := 1) (by norm_num)⟩ : X) ≠ ⟨(0, 0), h0⟩ := by
    intro e
    have := congrArg (fun q : X ↦ q.val.2) e
    norm_num at this
  refine ⟨X, inferInstance, 2, flip, h, by norm_num, isChainable_X, flip_flip, hi, ?_,
    fun k hk ↦ ?_, ?_⟩
  · ext q
    exact (e1 q).trans (e2 q).symm
  · rw [periods flip_flip ⟨_, (e1 _).2 rfl⟩ ⟨_, fun e ↦ hne ((e1 _).1 e)⟩ k hk,
      periods hi ⟨_, (e2 _).2 rfl⟩ ⟨_, fun e ↦ hne ((e2 _).1 e)⟩ k hk]
  · rintro ⟨k, hk⟩
    have hray (s : ℝ) : (k (ray s)).val.1 ≠ 0 := by
      intro h1
      have h2 := fst_eq_zero k.symm flip flip_val h1
      rw [k.symm_apply_apply] at h2
      exact (pos_pos _).ne' h2
    have hc : Continuous fun s ↦ (k (ray s)).val.1 :=
      continuous_fst.comp (continuous_subtypeVal.comp (k.continuous.comp continuous_ray))
    have hsign : (∀ s, 0 < (k (ray s)).val.1) ∨ ∀ s, (k (ray s)).val.1 < 0 := by
      by_contra! hcon
      obtain ⟨⟨s, hs⟩, t, ht⟩ := hcon
      obtain ⟨r, hr⟩ := mem_range_of_exists_le_of_exists_ge hc ⟨s, hs⟩ ⟨t, ht⟩
      exact hray r hr
    rcases hsign with h1 | h1
    · exact not_conj hm hk fun s _ ↦ h1 s
    · refine not_conj (k := flip.trans k) hm (fun q ↦ ?_) fun s _ ↦ ?_
      · change k (flip (flip q)) = h (k (flip q))
        rw [hk (flip q)]
      · change 0 < (k (flip (ray s))).val.1
        rw [hk]
        exact hn _ (h1 s)

end TopologyByExample.OpenProblems.Resolved.ZigzagPath
