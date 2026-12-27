/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.OpenProblems.Resolved.WaveShift
import Mathlib.Tactic

/-!
# An arc approached by two rays, with two involutions

The continuum `X` is the union of the arc `{0} × [-1, 1]`, the ray of all points
`(1 / (1 + s), wave s)` for `s ≥ 0`, and the image of this ray under the map `- id`. It is
chainable. Besides `- id` it has an involution which is `y ↦ - twist y` on the arc.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.ZigzagPath

@[expose] public noncomputable section

/-- The arc `{0} × [-1, 1]` together with two rays which approach it. -/
def X : Set (ℝ × ℝ) :=
  {q | (|q.1| ≤ 1 ∧ |q.2| ≤ 1) ∧ (0 < q.1 → q.2 = wave (1 / q.1 - 1)) ∧
    (q.1 < 0 → q.2 = -wave (1 / (-q.1) - 1))}

/-- The first coordinate of the point of the ray with parameter `s`. -/
def pos (s : ℝ) : ℝ := 1 / (1 + |s|)

end

public section

theorem pos_pos (s : ℝ) : 0 < pos s := by unfold pos; positivity

theorem pos_le_one (s : ℝ) : pos s ≤ 1 := by
  rw [pos, div_le_one (by positivity)]; linarith [abs_nonneg s]

theorem pos_of_nonneg {s : ℝ} (h : 0 ≤ s) : pos s = 1 / (1 + s) := by rw [pos, abs_of_nonneg h]

theorem inv_pos_sub {s : ℝ} (h : 0 ≤ s) : 1 / pos s - 1 = s := by
  rw [pos_of_nonneg h, one_div_one_div]; ring

theorem continuous_pos : Continuous pos :=
  continuous_const.div (by fun_prop) fun s ↦ by positivity

theorem tendsto_pos : Tendsto pos atTop (𝓝 0) := by
  have : Tendsto (fun s : ℝ ↦ 1 + |s|) atTop atTop :=
    tendsto_atTop_add_const_left _ _ tendsto_abs_atTop_atTop
  exact (tendsto_inv_atTop_zero.comp this).congr fun s ↦ (one_div _).symm

theorem right_mem {s : ℝ} (h : 0 ≤ s) : (pos s, wave s) ∈ X :=
  ⟨⟨by rw [abs_of_pos (pos_pos s)]; exact pos_le_one s, abs_le.2 (wave_mem h)⟩,
    fun _ ↦ by change wave s = wave (1 / pos s - 1); rw [inv_pos_sub h],
    fun h' ↦ (lt_asymm h' (pos_pos s)).elim⟩

theorem neg_mem {q : ℝ × ℝ} (h : q ∈ X) : -q ∈ X :=
  ⟨⟨by simpa using h.1.1, by simpa using h.1.2⟩,
    fun h' ↦ by
      have h1 : q.1 < 0 := neg_pos.1 h'
      change -q.2 = _
      rw [h.2.2 h1, neg_neg]; rfl,
    fun h' ↦ by
      have h1 : 0 < q.1 := neg_lt_zero.1 h'
      change -q.2 = -wave (1 / (- -q.1) - 1)
      rw [h.2.1 h1, neg_neg]⟩

theorem left_mem {s : ℝ} (h : 0 ≤ s) : (-pos s, -wave s) ∈ X := neg_mem (right_mem h)

theorem mid_mem {y : ℝ} (h : y ∈ Icc (-1 : ℝ) 1) : ((0 : ℝ), y) ∈ X :=
  ⟨⟨by simp, abs_le.2 h⟩, fun h' ↦ (lt_irrefl _ h').elim, fun h' ↦ (lt_irrefl _ h').elim⟩

theorem right_of_pos {q : ℝ × ℝ} (h : q ∈ X) (h0 : 0 < q.1) :
    ∃ s, 0 ≤ s ∧ q = (pos s, wave s) := by
  have h1 : q.1 ≤ 1 := (abs_le.1 h.1.1).2
  have h2 : 0 ≤ 1 / q.1 - 1 := sub_nonneg.2 (by rwa [le_div_iff₀ h0, one_mul])
  refine ⟨1 / q.1 - 1, h2, Prod.ext ?_ (h.2.1 h0)⟩
  change q.1 = pos _
  rw [pos_of_nonneg h2, add_sub_cancel, one_div_one_div]

/-- The points of `X`. -/
theorem X_cases {q : ℝ × ℝ} (h : q ∈ X) : (∃ s, 0 ≤ s ∧ q = (pos s, wave s)) ∨
    (∃ s, 0 ≤ s ∧ q = (-pos s, -wave s)) ∨ ∃ y ∈ Icc (-1 : ℝ) 1, q = (0, y) := by
  rcases lt_trichotomy q.1 0 with h0 | h0 | h0
  · obtain ⟨s, hs, e⟩ := right_of_pos (neg_mem h) (neg_pos.2 h0)
    exact .inr (.inl ⟨s, hs, by rw [← neg_neg q, e]; rfl⟩)
  · exact .inr (.inr ⟨q.2, abs_le.1 h.1.2, Prod.ext h0 rfl⟩)
  · exact .inl (right_of_pos h h0)

theorem isClosed_X : IsClosed X := by
  have h1 : IsClosed {q : ℝ × ℝ | |q.1| ≤ 1 ∧ |q.2| ≤ 1} :=
    (isClosed_le continuous_fst.abs continuous_const).inter
      (isClosed_le continuous_snd.abs continuous_const)
  have h2 {f : ℝ → ℝ} (hf : ∀ x, 0 < x → ContinuousAt f x) :
      IsClosed {q : ℝ × ℝ | 0 < q.1 → q.2 = f q.1} := by
    rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
    intro q hq
    obtain ⟨h0, h3⟩ : 0 < q.1 ∧ q.2 ≠ f q.1 := by simpa using hq
    have hc : ContinuousAt (fun q : ℝ × ℝ ↦ f q.1) q :=
      ContinuousAt.comp (f := Prod.fst) (hf _ h0) continuousAt_fst
    filter_upwards [continuousAt_fst.eventually (lt_mem_nhds h0),
      (((continuousAt_snd (p := q)).sub hc).eventually_ne (sub_ne_zero.2 h3))] with p hp hp' h
    exact hp' (sub_eq_zero.2 (h hp))
  have hw (x : ℝ) (hx : 0 < x) : ContinuousAt (fun x ↦ wave (1 / x - 1)) x :=
    continuous_wave.continuousAt.comp
      ((continuousAt_const.div continuousAt_id hx.ne').sub continuousAt_const)
  have h3 := h2 hw
  have h4 := (h2 (f := fun x ↦ wave (1 / x - 1)) hw).preimage (continuous_neg (G := ℝ × ℝ))
  have : X = {q : ℝ × ℝ | |q.1| ≤ 1 ∧ |q.2| ≤ 1} ∩
      ({q : ℝ × ℝ | 0 < q.1 → q.2 = wave (1 / q.1 - 1)} ∩
        (fun q ↦ -q) ⁻¹' {q : ℝ × ℝ | 0 < q.1 → q.2 = wave (1 / q.1 - 1)}) := by
    ext q
    refine and_congr_right fun _ ↦ and_congr_right fun _ ↦ ?_
    change (q.1 < 0 → q.2 = _) ↔ (0 < -q.1 → -q.2 = wave (1 / (-q.1) - 1))
    rw [neg_pos, neg_eq_iff_eq_neg]
  rw [this]
  exact h1.inter (h3.inter h4)

theorem isCompact_X : IsCompact X := by
  refine (isCompact_Icc (a := ((-1 : ℝ), (-1 : ℝ))) (b := (1, 1))).of_isClosed_subset isClosed_X ?_
  intro q hq
  exact ⟨⟨(abs_le.1 hq.1.1).1, (abs_le.1 hq.1.2).1⟩, ⟨(abs_le.1 hq.1.1).2, (abs_le.1 hq.1.2).2⟩⟩

instance : CompactSpace X := isCompact_iff_compactSpace.1 isCompact_X

/-- Every value of `[-1, 1]` is taken by the wave after any given time. -/
theorem exists_wave_eq {y : ℝ} (hy : y ∈ Icc (-1 : ℝ) 1) (n : ℕ) :
    ∃ s, 12 * (n : ℝ) ≤ s ∧ wave s = y := by
  have h0 : wave (12 * n + 0) = 1 := by
    rw [wave_add n le_rfl (by norm_num), zig_zero (ex_lt_one _).le]
  have h1 : wave (12 * n + 10) = -1 := by
    rw [wave_add n (by norm_num) (by norm_num), zig_ten (ex_pos _).le le_rfl]; norm_num
  have h2 := intermediate_value_Icc' (f := wave) (a := 12 * (n : ℝ) + 0) (b := 12 * n + 10)
    (by linarith) continuous_wave.continuousOn
  rw [h0, h1] at h2
  obtain ⟨s, hs, e⟩ := h2 hy
  exact ⟨s, by linarith [hs.1], e⟩

theorem tendsto_right {s : ℕ → ℝ} {y : ℝ} (hs : ∀ n : ℕ, 12 * (n : ℝ) ≤ s n)
    (hy : ∀ n, wave (s n) = y) :
    Tendsto (fun n ↦ (pos (s n), wave (s n))) atTop (𝓝 ((0 : ℝ), y)) := by
  have h : Tendsto s atTop atTop :=
    tendsto_atTop_mono hs (tendsto_natCast_atTop_atTop.const_mul_atTop (by norm_num))
  refine Tendsto.prodMk_nhds (tendsto_pos.comp h) ?_
  simp only [hy]
  exact tendsto_const_nhds

private theorem isConnected_half : IsConnected {q ∈ X | 0 ≤ q.1} := by
  have h1 : IsConnected ((fun s ↦ (pos s, wave s)) '' Ici (0 : ℝ)) :=
    isConnected_Ici.image _ (continuous_pos.prodMk continuous_wave).continuousOn
  refine h1.subset_closure ?_ ?_
  · rintro _ ⟨s, hs, rfl⟩
    exact ⟨right_mem hs, (pos_pos s).le⟩
  · rintro q ⟨hq, h0⟩
    rcases h0.eq_or_lt with h0 | h0
    · have hy : q.2 ∈ Icc (-1 : ℝ) 1 := abs_le.1 hq.1.2
      choose s hs hsy using exists_wave_eq hy
      have hq' : q = (0, q.2) := Prod.ext h0.symm rfl
      rw [hq']
      refine mem_closure_of_tendsto (tendsto_right hs hsy) (Eventually.of_forall fun n ↦ ?_)
      exact ⟨s n, (by positivity : (0 : ℝ) ≤ 12 * n).trans (hs n), rfl⟩
    · obtain ⟨s, hs, e⟩ := right_of_pos hq h0
      exact subset_closure ⟨s, hs, e.symm⟩

theorem isConnected_X : IsConnected X := by
  have h2 : IsConnected ((fun q : ℝ × ℝ ↦ -q) '' {q ∈ X | 0 ≤ q.1}) :=
    isConnected_half.image _ continuous_neg.continuousOn
  have h3 : X = {q ∈ X | 0 ≤ q.1} ∪ (fun q : ℝ × ℝ ↦ -q) '' {q ∈ X | 0 ≤ q.1} := by
    ext q
    constructor
    · intro h
      rcases le_total 0 q.1 with h0 | h0
      · exact Or.inl ⟨h, h0⟩
      · exact Or.inr ⟨-q, ⟨neg_mem h, neg_nonneg.2 h0⟩, neg_neg q⟩
    · rintro (h | ⟨p, hp, rfl⟩)
      · exact h.1
      · exact neg_mem hp.1
  rw [h3]
  have h0 : ((0 : ℝ), (0 : ℝ)) ∈ X := mid_mem (by norm_num)
  exact isConnected_half.union ⟨(0, 0), ⟨h0, le_rfl⟩, (0, 0), ⟨h0, le_rfl⟩, by simp⟩ h2

theorem isMetricContinuum_X : IsMetricContinuum X := by
  refine ⟨⟨⟨⟨⟨_, mid_mem (y := 0) (by norm_num)⟩, ⟨_, mid_mem (y := 1) (by norm_num)⟩, ?_⟩⟩,
    inferInstance, isConnected_iff_connectedSpace.1 isConnected_X, inferInstance⟩, inferInstance⟩
  intro h
  have := congrArg (fun q : X ↦ q.val.2) h
  norm_num at this

/-- The map to an interval which collapses the part of `X` close to the arc. -/
private noncomputable def level (δ : ℝ) (q : ℝ × ℝ) : ℝ :=
  if δ ≤ q.1 then 1 + (q.1 - δ) else if q.1 ≤ -δ then -1 + (q.1 + δ) else q.2

theorem isChainable_X : IsChainableContinuum X := by
  refine ⟨isMetricContinuum_X, fun ε hε ↦ ?_⟩
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (half_pos hε)
  have hn0 : (0 : ℝ) ≤ n := Nat.cast_nonneg n
  let s₀ : ℝ := 12 * ((n + 1 : ℕ) : ℝ) + 0
  have hs₀ : 0 ≤ s₀ := by positivity
  have hw : wave s₀ = 1 := by
    rw [wave_add _ le_rfl (by norm_num), zig_zero (ex_lt_one _).le]
  obtain ⟨δ, hδ⟩ : ∃ δ, δ = pos s₀ := ⟨_, rfl⟩
  have hδ0 : 0 < δ := hδ ▸ pos_pos _
  have hδ1 : δ < 1 := by
    rw [hδ, pos_of_nonneg hs₀, div_lt_one (by positivity)]
    simp only [s₀]; push_cast; linarith
  have hδε : 2 * δ < ε := by
    have : δ ≤ 1 / (n + 1) := by
      rw [hδ, pos_of_nonneg hs₀]
      refine one_div_le_one_div_of_le (by positivity) ?_
      simp only [s₀]; push_cast; linarith
    linarith
  have hsnd {q : ℝ × ℝ} (hq : q ∈ X) (h : q.1 = δ) : q.2 = 1 := by
    rw [hq.2.1 (h ▸ hδ0), h, hδ, inv_pos_sub hs₀, hw]
  have hsnd' {q : ℝ × ℝ} (hq : q ∈ X) (h : q.1 = -δ) : q.2 = -1 := by
    have := hsnd (neg_mem hq) (by change -q.1 = δ; rw [h, neg_neg])
    change -q.2 = 1 at this
    linarith
  have hcont : Continuous fun q : X ↦ level δ q := by
    refine Continuous.if_le (by fun_prop) (Continuous.if_le (by fun_prop) (by fun_prop)
      (by fun_prop) (by fun_prop) ?_) (by fun_prop) (by fun_prop) ?_
    · intro q hq
      rw [hsnd' q.property hq, hq]; ring
    · intro q hq
      rw [ite_eq_right (by linarith), hsnd q.property hq.symm, ← hq]; ring
  have hval {q : ℝ × ℝ} (hq : q ∈ X) :
      (δ ≤ q.1 ∧ level δ q = 1 + (q.1 - δ)) ∨ (q.1 ≤ -δ ∧ level δ q = -1 + (q.1 + δ)) ∨
      (|q.1| < δ ∧ |q.2| ≤ 1 ∧ level δ q = q.2) := by
    unfold level
    by_cases h1 : δ ≤ q.1
    · exact Or.inl ⟨h1, ite_eq_left h1⟩
    · by_cases h2 : q.1 ≤ -δ
      · exact Or.inr (Or.inl ⟨h2, by rw [ite_eq_right h1, ite_eq_left h2]⟩)
      · exact Or.inr (Or.inr ⟨abs_lt.2 ⟨not_le.1 h2, not_le.1 h1⟩, hq.1.2,
          by rw [ite_eq_right h1, ite_eq_right h2]⟩)
  have hrange {q : ℝ × ℝ} (hq : q ∈ X) : level δ q ∈ Icc (-(2 - δ)) (2 - δ) := by
    have h1 := abs_le.1 hq.1.1
    rcases hval hq with ⟨h, e⟩ | ⟨h, e⟩ | ⟨-, h, e⟩
    · rw [e]; constructor <;> linarith [h1.2]
    · rw [e]; constructor <;> linarith [h1.1]
    · rw [e]; have := abs_le.1 h; constructor <;> linarith [this.1, this.2]
  have hd : (0 : ℝ) < 2 * (2 - δ) := by linarith
  have hconn : ConnectedSpace X := isMetricContinuum_X.1.2.2.1
  let f : X → ℝ := fun q ↦ (level δ q + (2 - δ)) / (2 * (2 - δ))
  have hf : Continuous f := (hcont.add continuous_const).div_const _
  have hfI (q : X) : f q ∈ Icc (0 : ℝ) 1 := by
    have := hrange q.property
    constructor
    · exact div_nonneg (by linarith [this.1]) hd.le
    · rw [div_le_one hd]; linarith [this.2]
  refine ⟨fun q ↦ ⟨f q, hfI q⟩, hf.subtype_mk _, fun y ↦ ?_, fun y q₁ q₂ h₁ h₂ ↦ ?_⟩
  · have e0 : f ⟨_, left_mem le_rfl⟩ = 0 := by
      have h1 : pos 0 = 1 := by rw [pos_of_nonneg le_rfl]; norm_num
      have : level δ (-pos 0, -wave 0) = -(2 - δ) := by
        rw [level, h1]
        rw [ite_eq_right (by dsimp only; linarith), ite_eq_left (by dsimp only; linarith)]
        ring
      change (level δ (-pos 0, -wave 0) + (2 - δ)) / _ = 0
      rw [this]; simp
    have e1 : f ⟨_, right_mem le_rfl⟩ = 1 := by
      have h1 : pos 0 = 1 := by rw [pos_of_nonneg le_rfl]; norm_num
      have : level δ (pos 0, wave 0) = 2 - δ := by
        rw [level, h1, ite_eq_left (by dsimp only; linarith)]
        ring
      change (level δ (pos 0, wave 0) + (2 - δ)) / _ = 1
      rw [this, div_eq_one_iff_eq hd.ne']; ring
    have h3 := isPreconnected_univ.intermediate_value (mem_univ _) (mem_univ _) hf.continuousOn
      (a := (⟨_, left_mem le_rfl⟩ : X)) (b := ⟨_, right_mem le_rfl⟩)
    rw [e0, e1] at h3
    obtain ⟨q, -, hq⟩ := h3 y.property
    exact ⟨q, Subtype.ext hq⟩
  · have h3 : f q₁ = f q₂ := congrArg Subtype.val (h₁.trans h₂.symm)
    have h4 : level δ q₁ = level δ q₂ := by
      have := (div_left_inj₀ hd.ne').1 h3
      linarith
    obtain ⟨p, hp⟩ := q₁
    obtain ⟨q, hq⟩ := q₂
    change level δ p = level δ q at h4
    change dist p q < ε
    have hp2 := abs_le.1 hp.1.2
    have hq2 := abs_le.1 hq.1.2
    rw [Prod.dist_eq, max_lt_iff, Real.dist_eq, Real.dist_eq]
    have fin (h : p = q) : |p.1 - q.1| < ε ∧ |p.2 - q.2| < ε := by simp [h, hε]
    rcases hval hp with ⟨a, e⟩ | ⟨a, e⟩ | ⟨a, a', e⟩ <;>
      rcases hval hq with ⟨b, e'⟩ | ⟨b, e'⟩ | ⟨b, b', e'⟩ <;> rw [e, e'] at h4
    · have h5 : p.1 = q.1 := by linarith
      exact fin (Prod.ext h5 (by rw [hp.2.1 (by linarith), hq.2.1 (by linarith), h5]))
    · linarith
    · have := abs_lt.1 b
      have h6 : p.1 = δ := by linarith
      rw [hsnd hp h6, h6]
      constructor
      · rw [abs_lt]; constructor <;> linarith
      · rw [show q.2 = 1 by linarith]; simpa using hε
    · linarith
    · have h5 : p.1 = q.1 := by linarith
      exact fin (Prod.ext h5 (by rw [hp.2.2 (by linarith), hq.2.2 (by linarith), h5]))
    · have := abs_lt.1 b
      have h6 : p.1 = -δ := by linarith
      rw [hsnd' hp h6, h6]
      constructor
      · rw [abs_lt]; constructor <;> linarith
      · rw [show q.2 = -1 by linarith]; simpa using hε
    · have := abs_lt.1 a
      have h6 : q.1 = δ := by linarith
      rw [hsnd hq h6, h6]
      constructor
      · rw [abs_lt]; constructor <;> linarith
      · rw [show p.2 = 1 by linarith]; simpa using hε
    · have := abs_lt.1 a
      have h6 : q.1 = -δ := by linarith
      rw [hsnd' hq h6, h6]
      constructor
      · rw [abs_lt]; constructor <;> linarith
      · rw [show p.2 = -1 by linarith]; simpa using hε
    · have h7 := abs_lt.1 a
      have h8 := abs_lt.1 b
      constructor
      · rw [abs_lt]; constructor <;> linarith
      · rw [h4]; simpa using hε

end

end TopologyByExample.OpenProblems.Resolved.ZigzagPath
