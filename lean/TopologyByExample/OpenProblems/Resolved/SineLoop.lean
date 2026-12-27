/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.MetricSpace.Pseudo.Defs
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Inverse
import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.Tactic

/-!
# The sine loop

The sine loop consists of a segment `R`, the bar, and a ray which begins at the middle point of the
bar and converges to the bar in the manner of the graph of `sin (1 / x)`. We realize it in
three-dimensional space. Its ray is parametrized by a map `φ` on `[0, 1)`, and the bar by a map
`bar` on `[-1, 1]`; the bar corresponds to the parameter `1`, so that the point `φ 0 = bar 0`
belongs to the parameters `0` and `1`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.SineLoop

/-- The height of the ray at a parameter. -/
@[expose] public noncomputable def wave (β : ℝ) : ℝ := Real.sin (β / (1 - β))

/-- The points of space which are used. -/
@[expose] public def pt (β s : ℝ) : ℝ × ℝ × ℝ := (β * (1 - β), β * (β * (1 - β)), s)

/-- The points with a given parameter. -/
@[expose] public def Rel (β : ℝ) (z : ℝ × ℝ × ℝ) : Prop :=
  β ∈ Icc (0 : ℝ) 1 ∧ z.2.2 ∈ Icc (-1 : ℝ) 1 ∧ z = pt β z.2.2 ∧ (β = 1 ∨ z.2.2 = wave β)

/-- The sine loop. -/
public abbrev Loop : Type := {z : ℝ × ℝ × ℝ // ∃ β, Rel β z}

theorem wave_mem (β : ℝ) : wave β ∈ Icc (-1 : ℝ) 1 := Real.sin_mem_Icc _

theorem continuousOn_wave : ContinuousOn wave {1}ᶜ :=
  Real.continuous_sin.comp_continuousOn (continuousOn_id.div (by fun_prop) fun β hβ h ↦
    hβ (by simp only [mem_singleton_iff]; linarith))

theorem isClosed_rel : IsClosed {p : ℝ × ℝ × ℝ × ℝ | Rel p.1 p.2} := by
  have h1 : IsClosed {p : ℝ × ℝ × ℝ × ℝ | p.1 = 1 ∨ p.2.2.2 = wave p.1} := by
    have h2 : {p : ℝ × ℝ × ℝ × ℝ | p.1 = 1 ∨ p.2.2.2 = wave p.1}ᶜ =
        {p | p.1 ∈ ({1}ᶜ : Set ℝ)} ∩ (fun p ↦ p.2.2.2 - wave p.1) ⁻¹' {0}ᶜ := by
      ext p
      simp only [mem_compl_iff, mem_ofPred_eq, not_or, mem_inter_iff, mem_preimage,
        mem_singleton_iff, sub_eq_zero]
    rw [← isOpen_compl_iff, h2]
    refine ContinuousOn.isOpen_inter_preimage (ContinuousOn.sub (by fun_prop)
      (continuousOn_wave.comp continuousOn_fst fun p hp ↦ hp))
      (isOpen_compl_singleton.preimage continuous_fst) isOpen_compl_singleton
  have h3 : IsClosed {p : ℝ × ℝ × ℝ × ℝ | p.1 ∈ Icc (0 : ℝ) 1} :=
    isClosed_Icc.preimage (by fun_prop)
  have h4 : IsClosed {p : ℝ × ℝ × ℝ × ℝ | p.2.2.2 ∈ Icc (-1 : ℝ) 1} :=
    isClosed_Icc.preimage (by fun_prop)
  have h5 : IsClosed {p : ℝ × ℝ × ℝ × ℝ | p.2 = pt p.1 p.2.2.2} :=
    isClosed_eq (by fun_prop) (by unfold pt; fun_prop)
  exact h3.inter (h4.inter (h5.inter h1))

public instance : CompactSpace Loop := by
  have h1 : IsCompact ({p : ℝ × ℝ × ℝ × ℝ | Rel p.1 p.2}) := by
    refine ((isCompact_Icc (a := (0 : ℝ)) (b := 1)).prod
      ((isCompact_Icc (a := (0 : ℝ)) (b := 1)).prod
      ((isCompact_Icc (a := (0 : ℝ)) (b := 1)).prod
      (isCompact_Icc (a := (-1 : ℝ)) (b := 1))))).of_isClosed_subset isClosed_rel ?_
    rintro ⟨β, x, y, s⟩ ⟨h1, h2, h3, -⟩
    simp only [pt, Prod.mk.injEq] at h3
    obtain ⟨rfl, rfl, -⟩ := h3
    have h4 := h1.1
    have h5 := h1.2
    have h6 : 0 ≤ β * (1 - β) := mul_nonneg h4 (by linarith)
    have h7 : β * (1 - β) ≤ 1 := by nlinarith
    exact ⟨h1, ⟨h6, h7⟩, ⟨mul_nonneg h4 h6, by nlinarith⟩, h2⟩
  have h2 : IsCompact {z : ℝ × ℝ × ℝ | ∃ β, Rel β z} := by
    convert! h1.image continuous_snd using 1
    ext z
    exact ⟨fun ⟨β, h⟩ ↦ ⟨(β, z), h, rfl⟩, fun ⟨⟨β, w⟩, h, h'⟩ ↦ ⟨β, h' ▸ h⟩⟩
  exact isCompact_iff_compactSpace.1 h2

/-- The height of a point. -/
@[expose] public def height (x : Loop) : ℝ := x.val.2.2

public theorem continuous_height : Continuous height := by unfold height; fun_prop

/-- The relation between parameters and points. -/
@[expose] public def At (β : ℝ) (x : Loop) : Prop := Rel β x.val

public theorem isClosed_at : IsClosed {p : ℝ × Loop | At p.1 p.2} :=
  isClosed_rel.preimage (f := fun p : ℝ × Loop ↦ (p.1, p.2.val)) (by fun_prop)

theorem rel_phi {β : ℝ} (h : β ∈ Icc (0 : ℝ) 1) : Rel β (pt β (wave β)) :=
  ⟨h, wave_mem β, rfl, Or.inr rfl⟩

theorem rel_bar (s : ℝ) : Rel 1 (pt 1 (max (-1) (min s 1))) :=
  ⟨⟨zero_le_one, le_refl 1⟩, ⟨le_max_left _ _, max_le (by norm_num) (min_le_right _ _)⟩, rfl,
    Or.inl rfl⟩

/-- The ray. -/
public noncomputable def phi (β : ℝ) : Loop :=
  ⟨pt (max 0 (min β 1)) (wave (max 0 (min β 1))), _, rel_phi ⟨le_max_left _ _,
    max_le zero_le_one (min_le_right _ _)⟩⟩

/-- The bar. -/
public noncomputable def bar (s : ℝ) : Loop := ⟨pt 1 (max (-1) (min s 1)), 1, rel_bar s⟩

theorem phi_val {β : ℝ} (h : β ∈ Icc (0 : ℝ) 1) : (phi β).val = pt β (wave β) := by
  simp only [phi, min_eq_left h.2, max_eq_right h.1]

theorem bar_val {s : ℝ} (h : s ∈ Icc (-1 : ℝ) 1) : (bar s).val = pt 1 s := by
  simp only [bar, min_eq_left h.2, max_eq_right h.1]

public theorem height_phi {β : ℝ} (h : β ∈ Ico (0 : ℝ) 1) : height (phi β) = wave β := by
  rw [height, phi_val ⟨h.1, h.2.le⟩, pt]

public theorem height_bar {s : ℝ} (h : s ∈ Icc (-1 : ℝ) 1) : height (bar s) = s := by
  rw [height, bar_val h, pt]

public theorem height_mem (x : Loop) : height x ∈ Icc (-1 : ℝ) 1 := by
  obtain ⟨β, h⟩ := x.property
  exact h.2.1

public theorem at_iff {β : ℝ} (h : β ∈ Ico (0 : ℝ) 1) (x : Loop) : At β x ↔ x = phi β := by
  constructor
  · rintro ⟨-, -, h1, h2⟩
    refine Subtype.ext ?_
    rw [phi_val ⟨h.1, h.2.le⟩, h1, h2.resolve_left h.2.ne]
  · rintro rfl
    rw [At, phi_val ⟨h.1, h.2.le⟩]
    exact rel_phi ⟨h.1, h.2.le⟩

public theorem at_one_iff (x : Loop) : At 1 x ↔ x = bar (height x) := by
  constructor
  · rintro ⟨-, h, h1, -⟩
    refine Subtype.ext ?_
    exact h1.trans (bar_val h).symm
  · intro h
    rw [h]
    exact rel_bar _

public theorem at_one_bar (s : ℝ) : At 1 (bar s) := rel_bar s

public theorem At.mem {β : ℝ} {x : Loop} (h : At β x) : β ∈ Icc (0 : ℝ) 1 := h.1

public theorem exists_at (x : Loop) : ∃ β, At β x := x.property

public theorem continuous_bar : Continuous bar :=
  Continuous.subtype_mk (by unfold pt; fun_prop) _

public theorem continuousOn_phi : ContinuousOn phi (Iio 1) := by
  refine continuousOn_iff_continuous_domRestrict.2 (Continuous.subtype_mk ?_ _)
  have h1 : Continuous fun β : Iio (1 : ℝ) ↦ max 0 (min β.val 1) := by fun_prop
  have h2 : Continuous fun β : Iio (1 : ℝ) ↦ wave (max 0 (min β.val 1)) :=
    continuousOn_wave.comp_continuous h1 fun β h ↦ by
      have h3 : max 0 (min β.val 1) < 1 := max_lt zero_lt_one (min_lt_of_left_lt β.property)
      exact h3.ne h
  unfold pt
  fun_prop

public theorem phi_zero : phi 0 = bar 0 := by
  refine Subtype.ext ?_
  rw [phi_val ⟨le_refl _, zero_le_one⟩, bar_val ⟨by norm_num, zero_le_one⟩]
  simp [pt, wave]

/-- A point of the open ray has only one parameter. -/
public theorem At.eq {β γ : ℝ} {x : Loop} (h : At β x) (h' : At γ x) (h0 : 0 < β) (h1 : β < 1) :
    γ = β := by
  have h2 := h.2.2.1.symm.trans h'.2.2.1
  simp only [pt, Prod.mk.injEq] at h2
  have h3 : 0 < β * (1 - β) := mul_pos h0 (by linarith)
  have h4 : β * (β * (1 - β)) = γ * (β * (1 - β)) := by rw [h2.2.1, h2.1]
  exact (mul_right_cancel₀ h3.ne' h4).symm

public theorem isOpen_ray {a b : ℝ} (ha : 0 ≤ a) (hb : b ≤ 1) :
    IsOpen {x : Loop | ∃ β ∈ Ioo a b, x = phi β} := by
  have h1 : {x : Loop | ∃ β ∈ Ioo a b, x = phi β} = {x | 0 < x.val.1} ∩
      ({x | a * x.val.1 < x.val.2.1} ∩ {x | x.val.2.1 < b * x.val.1}) := by
    ext x
    constructor
    · rintro ⟨β, h, rfl⟩
      have h2 : 0 < β * (1 - β) := mul_pos (ha.trans_lt h.1) (by linarith [h.2])
      simp only [mem_inter_iff, mem_ofPred_eq, phi_val ⟨(ha.trans_lt h.1).le, (h.2.trans_le hb).le⟩,
        pt]
      exact ⟨h2, mul_lt_mul_of_pos_right h.1 h2, mul_lt_mul_of_pos_right h.2 h2⟩
    · rintro ⟨h2, h3, h4⟩
      obtain ⟨β, h⟩ := exists_at x
      have h5 : x.val.1 = β * (1 - β) := congrArg Prod.fst h.2.2.1
      have h6 : x.val.2.1 = β * (β * (1 - β)) := congrArg (fun z ↦ z.2.1) h.2.2.1
      simp only [mem_ofPred_eq] at h2 h3 h4
      rw [h6, h5] at h3 h4
      rw [h5] at h2
      have h7 : β ∈ Ioo a b := ⟨lt_of_mul_lt_mul_right h3 h2.le, lt_of_mul_lt_mul_right h4 h2.le⟩
      exact ⟨β, h7, (at_iff ⟨h.1.1, h7.2.trans_le hb⟩ x).1 h⟩
  rw [h1]
  exact (isOpen_lt (by fun_prop) (by fun_prop)).inter
    ((isOpen_lt (by fun_prop) (by fun_prop)).inter (isOpen_lt (by fun_prop) (by fun_prop)))

/-- The parameter which belongs to a time. -/
theorem wave_div {t : ℝ} (ht : 0 ≤ t) : wave (t / (1 + t)) = Real.sin t := by
  have : (1 : ℝ) + t ≠ 0 := by positivity
  rw [wave]
  congr 1
  field_simp
  ring

/-- Every part of the bar is swept by arbitrarily late parts of the ray. -/
public theorem exists_sweep {a c d : ℝ} (ha : a < 1) (hc : -1 ≤ c) (hcd : c ≤ d) (hd : d ≤ 1) :
    ∃ u v, a < u ∧ 0 < u ∧ u ≤ v ∧ v < 1 ∧ wave u = c ∧ wave v = d ∧
      (∀ β ∈ Icc u v, wave β ∈ Icc c d) ∧ (c < d → u < v) := by
  obtain ⟨n, hn⟩ := exists_nat_gt (1 / (1 - a) + 1)
  have hpi := Real.pi_gt_three
  have h0 : 0 < 1 / (1 - a) := one_div_pos.2 (by linarith)
  have harc : Real.arcsin c ≤ Real.arcsin d := Real.monotone_arcsin hcd
  have h1 := Real.neg_pi_div_two_le_arcsin c
  have h2 := Real.arcsin_le_pi_div_two d
  let T : ℝ → ℝ := fun x ↦ x + n * (2 * Real.pi)
  have hT0 : ∀ x, Real.arcsin c ≤ x → 1 / (1 - a) < T x ∧ 0 < T x := by
    intro x hx
    have : 1 / (1 - a) < T x := by
      simp only [T]
      nlinarith
    exact ⟨this, h0.trans this⟩
  have hmono : ∀ {x y : ℝ}, 0 ≤ x → x ≤ y → x / (1 + x) ≤ y / (1 + y) := by
    intro x y hx hxy
    rw [div_le_div_iff₀ (by linarith) (by linarith)]
    nlinarith
  have hsin : ∀ x, Real.sin (T x) = Real.sin x := fun x ↦ Real.sin_add_nat_mul_two_pi x n
  obtain ⟨hu1, hu0⟩ := hT0 _ le_rfl
  obtain ⟨-, hv0⟩ := hT0 _ harc
  have hTuv : T (Real.arcsin c) ≤ T (Real.arcsin d) := by simpa [T] using harc
  refine ⟨T (Real.arcsin c) / (1 + T (Real.arcsin c)), T (Real.arcsin d) / (1 + T (Real.arcsin d)),
    ?_, by positivity, hmono hu0.le hTuv, ?_, ?_, ?_, ?_, ?_⟩
  · rw [lt_div_iff₀ (by linarith)]
    rw [div_lt_iff₀ (by linarith)] at hu1
    nlinarith
  · rw [div_lt_one (by linarith)]
    linarith
  · rw [wave_div hu0.le, hsin, Real.sin_arcsin hc (hcd.trans hd)]
  · rw [wave_div hv0.le, hsin, Real.sin_arcsin (hc.trans hcd) hd]
  · intro β hβ
    have hβ1 : β < 1 := hβ.2.trans_lt (by rw [div_lt_one (by linarith)]; linarith)
    have hβ0 : 0 < β := lt_of_lt_of_le (by positivity) hβ.1
    set t := β / (1 - β) with ht
    have hβt : β = t / (1 + t) := by
      have : 1 - β ≠ 0 := by linarith
      rw [ht]
      field_simp
      ring
    have ht0 : 0 < t := div_pos hβ0 (by linarith)
    have h3 : T (Real.arcsin c) ≤ t := by
      have h4 := hβ.1
      rw [hβt, div_le_div_iff₀ (by linarith) (by linarith)] at h4
      nlinarith
    have h4 : t ≤ T (Real.arcsin d) := by
      have h4 := hβ.2
      rw [hβt, div_le_div_iff₀ (by linarith) (by linarith)] at h4
      nlinarith
    have h5 : Real.sin t = Real.sin (t - n * (2 * Real.pi)) :=
      (Real.sin_sub_nat_mul_two_pi t n).symm
    change Real.sin t ∈ Icc c d
    simp only [T] at h3 h4
    rw [h5]
    constructor
    · rw [← Real.sin_arcsin hc (hcd.trans hd)]
      exact Real.sin_le_sin_of_le_of_le_pi_div_two h1 (by linarith) (by linarith)
    · rw [← Real.sin_arcsin (hc.trans hcd) hd]
      exact Real.sin_le_sin_of_le_of_le_pi_div_two (by linarith) h2 (by linarith)
  · intro h
    have h3 : Real.arcsin c < Real.arcsin d := Real.strictMonoOn_arcsin ⟨hc, hcd.trans hd⟩
      ⟨hc.trans hcd, hd⟩ h
    have h4 : T (Real.arcsin c) < T (Real.arcsin d) := by simpa [T] using h3
    rw [div_lt_div_iff₀ (by linarith) (by linarith)]
    nlinarith

/-- Late points of the ray are close to the points of the bar of the same height. -/
public theorem exists_late {U : Set Loop} (hU : IsOpen U) {c d : ℝ}
    (h : ∀ s ∈ Icc c d, bar s ∈ U) :
    ∃ a < 1, 0 < a ∧ ∀ β ∈ Ioo a 1, wave β ∈ Icc c d → phi β ∈ U := by
  have h1 : IsCompact ({p : ℝ × Loop | At p.1 p.2} ∩
      ((Icc 0 1 ×ˢ univ) ∩ ((fun p ↦ height p.2) ⁻¹' Icc c d ∩ (fun p ↦ p.2) ⁻¹' Uᶜ))) := by
    refine (isCompact_Icc.prod isCompact_univ).of_isClosed_subset (isClosed_at.inter
      ((isClosed_Icc.prod isClosed_univ).inter ((isClosed_Icc.preimage
      (continuous_height.comp continuous_snd)).inter
      (hU.isClosed_compl.preimage continuous_snd)))) fun p hp ↦ hp.2.1
  have h2 : IsClosed (Prod.fst '' ({p : ℝ × Loop | At p.1 p.2} ∩
      ((Icc 0 1 ×ˢ univ) ∩ ((fun p ↦ height p.2) ⁻¹' Icc c d ∩ (fun p ↦ p.2) ⁻¹' Uᶜ)))) :=
    (h1.image continuous_fst).isClosed
  have h3 : (1 : ℝ) ∈ (Prod.fst '' ({p : ℝ × Loop | At p.1 p.2} ∩
      ((Icc 0 1 ×ˢ univ) ∩ ((fun p ↦ height p.2) ⁻¹' Icc c d ∩ (fun p ↦ p.2) ⁻¹' Uᶜ))))ᶜ := by
    rintro ⟨⟨β, x⟩, ⟨h4, -, h5, h6⟩, h7⟩
    dsimp only at h7
    subst h7
    exact h6 (by
      dsimp only
      rw [(at_one_iff x).1 h4]
      exact h _ h5)
  obtain ⟨ε, hε, h4⟩ := Metric.isOpen_iff.1 h2.isOpen_compl _ h3
  refine ⟨max (1 / 2) (1 - ε), max_lt (by norm_num) (by linarith), by positivity,
    fun β hβ hw ↦ by_contra fun hn ↦ ?_⟩
  have h5 := (le_max_left _ _).trans_lt hβ.1
  have h6 := (le_max_right _ _).trans_lt hβ.1
  have h7 : β ∈ Ico (0 : ℝ) 1 := ⟨by linarith, hβ.2⟩
  refine h4 (show β ∈ Metric.ball 1 ε from ?_) ⟨(β, phi β),
    ⟨(at_iff h7 _).2 rfl, ⟨⟨h7.1, h7.2.le⟩, mem_univ _⟩, ?_, hn⟩, rfl⟩
  · rw [Metric.mem_ball, Real.dist_eq, abs_lt]
    constructor <;> linarith [hβ.2]
  · change height (phi β) ∈ Icc c d
    rwa [height_phi h7]

end TopologyByExample.OpenProblems.Resolved.SineLoop
