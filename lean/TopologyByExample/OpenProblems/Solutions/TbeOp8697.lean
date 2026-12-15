/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.Theorems.ArcConnectedExamples
public import TopologyByExample.Theorems.ArcPathTools
public import TopologyByExample.Theorems.ArcJoining
public import TopologyByExample.Theorems.LocalArcBasics
public import TopologyByExample.Theorems.WeakOnePoint
public import TopologyByExample.Theorems.KCSquare
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Topology.Compactification.OnePoint.Basic

/-!
# A locally arc connected space with unique sequential limits without KC square (TBE-OP-8697)

There is a locally arc connected space with unique sequential limits that does not have a KC
square.

Let `H ⊆ ℂ` consist of `0` and the open segments `{t (1 + i / (n + 1)) | 0 < t < 1}`, `n ∈ ℕ`: a
fan of spines whose directions converge to the missing spine along the real axis. The space is the
one-point compactification `H ∪ {∞}`.

* `H` is not locally compact at `0`: the points `c (1 + i / (n + 1))` of a small neighbourhood
  of `0` converge in `ℂ` to the point `c ∉ H`. Hence the compact space `H ∪ {∞}` is not Hausdorff,
  and so its square is not KC.
* `H` is Hausdorff, hence KC, so its one-point compactification has unique sequential limits.
* Local arc connectedness. At `0`, the traces of the balls on `H` are unions of segments through
  `0`; at another point, a small convex neighbourhood meets `H` in an open segment of its spine. At
  `∞`, a neighbourhood contains the complement of a compact `K ⊆ H`; enlarge `K` to the compact
  set `{s z | z ∈ K ∪ {0}, 0 ≤ s ≤ 1}`. The rest of `H` is then closed upwards along each spine,
  so each of its points runs up its spine to `∞`, and two points on different spines are joined
  through `∞`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology OnePoint

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8697

namespace SpineFan

/-- The point at parameter `t` of the `n`th spine. -/
def sp (n : ℕ) (t : ℝ) : ℂ := ⟨t, t / (n + 1)⟩

@[simp] theorem sp_re (n : ℕ) (t : ℝ) : (sp n t).re = t := rfl

@[simp] theorem sp_im (n : ℕ) (t : ℝ) : (sp n t).im = t / (n + 1) := rfl

theorem sp_eq_smul (n : ℕ) (t : ℝ) : sp n t = t • sp n 1 := by
  apply Complex.ext <;> simp [sp, div_eq_mul_inv]

theorem sp_zero (n : ℕ) : sp n 0 = 0 := by
  apply Complex.ext <;> simp [sp]

theorem sp_inj {n m : ℕ} {t s : ℝ} (ht : 0 < t) (h : sp n t = sp m s) : n = m ∧ t = s := by
  have hre : t = s := by simpa using congrArg Complex.re h
  subst hre
  have him : t / (n + 1) = t / (m + 1) := by simpa using congrArg Complex.im h
  rw [div_eq_div_iff (by positivity) (by positivity)] at him
  have : (n : ℝ) = m := by nlinarith
  exact ⟨by exact_mod_cast this, rfl⟩

theorem continuous_sp (n : ℕ) : Continuous (sp n) := by
  have : sp n = fun t : ℝ ↦ t • sp n 1 := funext (sp_eq_smul n)
  rw [this]
  exact continuous_id.smul continuous_const

/-- The underlying set: `0` and the open spines. -/
def Hs : Set ℂ := {z | z = 0 ∨ ∃ n : ℕ, ∃ t : ℝ, 0 < t ∧ t < 1 ∧ z = sp n t}

theorem mem_Hs_iff {z : ℂ} : z ∈ Hs ↔ ∃ n : ℕ, ∃ t : ℝ, 0 ≤ t ∧ t < 1 ∧ z = sp n t := by
  constructor
  · rintro (rfl | ⟨n, t, ht0, ht1, rfl⟩)
    · exact ⟨0, 0, le_rfl, one_pos, (sp_zero 0).symm⟩
    · exact ⟨n, t, ht0.le, ht1, rfl⟩
  · rintro ⟨n, t, ht0, ht1, rfl⟩
    rcases ht0.eq_or_lt with h | h
    · exact Or.inl (h ▸ sp_zero n)
    · exact Or.inr ⟨n, t, h, ht1, rfl⟩

theorem sp_mem {n : ℕ} {t : ℝ} (ht0 : 0 ≤ t) (ht1 : t < 1) : sp n t ∈ Hs :=
  mem_Hs_iff.2 ⟨n, t, ht0, ht1, rfl⟩

theorem smul_mem {z : ℂ} (hz : z ∈ Hs) {s : ℝ} (hs0 : 0 ≤ s) (hs1 : s ≤ 1) : s • z ∈ Hs := by
  obtain ⟨n, t, ht0, ht1, rfl⟩ := mem_Hs_iff.1 hz
  rw [sp_eq_smul, smul_smul, ← sp_eq_smul]
  exact sp_mem (mul_nonneg hs0 ht0) (by nlinarith)

/-- The fan. -/
abbrev H : Type := ↥Hs

/-- The origin of the fan. -/
def o : H := ⟨0, Or.inl rfl⟩

/-! ### Failure of local compactness and of the KC square -/

theorem norm_sp_le {n : ℕ} {t : ℝ} (ht : 0 ≤ t) : ‖sp n t‖ ≤ 2 * t := by
  have h1 : ‖sp n t‖ ≤ |(sp n t).re| + |(sp n t).im| := Complex.norm_le_abs_re_add_abs_im _
  have h2 : |t / (n + 1)| ≤ t := by
    rw [abs_of_nonneg (by positivity)]
    exact div_le_self ht (by linarith [(n.cast_nonneg : (0 : ℝ) ≤ n)])
  simp only [sp_re, sp_im, abs_of_nonneg ht] at h1
  linarith

theorem tendsto_sp (c : ℝ) : Tendsto (fun n : ℕ ↦ sp n c) atTop (𝓝 (c : ℂ)) := by
  rw [tendsto_iff_norm_sub_tendsto_zero]
  have he (n : ℕ) : ‖sp n c - c‖ = |c| / (n + 1) := by
    have : sp n c - c = ((c / (n + 1) : ℝ) : ℂ) * Complex.I := by
      apply Complex.ext
      · simp only [sp, Complex.sub_re, Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im,
          Complex.I_re, Complex.I_im]
        ring
      · simp only [sp, Complex.sub_im, Complex.ofReal_im, sub_zero, Complex.mul_im,
          Complex.ofReal_re, Complex.I_im, mul_one, Complex.I_re, mul_zero, add_zero]
    rw [this, norm_mul, Complex.norm_I, mul_one, Complex.norm_real, Real.norm_eq_abs, abs_div,
      abs_of_pos (by positivity : (0 : ℝ) < n + 1)]
  simp_rw [he]
  have h := (tendsto_const_div_atTop_nhds_zero_nat |c|).comp (tendsto_add_atTop_nat 1)
  refine h.congr fun n ↦ ?_
  simp

theorem real_notMem {c : ℝ} (hc : c ≠ 0) : (c : ℂ) ∉ Hs := by
  intro h
  obtain ⟨n, t, ht0, -, he⟩ := mem_Hs_iff.1 h
  have hre : c = t := by simpa using congrArg Complex.re he
  have him : (0 : ℝ) = t / (n + 1) := by simpa using congrArg Complex.im he
  rw [eq_comm, div_eq_zero_iff] at him
  rcases him with h0 | h0
  · exact hc (hre.trans h0)
  · linarith [(n.cast_nonneg : (0 : ℝ) ≤ n)]

theorem not_t2Space : ¬ T2Space (OnePoint H) := by
  intro _
  obtain ⟨U, V, hU, hV, h0U, hinfV, hUV⟩ := t2_separation (coe_ne_infty o)
  rw [isOpen_iff_of_mem hinfV] at hV
  have hUK : ((↑) ⁻¹' U : Set H) ⊆ ((↑) ⁻¹' V : Set H)ᶜ := fun x hx hxV ↦
    hUV.le_bot ⟨hx, hxV⟩
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 (hU.preimage continuous_coe) o h0U
  set c : ℝ := min (ε / 4) (1 / 2)
  have hc0 : 0 < c := lt_min (by positivity) (by norm_num)
  have hc1 : c < 1 := (min_le_right _ _).trans_lt (by norm_num)
  have hK : IsCompact (Subtype.val '' ((↑) ⁻¹' V : Set H)ᶜ) := hV.2.image continuous_subtypeVal
  have hmem (n : ℕ) : sp n c ∈ Subtype.val '' ((↑) ⁻¹' V : Set H)ᶜ := by
    refine ⟨⟨sp n c, sp_mem hc0.le hc1⟩, hUK (hball ?_), rfl⟩
    rw [Metric.mem_ball, Subtype.dist_eq]
    change dist (sp n c) 0 < ε
    rw [dist_zero_right]
    calc ‖sp n c‖ ≤ 2 * c := norm_sp_le hc0.le
      _ ≤ 2 * (ε / 4) := by gcongr; exact min_le_left _ _
      _ < ε := by linarith
  have hlim := hK.isClosed.mem_of_tendsto (tendsto_sp c) (Eventually.of_forall hmem)
  obtain ⟨y, -, hy⟩ := hlim
  exact real_notMem hc0.ne' (hy ▸ y.property)

theorem not_kcSquare : ¬ KCSquare (OnePoint H) := fun _ ↦
  not_t2Space (t2Space_of_compactSpace_of_kcSquare)

theorem uniqueSequentialLimitsSpace : UniqueSequentialLimitsSpace (OnePoint H) := by
  have : KCSpace H := kcSpace_of_t2Space
  exact uniqueSequentialLimitsSpace_onePoint_of_kcSpace

/-! ### Local arc connectedness of the fan -/

/-- Near the origin, the fan is star-shaped. -/
theorem exists_origin {U : Set H} (hU : IsOpen U) (hx : o ∈ U) :
    ∃ V : Set H, IsOpen V ∧ o ∈ V ∧ V ⊆ U ∧ ArcConnectedSpace V := by
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hU o hx
  refine ⟨Metric.ball o ε, Metric.isOpen_ball, Metric.mem_ball_self hε, hball, ?_⟩
  have hstar : StarConvex ℝ 0 (Subtype.val '' Metric.ball o ε) := by
    intro y hy c d _ hd hcd
    obtain ⟨w, hw, rfl⟩ := hy
    have he : c • (0 : ℂ) + d • w.val = d • w.val := by simp
    rw [he]
    refine ⟨⟨d • w.val, smul_mem w.property hd (by linarith)⟩, ?_, rfl⟩
    rw [Metric.mem_ball, Subtype.dist_eq] at hw ⊢
    change dist w.val 0 < ε at hw
    change dist (d • w.val) 0 < ε
    rw [dist_zero_right] at hw ⊢
    rw [norm_smul, Real.norm_of_nonneg hd]
    nlinarith [norm_nonneg w.val]
  have := injectivelyPathConnectedSpace_of_starConvex hstar
  exact (Homeomorph.arcConnectedSpace_iff (IsEmbedding.subtypeVal.homeomorphImage _)).mpr
    .of_injectivelyPathConnectedSpace

/-- Near a point of a spine, the fan is an open segment of that spine. -/
theorem exists_window {n : ℕ} {s : ℝ} (hs0 : 0 < s) (hs1 : s < 1) {U : Set H} (hU : IsOpen U)
    (hx : (⟨sp n s, sp_mem hs0.le hs1⟩ : H) ∈ U) :
    ∃ V : Set H, IsOpen V ∧ (⟨sp n s, sp_mem hs0.le hs1⟩ : H) ∈ V ∧ V ⊆ U ∧
      ArcConnectedSpace V := by
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hU _ hx
  obtain ⟨δ, hδ, hδε⟩ := Metric.continuous_iff.1 (continuous_sp n) s ε hε
  set a := max (s / 2) (s - δ / 2) with ha
  set b := min ((1 + s) / 2) (s + δ / 2) with hb
  have ha0 : 0 < a := lt_max_of_lt_left (by linarith)
  have hb1 : b < 1 := min_lt_of_left_lt (by linarith)
  have has : a < s := max_lt (by linarith) (by linarith)
  have hsb : s < b := lt_min (by linarith) (by linarith)
  let O : Set ℂ := {z | ((n : ℝ) + 1 / 2) * z.im < z.re ∧ z.re < ((n : ℝ) + 3 / 2) * z.im ∧
    a < z.re ∧ z.re < b}
  have hO : IsOpen O := by
    simp only [O, ofPred_and]
    exact (isOpen_lt (by fun_prop) (by fun_prop)).inter ((isOpen_lt (by fun_prop)
      (by fun_prop)).inter ((isOpen_lt (by fun_prop) (by fun_prop)).inter
      (isOpen_lt (by fun_prop) (by fun_prop))))
  have hsp (t : ℝ) (hat : a < t) (htb : t < b) : sp n t ∈ O := by
    have ht : 0 < t := ha0.trans hat
    have hn : (0 : ℝ) < n + 1 := by positivity
    refine ⟨?_, ?_, hat, htb⟩
    · rw [sp_im, sp_re, mul_div_assoc', div_lt_iff₀ hn]
      nlinarith
    · rw [sp_im, sp_re, mul_div_assoc', lt_div_iff₀ hn]
      nlinarith
  have hchar (z : ℂ) (hz : z ∈ Hs) (hzO : z ∈ O) : ∃ t, a < t ∧ t < b ∧ z = sp n t := by
    obtain ⟨h1, h2, hza, hzb⟩ := hzO
    rcases hz with rfl | ⟨m, t, ht0, -, rfl⟩
    · simp only [Complex.zero_re] at hza
      linarith
    have hm : (0 : ℝ) < m + 1 := by positivity
    rw [sp_im, sp_re, mul_div_assoc', div_lt_iff₀ hm] at h1
    rw [sp_im, sp_re, mul_div_assoc', lt_div_iff₀ hm] at h2
    have h3 : (n : ℝ) < m + 1 := by nlinarith
    have h4 : (m : ℝ) < n + 1 := by nlinarith
    have h5 : n < m + 1 := by exact_mod_cast h3
    have h6 : m < n + 1 := by exact_mod_cast h4
    have hnm : m = n := by omega
    subst hnm
    exact ⟨t, hza, hzb, rfl⟩
  refine ⟨Subtype.val ⁻¹' O, hO.preimage continuous_subtypeVal, hsp s has hsb, ?_, ?_⟩
  · intro z hz
    obtain ⟨t, hat, htb, he⟩ := hchar z.val z.property hz
    apply hball
    rw [Metric.mem_ball, Subtype.dist_eq]
    change dist z.val (sp n s) < ε
    rw [he]
    refine hδε t ?_
    rw [Real.dist_eq, abs_lt]
    constructor
    · linarith [le_max_right (s / 2) (s - δ / 2)]
    · linarith [min_le_right ((1 + s) / 2) (s + δ / 2)]
  · have heq : Subtype.val '' (Subtype.val ⁻¹' O : Set H) =
        LinearMap.toSpanSingleton ℝ ℂ (sp n 1) '' Ioo a b := by
      rw [Subtype.image_preimage_coe]
      ext z
      constructor
      · rintro ⟨hz, hzO⟩
        obtain ⟨t, hat, htb, rfl⟩ := hchar z hz hzO
        exact ⟨t, ⟨hat, htb⟩, (sp_eq_smul n t).symm⟩
      · rintro ⟨t, ⟨hat, htb⟩, rfl⟩
        have he : LinearMap.toSpanSingleton ℝ ℂ (sp n 1) t = sp n t :=
          (sp_eq_smul n t).symm
        rw [he]
        exact ⟨sp_mem (ha0.trans hat).le (htb.trans hb1), hsp t hat htb⟩
    have hconv : Convex ℝ (Subtype.val '' (Subtype.val ⁻¹' O : Set H)) := by
      rw [heq]
      exact (convex_Ioo a b).linear_image _
    have := injectivelyPathConnectedSpace_of_convex hconv
    exact (Homeomorph.arcConnectedSpace_iff (IsEmbedding.subtypeVal.homeomorphImage _)).mpr
      .of_injectivelyPathConnectedSpace

/-- The fan is locally arc connected. -/
theorem locallyArcConnectedSpace : LocallyArcConnectedSpace H := by
  refine ⟨fun x U hU hx ↦ ?_⟩
  rcases x.property with h0 | ⟨n, s, hs0, hs1, he⟩
  · have hxo : x = o := Subtype.ext h0
    subst hxo
    exact exists_origin hU hx
  · have hxs : x = ⟨sp n s, sp_mem hs0.le hs1⟩ := Subtype.ext he
    subst hxs
    exact exists_window hs0 hs1 hU hx

/-! ### Arcs through the point at infinity -/

/-- The `n`th spine in the one-point compactification, reaching `∞` at time `1`. -/
def g (n : ℕ) (t : ℝ) : OnePoint H :=
  if h : t < 1 then ((⟨sp n (max t 0), sp_mem (le_max_right _ _) (max_lt h one_pos)⟩ : H) :
    OnePoint H) else ∞

theorem g_of_lt {n : ℕ} {t : ℝ} (h0 : 0 ≤ t) (h : t < 1) :
    g n t = ((⟨sp n t, sp_mem h0 h⟩ : H) : OnePoint H) := by
  simp only [g, h, ↓reduceDIte, max_eq_left h0]

theorem g_eq_infty_iff {n : ℕ} {t : ℝ} : g n t = ∞ ↔ 1 ≤ t := by
  unfold g
  split_ifs with h
  · simp only [coe_ne_infty, false_iff, not_le]
    exact h
  · simp only [true_iff]
    exact not_lt.1 h

theorem g_one (n : ℕ) : g n 1 = ∞ := g_eq_infty_iff.2 le_rfl

theorem sp_one_notMem (n : ℕ) : sp n 1 ∉ Hs := by
  intro h
  obtain ⟨m, t, -, ht1, he⟩ := mem_Hs_iff.1 h
  exact ht1.ne (sp_inj one_pos he).2.symm

theorem continuous_g (n : ℕ) : Continuous (g n) := by
  have hc : Continuous fun t : ℝ ↦ sp n (max t 0) :=
    (continuous_sp n).comp (continuous_id.max continuous_const)
  rw [continuous_iff_continuousAt]
  intro t
  rcases lt_trichotomy t 1 with ht | rfl | ht
  · have hon : ContinuousOn (g n) (Iio 1) := by
      rw [continuousOn_iff_continuous_domRestrict]
      have he : (Iio (1 : ℝ)).domRestrict (g n) = fun u ↦ ((⟨sp n (max u.val 0),
          sp_mem (le_max_right _ _) (max_lt u.property one_pos)⟩ : H) : OnePoint H) := by
        funext u
        have hu : (u : ℝ) < 1 := u.property
        change g n u = _
        simp only [g, hu, ↓reduceDIte]
      rw [he]
      exact continuous_coe.comp ((hc.comp continuous_subtypeVal).subtype_mk _)
    exact hon.continuousAt (isOpen_Iio.mem_nhds ht)
  · rw [ContinuousAt, g_one, hasBasis_nhds_infty.tendsto_right_iff]
    rintro K ⟨-, hK⟩
    have hKc : IsClosed (Subtype.val '' K) := (hK.image continuous_subtypeVal).isClosed
    have hnot : sp n 1 ∉ Subtype.val '' K := fun ⟨z, _, hz⟩ ↦ sp_one_notMem n (hz ▸ z.property)
    have h1 : ∀ᶠ t in 𝓝 (1 : ℝ), sp n t ∈ (Subtype.val '' K)ᶜ :=
      (continuous_sp n).continuousAt.eventually (hKc.isOpen_compl.mem_nhds hnot)
    have h2 : ∀ᶠ t in 𝓝 (1 : ℝ), (0 : ℝ) < t := lt_mem_nhds one_pos
    filter_upwards [h1, h2] with t ht1 ht2
    by_cases ht : t < 1
    · rw [g_of_lt ht2.le ht]
      exact Or.inl ⟨_, fun hK' ↦ ht1 ⟨_, hK', rfl⟩, rfl⟩
    · rw [g_eq_infty_iff.2 (not_lt.1 ht)]
      exact Or.inr rfl
  · have he : g n =ᶠ[𝓝 t] fun _ ↦ ∞ := by
      filter_upwards [lt_mem_nhds ht] with u hu
      exact g_eq_infty_iff.2 hu.le
    exact continuousAt_const.congr he.symm

/-- Two points of different spines, or of a spine and `∞`, only agree at `∞`. -/
theorem g_eq_g {n m : ℕ} {u v : ℝ} (hu : 0 < u) (hu1 : u < 1) (h : g n u = g m v) : n = m := by
  rw [g_of_lt hu.le hu1] at h
  have hv1 : v < 1 := by
    by_contra hv
    rw [g_eq_infty_iff.2 (not_lt.1 hv)] at h
    exact coe_ne_infty _ h
  unfold g at h
  simp only [hv1, ↓reduceDIte, coe_eq_coe, Subtype.mk.injEq] at h
  exact (sp_inj hu h).1

theorem g_injOn (n : ℕ) : InjOn (g n) (Icc 0 1) := by
  intro u hu v hv h
  rcases hu.2.lt_or_eq with hu1 | rfl
  · have hv1 : v < 1 := by
      by_contra hv'
      rw [g_eq_infty_iff.2 (not_lt.1 hv'), g_eq_infty_iff] at h
      linarith
    rw [g_of_lt hu.1 hu1, g_of_lt hv.1 hv1, coe_eq_coe, Subtype.mk.injEq] at h
    simpa using congrArg Complex.re h
  · rw [g_one, eq_comm, g_eq_infty_iff] at h
    exact le_antisymm hv.2 h |>.symm

theorem segment_mem_uIcc (a b : ℝ) (t : unitInterval) : Path.segment a b t ∈ uIcc a b := by
  rw [← segment_eq_uIcc, ← Path.range_segment]
  exact mem_range_self t

/-- The arc of the `n`th spine between the parameters `a` and `b`. -/
def seg (n : ℕ) (a b : ℝ) : Path (g n a) (g n b) := (Path.segment a b).map (continuous_g n)

theorem seg_apply (n : ℕ) (a b : ℝ) (t : unitInterval) : seg n a b t = g n (Path.segment a b t) :=
  rfl

theorem seg_injective {n : ℕ} {a b : ℝ} (ha : a ∈ Icc (0 : ℝ) 1) (hb : b ∈ Icc (0 : ℝ) 1)
    (hab : a ≠ b) : Function.Injective (seg n a b) := by
  intro s t h
  rw [seg_apply, seg_apply] at h
  have hsub : uIcc a b ⊆ Icc 0 1 := uIcc_subset_Icc ha hb
  exact Path.segment_injective_of_ne hab
    (g_injOn n (hsub (segment_mem_uIcc a b s)) (hsub (segment_mem_uIcc a b t)) h)

/-- An injective path whose values lie in a subspace gives an injective path of the subspace. -/
theorem exists_path_subtype {Y : Type*} [TopologicalSpace Y] {S : Set Y} {x y : S}
    (p : Path (x : Y) y) (hp : Function.Injective p) (h : ∀ t, p t ∈ S) :
    ∃ q : Path x y, Function.Injective q :=
  ⟨{ toFun := fun t ↦ ⟨p t, h t⟩
     continuous_toFun := p.continuous.subtype_mk h
     source' := Subtype.ext p.source
     target' := Subtype.ext p.target },
   fun _ _ e ↦ hp (congrArg Subtype.val e)⟩

/-- An injective path in `OnePoint H` is a closed embedding. -/
theorem isClosedEmbedding_of_injective_path {x y : OnePoint H} (p : Path x y)
    (hp : Function.Injective p) : IsClosedEmbedding p := by
  refine IsClosedEmbedding.isClosedEmbedding_iff_continuous_injective_isClosedMap.mpr
    ⟨p.continuous, hp, fun C hC ↦ ?_⟩
  have hK : IsCompact (p '' C) := hC.isCompact.image p.continuous
  have hpreClosed : IsClosed (((↑) : H → OnePoint H) ⁻¹' (p '' C)) := by
    rw [← isSeqClosed_iff_isClosed]
    intro u z hu hz
    choose t htC htu using hu
    obtain ⟨t₀, ht₀C, φ, hφ, hφt⟩ := hC.isCompact.isSeqCompact htC
    have h1 : Tendsto (fun n ↦ p (t (φ n))) atTop (𝓝 (p t₀)) :=
      (p.continuous.tendsto t₀).comp hφt
    have h2 : Tendsto (fun n ↦ p (t (φ n))) atTop (𝓝 (z : OnePoint H)) := by
      have : (fun n ↦ p (t (φ n))) = fun n ↦ (u (φ n) : OnePoint H) := funext fun n ↦ htu (φ n)
      rw [this]
      exact (continuous_coe.tendsto z).comp (hz.comp hφ.tendsto_atTop)
    exact ⟨t₀, ht₀C, uniqueSequentialLimitsSpace.eq_of_tendsto h1 h2⟩
  rw [← isOpen_compl_iff]
  by_cases hinf : ∞ ∈ p '' C
  · exact (isOpen_iff_of_notMem (not_not.mpr hinf)).mpr (by simpa using hpreClosed.isOpen_compl)
  · refine (isOpen_iff_of_mem hinf).mpr ⟨by simpa using hpreClosed.isOpen_compl, ?_⟩
    have hsub : p '' C ⊆ range ((↑) : H → OnePoint H) := fun w hw ↦
      OnePoint.ne_infty_iff_exists.mp fun h ↦ hinf (h ▸ hw)
    rw [preimage_compl, compl_compl]
    exact isOpenEmbedding_coe.isInducing.isCompact_iff.mpr (by
      rwa [image_preimage_eq_iff.mpr hsub])

/-- A set whose finite points run up their spines inside the set is arc connected. -/
theorem arcConnectedSpace_of_upward {V : Set (OnePoint H)}
    (hV : ∀ x ∈ V, x ≠ ∞ → ∃ n a, 0 < a ∧ a < 1 ∧ x = g n a ∧ ∀ b, a ≤ b → g n b ∈ V) :
    ArcConnectedSpace V := by
  have hseg {n : ℕ} {a b c : ℝ} (hc : ∀ d, c ≤ d → g n d ∈ V) (hca : c ≤ a) (hcb : c ≤ b)
      (t : unitInterval) : seg n a b t ∈ V := by
    rw [seg_apply]
    apply hc
    have := segment_mem_uIcc a b t
    exact le_trans (le_min hca hcb) this.1
  have hto (y : OnePoint H) (hy : y ∈ V) (hy' : y ≠ ∞) :
      ∃ p : Path ∞ y, Function.Injective p ∧ ∀ t, p t ∈ V := by
    obtain ⟨n, b, hb0, hb1, rfl, hup⟩ := hV y hy hy'
    refine ⟨(seg n 1 b).cast (g_one n).symm rfl,
      seg_injective ⟨zero_le_one, le_rfl⟩ ⟨hb0.le, hb1.le⟩ hb1.ne', ?_⟩
    exact hseg hup hb1.le le_rfl
  have main (x y : OnePoint H) (hx : x ∈ V) (hy : y ∈ V) (hxy : x ≠ y) :
      ∃ p : Path x y, Function.Injective p ∧ ∀ t, p t ∈ V := by
    by_cases hxi : x = ∞
    · subst hxi
      exact hto y hy (Ne.symm hxy)
    by_cases hyi : y = ∞
    · subst hyi
      obtain ⟨p, hp, hpV⟩ := hto x hx hxi
      exact ⟨p.symm, hp.comp unitInterval.symm_bijective.injective, fun t ↦ hpV _⟩
    obtain ⟨n, a, ha0, ha1, rfl, hupa⟩ := hV x hx hxi
    obtain ⟨m, b, hb0, hb1, rfl, hupb⟩ := hV y hy hyi
    have hIa : a ∈ Icc (0 : ℝ) 1 := ⟨ha0.le, ha1.le⟩
    have hIb : b ∈ Icc (0 : ℝ) 1 := ⟨hb0.le, hb1.le⟩
    by_cases hnm : n = m
    · subst hnm
      have hab : a ≠ b := fun h ↦ hxy (h ▸ rfl)
      refine ⟨seg n a b, seg_injective hIa hIb hab, ?_⟩
      rcases le_total a b with h | h
      · exact hseg hupa le_rfl h
      · exact hseg hupb h le_rfl
    let p := (seg n a 1).cast rfl (g_one n).symm
    let q := (seg m 1 b).cast (g_one m).symm rfl
    have hp : Function.Injective p := seg_injective hIa ⟨zero_le_one, le_rfl⟩ ha1.ne
    have hq : Function.Injective q := seg_injective ⟨zero_le_one, le_rfl⟩ hIb hb1.ne'
    have hmeet : ∀ s t, p s = q t → s = 1 ∧ t = 0 := by
      intro s t h
      change seg n a 1 s = seg m 1 b t at h
      rw [seg_apply, seg_apply] at h
      have hu := segment_mem_uIcc a 1 s
      have hv := segment_mem_uIcc 1 b t
      rw [uIcc_of_le ha1.le] at hu
      rw [uIcc_of_ge hb1.le] at hv
      rcases hu.2.lt_or_eq with hu1 | hu1
      · exact (hnm (g_eq_g (ha0.trans_le hu.1) hu1 h)).elim
      rcases hv.2.lt_or_eq with hv1 | hv1
      · exact (hnm (g_eq_g (hb0.trans_le hv.1) hv1 h.symm).symm).elim
      constructor
      · exact Path.segment_injective_of_ne ha1.ne (hu1.trans (Path.segment a 1).target.symm)
      · exact Path.segment_injective_of_ne hb1.ne' (hv1.trans (Path.segment 1 b).source.symm)
    refine ⟨p.trans q, injective_path_trans p q hp hq hmeet, fun t ↦ ?_⟩
    rw [Path.trans_apply]
    split_ifs
    · exact hseg hupa le_rfl ha1.le _
    · exact hseg hupb hb1.le le_rfl _
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨p, hp, hpV⟩ := main x y x.property y.property (fun h ↦ hxy (Subtype.ext h))
  let q : Path x y :=
    { toFun := fun t ↦ ⟨p t, hpV t⟩
      continuous_toFun := p.continuous.subtype_mk hpV
      source' := Subtype.ext p.source
      target' := Subtype.ext p.target }
  exact ⟨q, IsEmbedding.of_comp q.continuous continuous_subtypeVal
    (isClosedEmbedding_of_injective_path p hp).isEmbedding⟩

/-- Scaling points of the fan towards the origin. -/
def scale (q : H × unitInterval) : H :=
  ⟨(q.2 : ℝ) • q.1.val, smul_mem q.1.property q.2.property.1 q.2.property.2⟩

theorem continuous_scale : Continuous scale :=
  ((continuous_subtypeVal.comp continuous_snd).smul
    (continuous_subtypeVal.comp continuous_fst)).subtype_mk _

/-- Small arc-connected neighbourhoods of `∞`. -/
theorem exists_infty {U : Set (OnePoint H)} (hU : IsOpen U) (hx : ∞ ∈ U) :
    ∃ V : Set (OnePoint H), IsOpen V ∧ ∞ ∈ V ∧ V ⊆ U ∧ ArcConnectedSpace V := by
  obtain ⟨-, hK⟩ := (isOpen_iff_of_mem hx).1 hU
  set K : Set H := ((↑) ⁻¹' U : Set H)ᶜ
  set L : Set H := scale '' (insert o K ×ˢ univ)
  have hL : IsCompact L := ((hK.insert o).prod isCompact_univ).image continuous_scale
  have hV : IsOpen ((↑) '' L : Set (OnePoint H))ᶜ :=
    (isClosed_image_coe.2 ⟨hL.isClosed, hL⟩).isOpen_compl
  have hoL : o ∈ L := ⟨(o, 1), ⟨mem_insert o K, mem_univ _⟩, Subtype.ext (one_smul ℝ _)⟩
  refine ⟨_, hV, fun ⟨z, _, hz⟩ ↦ coe_ne_infty z hz, ?_, ?_⟩
  · intro x hxV
    by_contra hxU
    induction x using OnePoint.rec with
    | infty => exact hxU hx
    | coe z =>
      exact hxV ⟨z, ⟨(z, 1), ⟨mem_insert_of_mem o hxU, mem_univ _⟩,
        Subtype.ext (one_smul ℝ _)⟩, rfl⟩
  · apply arcConnectedSpace_of_upward
    intro x hxV hxi
    induction x using OnePoint.rec with
    | infty => exact (hxi rfl).elim
    | coe z =>
      have hzL : z ∉ L := fun h ↦ hxV ⟨z, h, rfl⟩
      rcases z.property with h0 | ⟨n, a, ha0, ha1, he⟩
      · exact (hzL (by rwa [show z = o from Subtype.ext h0])).elim
      refine ⟨n, a, ha0, ha1, ?_, fun b hab ↦ ?_⟩
      · rw [g_of_lt ha0.le ha1]
        exact congrArg _ (Subtype.ext he)
      by_cases hb1 : b < 1
      · have hb0 : 0 < b := ha0.trans_le hab
        rw [g_of_lt hb0.le hb1]
        rintro ⟨w, ⟨⟨y, c⟩, ⟨hy, -⟩, hyc⟩, hw⟩
        rw [coe_eq_coe] at hw
        subst hw
        apply hzL
        have hc : a / b * c ∈ unitInterval :=
          ⟨mul_nonneg (div_nonneg ha0.le hb0.le) c.property.1,
            (mul_le_mul ((div_le_one hb0).2 hab) c.property.2 c.property.1
              zero_le_one).trans_eq (one_mul 1)⟩
        refine ⟨(y, ⟨a / b * c, hc⟩), ⟨hy, mem_univ _⟩, Subtype.ext ?_⟩
        have hval : (c : ℝ) • y.val = sp n b := congrArg Subtype.val hyc
        change (a / b * c) • y.val = z.val
        rw [he, mul_smul, hval, sp_eq_smul n b, smul_smul, div_mul_cancel₀ a hb0.ne',
          ← sp_eq_smul]
      · rw [g_eq_infty_iff.2 (not_lt.1 hb1)]
        exact fun ⟨w, _, hw⟩ ↦ coe_ne_infty w hw

/-- The one-point compactification of the fan is locally arc connected. -/
theorem locallyArcConnectedSpace_onePoint : LocallyArcConnectedSpace (OnePoint H) := by
  have := locallyArcConnectedSpace
  refine ⟨fun x U hU hx ↦ ?_⟩
  induction x using OnePoint.rec with
  | infty => exact exists_infty hU hx
  | coe z =>
    obtain ⟨W, hWo, hzW, hWU, hWarc⟩ := LocallyArcConnectedSpace.exists_open z
      (((↑) : H → OnePoint H) ⁻¹' U) (hU.preimage continuous_coe) hx
    exact ⟨((↑) : H → OnePoint H) '' W, isOpenEmbedding_coe.isOpenMap W hWo,
      mem_image_of_mem _ hzW, image_subset_iff.mpr hWU,
      (Homeomorph.arcConnectedSpace_iff (isOpenEmbedding_coe.isEmbedding.homeomorphImage W)).mp
        hWarc⟩

end SpineFan

/-- TBE-OP-8697: the one-point compactification of a fan of segments converging to a missing
segment is locally arc connected and has unique sequential limits, but its square is not KC. -/
theorem curated100Frontier8697 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8697 :=
  ⟨OnePoint SpineFan.H, inferInstance, SpineFan.locallyArcConnectedSpace_onePoint,
    SpineFan.uniqueSequentialLimitsSpace, SpineFan.not_kcSquare⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp8697
