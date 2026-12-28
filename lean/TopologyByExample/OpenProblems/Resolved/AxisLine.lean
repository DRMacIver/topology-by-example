/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.Axis
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# The axis of a fixed point free homeomorphism

Let `h` be a homeomorphism without fixed points of a Hausdorff space in which any two points are
joined by exactly one arc. There is an injective continuous map `φ` of the real line into the
space with `h (φ t) = φ (t + 1)`. No arc contains a half-line of `φ`, and every point off the line
is joined to exactly one point of the line by an arc that meets the line only at its end.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter

namespace TopologyByExample.ArcAxis

universe u

variable {X : Type u} [TopologicalSpace X] [T2Space X]

/-- The arcs `h ^ n [x, h x]` of a suitable point `x` form a line on which `h` is the unit
translation. -/
theorem exists_line [ArcConnectedSpace X] [Nonempty X] (hu : UniqueArcs X) (h : X ≃ₜ X)
    (hfix : ∀ x, h x ≠ x) :
    ∃ φ : ℝ → X, Continuous φ ∧ Function.Injective φ ∧ ∀ t, h (φ t) = φ (t + 1) := by
  obtain ⟨p, hp, hpi, hp1, hps⟩ := exists_start hu h hfix
  let φ (t : ℝ) : X := (h ^ ⌊t⌋ : X ≃ₜ X) (p (Int.fract t))
  have hstep (n : ℤ) (x : X) : (h ^ (n + 1) : X ≃ₜ X) x = h ((h ^ n : X ≃ₜ X) x) := by
    rw [add_comm, zpow_one_add]
    rfl
  have hstep' (n : ℤ) (x : X) : (h ^ (n + 1) : X ≃ₜ X) x = (h ^ n : X ≃ₜ X) (h x) := by
    rw [zpow_add_one]
    rfl
  have hφ (t : ℝ) : h (φ t) = φ (t + 1) := by
    simp only [φ, Int.floor_add_one, Int.fract_add_one, hstep]
  have hpiece (n : ℤ) {t : ℝ} (ht : t ∈ Icc (n : ℝ) (n + 1)) :
      φ t = (h ^ n : X ≃ₜ X) (p (t - n)) := by
    rcases ht.2.eq_or_lt with rfl | hlt
    · have h1 : ⌊(n : ℝ) + 1⌋ = n + 1 := by rw [Int.floor_add_one, Int.floor_intCast]
      have h2 : Int.fract ((n : ℝ) + 1) = 0 := by rw [Int.fract_add_one, Int.fract_intCast]
      simp only [φ, h1, h2, hstep', add_sub_cancel_left, hp1]
    · have h1 : ⌊t⌋ = n := Int.floor_eq_iff.mpr ⟨ht.1, hlt⟩
      simp only [φ, Int.fract, h1]
  have hcon (n : ℤ) : ContinuousOn φ (Icc (n : ℝ) (n + 1)) := by
    refine ContinuousOn.congr ?_ fun t ht ↦ hpiece n ht
    exact ((h ^ n : X ≃ₜ X).continuous.comp
      (hp.comp (continuous_id.sub continuous_const))).continuousOn
  have hφc : Continuous φ := by
    refine continuous_iff_continuousAt.mpr fun t ↦ ?_
    have h1 : ContinuousOn φ (Icc ((⌊t⌋ - 1 : ℤ) : ℝ) ((⌊t⌋ - 1 : ℤ) + 1) ∪
        Icc (⌊t⌋ : ℝ) (⌊t⌋ + 1)) :=
      (hcon _).union_of_isClosed (hcon _) isClosed_Icc isClosed_Icc
    refine h1.continuousAt ?_
    have h2 := Int.floor_le t
    have h3 := Int.lt_floor_add_one t
    refine mem_of_superset (Ioo_mem_nhds (a := (⌊t⌋ : ℝ) - 1) (b := ⌊t⌋ + 1) (by linarith) h3) ?_
    intro s hs
    push_cast
    rcases le_total s ⌊t⌋ with h4 | h4
    · exact .inl ⟨hs.1.le, by linarith⟩
    · exact .inr ⟨h4, hs.2.le⟩
  have hφp {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) : φ t = p t := by
    have h1 := hpiece 0 (t := t) (by simpa using ht)
    rw [h1, zpow_zero]
    simp
  have hshift {a b : ℝ} (hi : InjOn φ (Icc a b)) : InjOn φ (Icc (a + 1) (b + 1)) := by
    intro s hs t ht hst
    have hs' : s - 1 ∈ Icc a b := ⟨by linarith [hs.1], by linarith [hs.2]⟩
    have ht' : t - 1 ∈ Icc a b := ⟨by linarith [ht.1], by linarith [ht.2]⟩
    have h1 : φ (s - 1) = φ (t - 1) := h.injective (by
      rw [hφ, hφ, sub_add_cancel, sub_add_cancel, hst])
    linarith [hi hs' ht' h1]
  have hinj (n : ℕ) : InjOn φ (Icc 0 ((n : ℝ) + 1)) := by
    induction n with
    | zero =>
      rw [Nat.cast_zero, zero_add]
      exact hpi.congr fun t ht ↦ (hφp ht).symm
    | succ n ih =>
      have ih' := hshift ih
      rw [zero_add] at ih'
      push_cast
      have hn : (0 : ℝ) ≤ n := n.cast_nonneg
      have key {s t : ℝ} (hs : s ∈ Icc 0 ((n : ℝ) + 1 + 1)) (ht : t ∈ Icc 0 ((n : ℝ) + 1 + 1))
          (hst : φ s = φ t) (hlt : s < t) : False := by
        by_cases h1 : 1 ≤ s
        · exact hlt.ne (ih' ⟨h1, hs.2⟩ ⟨h1.trans hlt.le, ht.2⟩ hst)
        push Not at h1
        by_cases h2 : t ≤ n + 1
        · exact hlt.ne (ih ⟨hs.1, by linarith⟩ ⟨ht.1, h2⟩ hst)
        push Not at h2
        have ht1 : 1 < t := by linarith
        have himg := hu.image_eq_swap h1 ht1 hφc.continuousOn
          (ih.mono (Icc_subset_Icc hs.1 (by linarith))) hφc.continuousOn
          (ih'.mono (Icc_subset_Icc_right ht.2)) hst rfl
        obtain ⟨r, hr1, hr2⟩ := exists_between (lt_min ht1 one_lt_two)
        have hrt := hr2.trans_le (min_le_left _ _)
        have hr2' := hr2.trans_le (min_le_right _ _)
        obtain ⟨q, hq, hqr⟩ : φ r ∈ φ '' Icc s 1 := himg ▸ mem_image_of_mem φ ⟨hr1.le, hrt.le⟩
        have hq' : q ∈ Icc (0 : ℝ) 1 := ⟨hs.1.trans hq.1, hq.2⟩
        have hr' : r - 1 ∈ Icc (0 : ℝ) 1 := ⟨by linarith, by linarith⟩
        have h3 : p q = h (p (r - 1)) := by
          rw [← hφp hq', ← hφp hr', hφ, sub_add_cancel, hqr]
        have h4 := hps q hq' _ hr' h3
        rw [h4] at hqr
        exact hr1.ne (ih' ⟨le_rfl, by linarith⟩ ⟨hr1.le, by linarith [ht.2]⟩ hqr)
      intro s hs t ht hst
      rcases lt_trichotomy s t with hlt | heq | hlt
      · exact (key hs ht hst hlt).elim
      · exact heq
      · exact (key ht hs hst.symm hlt).elim
  have hinj' (m : ℕ) : ∀ n : ℕ, InjOn φ (Icc (-(m : ℝ)) (n : ℝ)) := by
    induction m with
    | zero =>
      intro n
      rw [Nat.cast_zero, neg_zero]
      exact (hinj n).mono (Icc_subset_Icc_right (by linarith))
    | succ m ih =>
      intro n s hs t ht hst
      push_cast at hs ht
      have h1 := ih (n + 1) (x₁ := s + 1) (x₂ := t + 1)
        ⟨by linarith [hs.1], by push_cast; linarith [hs.2]⟩
        ⟨by linarith [ht.1], by push_cast; linarith [ht.2]⟩ (by rw [← hφ, ← hφ, hst])
      linarith
  refine ⟨φ, hφc, fun s t hst ↦ ?_, hφ⟩
  obtain ⟨n, hn⟩ := exists_nat_ge (max |s| |t|)
  have hs := abs_le.mp ((le_max_left _ _).trans hn)
  have ht := abs_le.mp ((le_max_right _ _).trans hn)
  exact hinj' n n ⟨hs.1, hs.2⟩ ⟨ht.1, ht.2⟩ hst

/-- An arc contains no half-line of the axis. -/
theorem not_forall_mem {h : X ≃ₜ X} (hfix : ∀ x, h x ≠ x) {φ γ : ℝ → X} (hφc : Continuous φ)
    (hφi : Function.Injective φ) (hφ : ∀ t, h (φ t) = φ (t + 1)) (hγ : Continuous γ)
    (hγi : InjOn γ (Icc 0 1)) : ¬ ∀ t, 0 ≤ t → φ t ∈ γ '' Icc 0 1 := by
  intro hall
  choose! g hgI hg using hall
  have hemb : IsEmbedding fun t : Icc (0 : ℝ) 1 ↦ γ t :=
    ((hγ.comp continuous_subtypeVal).isClosedEmbedding fun s t hst ↦
      Subtype.ext (hγi s.property t.property hst)).isEmbedding
  let f (s : ℝ) : Icc (0 : ℝ) 1 := ⟨g (Real.exp s), hgI _ (Real.exp_pos s).le⟩
  have hfγ (s : ℝ) : γ (f s) = φ (Real.exp s) := hg _ (Real.exp_pos s).le
  have hf : Continuous f := by
    rw [hemb.continuous_iff]
    have : (fun t : Icc (0 : ℝ) 1 ↦ γ t) ∘ f = φ ∘ Real.exp := funext hfγ
    rw [this]
    exact hφc.comp Real.continuous_exp
  have hfi : Function.Injective f := fun s t hst ↦
    Real.exp_injective (hφi (by rw [← hfγ, ← hfγ, hst]))
  obtain ⟨l, hl⟩ : ∃ l : Icc (0 : ℝ) 1, Tendsto f atTop (𝓝 l) := by
    rcases hf.strictMono_of_inj hfi with hm | hm
    · exact ⟨_, tendsto_atTop_ciSup hm.monotone (OrderTop.bddAbove _)⟩
    · exact ⟨_, tendsto_atTop_ciInf hm.antitone (OrderBot.bddBelow _)⟩
  have h1 : Tendsto (fun s ↦ φ (Real.exp s)) atTop (𝓝 (γ l)) := by
    simp only [← hfγ]
    exact ((hγ.comp continuous_subtypeVal).tendsto l).comp hl
  have hlog : Tendsto (fun s : ℝ ↦ Real.log (Real.exp s + 1)) atTop atTop :=
    Real.tendsto_log_atTop.comp (tendsto_atTop_add_const_right _ _ Real.tendsto_exp_atTop)
  have h2 : Tendsto (fun s ↦ φ (Real.exp s + 1)) atTop (𝓝 (γ l)) := by
    refine (h1.comp hlog).congr fun s ↦ ?_
    simp only [Function.comp_apply]
    rw [Real.exp_log (by positivity)]
  have h3 : Tendsto (fun s ↦ φ (Real.exp s + 1)) atTop (𝓝 (h (γ l))) := by
    simp only [← hφ]
    exact (h.continuous.tendsto _).comp h1
  exact hfix _ (tendsto_nhds_unique h3 h2)

/-- Every point off the axis is joined to the axis by an arc that meets it only at its end. -/
theorem exists_approach [ArcConnectedSpace X] (hu : UniqueArcs X) {h : X ≃ₜ X}
    (hfix : ∀ x, h x ≠ x) {φ : ℝ → X} (hφc : Continuous φ) (hφi : Function.Injective φ)
    (hφ : ∀ t, h (φ t) = φ (t + 1)) {y : X} (hy : y ∉ range φ) :
    ∃ γ : ℝ → X, Continuous γ ∧ InjOn γ (Icc 0 1) ∧ γ 0 = y ∧ γ 1 ∈ range φ ∧
      ∀ s ∈ Ico (0 : ℝ) 1, γ s ∉ range φ := by
  obtain ⟨γ, hγ, hγi, h0, h1⟩ := exists_path (x := y) (y := φ 0) fun h ↦ hy ⟨0, h.symm⟩
  have h11 : (1 : ℝ) ∈ Icc (0 : ℝ) 1 := ⟨zero_le_one, le_rfl⟩
  have key {u t : ℝ} (hu0 : u ∈ Icc (0 : ℝ) 1) (hut : γ u = φ t) :
      φ '' uIcc 0 t ⊆ γ '' Icc 0 1 := by
    rcases hu0.2.eq_or_lt with rfl | hu1
    · have ht : t = 0 := hφi (hut.symm.trans h1)
      rw [ht, uIcc_self, image_singleton, singleton_subset_iff, ← h1]
      exact mem_image_of_mem γ h11
    have hsub : γ '' Icc u 1 ⊆ γ '' Icc 0 1 := image_mono (Icc_subset_Icc_left hu0.1)
    have hγu := hγi.mono (Icc_subset_Icc_left hu0.1)
    rcases lt_trichotomy t 0 with ht | rfl | ht
    · rw [uIcc_of_ge ht.le, ← hu.image_eq hu1 ht hγ.continuousOn hγu hφc.continuousOn hφi.injOn
        hut h1]
      exact hsub
    · exact (hu1.ne (hγi hu0 h11 (hut.trans h1.symm))).elim
    · rw [uIcc_of_le ht.le, ← hu.image_eq_swap hu1 ht hγ.continuousOn hγu hφc.continuousOn
        hφi.injOn hut h1]
      exact hsub
  obtain ⟨T, hT⟩ : ∃ T, ∀ u ∈ Icc (0 : ℝ) 1, ∀ t, γ u = φ t → t ≤ T := by
    by_contra! hc
    refine not_forall_mem hfix hφc hφi hφ hγ hγi fun t ht ↦ ?_
    obtain ⟨u, hu0, t', hut, htt'⟩ := hc t
    exact key hu0 hut (mem_image_of_mem φ (by
      rw [uIcc_of_le (ht.trans htt'.le)]
      exact ⟨ht, htt'.le⟩))
  obtain ⟨T', hT'⟩ : ∃ T, ∀ u ∈ Icc (0 : ℝ) 1, ∀ t, γ u = φ t → T ≤ t := by
    by_contra! hc
    refine not_forall_mem (h := h.symm) (φ := fun t ↦ φ (-t))
      (fun x hx ↦ hfix x (h.symm_apply_eq.mp hx).symm) (hφc.comp continuous_neg)
      (hφi.comp neg_injective) (fun t ↦ ?_) hγ hγi fun t ht ↦ ?_
    · rw [h.symm_apply_eq, hφ]
      congr 1
      ring
    · obtain ⟨u, hu0, t', hut, htt'⟩ := hc (-t)
      exact key hu0 hut (mem_image_of_mem φ (by
        rw [uIcc_of_ge (by linarith)]
        exact ⟨htt'.le, by linarith⟩))
  have hS : IsCompact (Icc 0 1 ∩ γ ⁻¹' (φ '' Icc T' T)) := isCompact_Icc.inter_right
    ((isCompact_Icc.image hφc).isClosed.preimage hγ)
  have hmem {u : ℝ} (hu0 : u ∈ Icc (0 : ℝ) 1) (hur : γ u ∈ range φ) :
      u ∈ Icc 0 1 ∩ γ ⁻¹' (φ '' Icc T' T) := by
    obtain ⟨t, ht⟩ := hur
    exact ⟨hu0, t, ⟨hT' u hu0 t ht.symm, hT u hu0 t ht.symm⟩, ht⟩
  obtain ⟨u, ⟨hu0, t, -, htu⟩, hmin⟩ := hS.exists_isLeast ⟨1, hmem h11 ⟨0, h1.symm⟩⟩
  have hupos : 0 < u := by
    refine lt_of_le_of_ne hu0.1 ?_
    rintro rfl
    exact hy ⟨t, htu.trans h0⟩
  have hmaps {s : ℝ} (hs : s ∈ Icc (0 : ℝ) 1) : u * s ∈ Icc (0 : ℝ) 1 :=
    ⟨mul_nonneg hu0.1 hs.1, (mul_le_of_le_one_right hu0.1 hs.2).trans hu0.2⟩
  refine ⟨fun s ↦ γ (u * s), by fun_prop, fun s hs t ht hst ↦ ?_, ?_, ?_, fun s hs hr ↦ ?_⟩
  · exact mul_left_cancel₀ hupos.ne' (hγi (hmaps hs) (hmaps ht) hst)
  · simp only [mul_zero, h0]
  · simp only [mul_one]
    exact ⟨t, htu⟩
  · have h2 := hmin (hmem (hmaps ⟨hs.1, hs.2.le⟩) hr)
    nlinarith [hs.2]

/-- The point where the axis is reached does not depend on the arc. -/
theorem approach_unique (hu : UniqueArcs X) {φ γ γ' : ℝ → X} (hφc : Continuous φ)
    (hφi : Function.Injective φ) (hγ : Continuous γ) (hγi : InjOn γ (Icc 0 1))
    (hγ' : Continuous γ') (hγi' : InjOn γ' (Icc 0 1)) (h0 : γ 0 = γ' 0) {t t' : ℝ}
    (h1 : γ 1 = φ t) (h1' : γ' 1 = φ t') (hr : ∀ s ∈ Ico (0 : ℝ) 1, γ s ∉ range φ)
    (hr' : ∀ s ∈ Ico (0 : ℝ) 1, γ' s ∉ range φ) : t' ≤ t := by
  by_contra! hlt
  let c (s : ℝ) : X := if s ≤ 1 then γ s else φ (t + (s - 1))
  have hc : Continuous c := by
    refine Continuous.if_le hγ (by fun_prop) continuous_id continuous_const fun s hs ↦ ?_
    rw [hs, h1, sub_self, add_zero]
  have hcl {s : ℝ} (hs : s ≤ 1) : c s = γ s := by simp only [c, hs, ite_true]
  have hcg {s : ℝ} (hs : 1 < s) : c s = φ (t + (s - 1)) := by
    simp only [c, not_le.mpr hs, ite_false]
  have hmix {s r : ℝ} (hs0 : 0 ≤ s) (hs : s ≤ 1) (hr1 : 1 < r) : c s ≠ c r := by
    rw [hcl hs, hcg hr1]
    rcases hs.eq_or_lt with rfl | hs1
    · rw [h1]
      intro h
      linarith [hφi h]
    · exact fun h ↦ hr s ⟨hs0, hs1⟩ ⟨_, h.symm⟩
  have hci : InjOn c (Icc 0 (1 + (t' - t))) := by
    intro s hs r hr2 hsr
    rcases le_or_gt s 1 with hs1 | hs1 <;> rcases le_or_gt r 1 with hr1 | hr1
    · rw [hcl hs1, hcl hr1] at hsr
      exact hγi ⟨hs.1, hs1⟩ ⟨hr2.1, hr1⟩ hsr
    · exact (hmix hs.1 hs1 hr1 hsr).elim
    · exact (hmix hr2.1 hr1 hs1 hsr.symm).elim
    · rw [hcg hs1, hcg hr1] at hsr
      linarith [hφi hsr]
  have himg := hu.image_eq (a := 0) (b := 1 + (t' - t)) (by linarith) zero_lt_one
    hc.continuousOn hci hγ'.continuousOn hγi' (by rw [hcl zero_le_one, h0]) (by
      rw [hcg (by linarith), h1']
      congr 1
      ring)
  obtain ⟨s, hs, hsc⟩ : c 1 ∈ γ' '' Icc 0 1 :=
    himg ▸ mem_image_of_mem c ⟨zero_le_one, by linarith⟩
  rw [hcl le_rfl, h1] at hsc
  rcases hs.2.eq_or_lt with rfl | hs1
  · rw [h1'] at hsc
    exact hlt.ne (hφi hsc).symm
  · exact hr' s ⟨hs.1, hs1⟩ ⟨t, hsc.symm⟩

end TopologyByExample.ArcAxis
