/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.ZigzagPath
public import Mathlib.Topology.Homeomorph.Defs
import Mathlib.Order.Monotone.Union
import Mathlib.Tactic

/-!
# The wave on the half-line

This file contains the elementary properties of the map `twist`, the definition of the map `wave`
(a concatenation of the paths `zig (level i)`), and the construction of a homeomorphism `θ` such
that `twist (wave s) - wave (θ s)` tends to zero.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.ZigzagPath

public section

section Twist

variable {y z e : ℝ}

theorem twist_of_nonneg (h : 0 ≤ y) : twist y = 2 * y / (1 + y) := ite_eq_left h

theorem twist_of_nonpos (h : y ≤ 0) : twist y = y / (2 + y) := by
  rcases h.eq_or_lt with rfl | h
  · simp [twist]
  · exact ite_eq_right (not_le.2 h)

theorem twist_nonneg (h : 0 ≤ y) : 0 ≤ twist y := by
  rw [twist_of_nonneg h]; positivity

theorem twist_nonpos (h0 : -1 ≤ y) (h : y ≤ 0) : twist y ≤ 0 := by
  rw [twist_of_nonpos h]; exact div_nonpos_of_nonpos_of_nonneg h (by linarith)

theorem twist_neg_twist (h0 : -1 ≤ y) : twist (-twist y) = -y := by
  rcases le_total 0 y with h | h
  · have h2 := twist_nonneg h
    rw [twist_of_nonpos (by linarith), twist_of_nonneg h]
    have : 1 + y ≠ 0 := by positivity
    have h3 : 2 + -(2 * y / (1 + y)) = 2 / (1 + y) := by field_simp; ring
    rw [h3]; field_simp
  · have h2 := twist_nonpos h0 h
    rw [twist_of_nonneg (by linarith), twist_of_nonpos h]
    have : 2 + y ≠ 0 := by linarith
    have h3 : 1 + -(y / (2 + y)) = 2 / (2 + y) := by field_simp; ring
    rw [h3]; field_simp

theorem twist_one : twist 1 = 1 := by rw [twist_of_nonneg zero_le_one]; norm_num

theorem twist_neg_one : twist (-1) = -1 := by rw [twist_of_nonpos (by norm_num)]; norm_num

theorem twist_zero : twist 0 = 0 := by rw [twist_of_nonneg le_rfl]; norm_num

theorem twist_sub_one (h0 : 0 ≤ e) (h1 : e ≤ 1) : twist (e - 1) = twist e - 1 := by
  rw [twist_of_nonneg h0, twist_of_nonpos (by linarith)]
  have : 1 + e ≠ 0 := by positivity
  rw [show 2 + (e - 1) = 1 + e by ring]
  field_simp; ring

theorem strictMonoOn_twist : StrictMonoOn twist (Icc (-1) 1) := by
  intro y hy z hz hyz
  rcases le_total 0 y with h | h
  · rw [twist_of_nonneg h, twist_of_nonneg (h.trans hyz.le),
      div_lt_div_iff₀ (by linarith) (by linarith)]
    nlinarith
  · rcases le_total z 0 with h' | h'
    · rw [twist_of_nonpos h, twist_of_nonpos h',
        div_lt_div_iff₀ (by linarith [hy.1]) (by linarith [hz.1])]
      nlinarith
    · rcases h.eq_or_lt with rfl | h
      · rw [twist_zero, twist_of_nonneg h']; positivity
      · refine lt_of_lt_of_le ?_ (twist_nonneg h')
        rw [twist_of_nonpos h.le]
        exact div_neg_of_neg_of_pos h (by linarith [hy.1])

theorem continuousOn_twist : ContinuousOn twist (Icc (-1) 1) := by
  have h1 : ContinuousOn twist (Icc (-1) 0) := by
    refine ContinuousOn.congr (f := fun y ↦ y / (2 + y)) ?_ fun y hy ↦ twist_of_nonpos hy.2
    exact continuousOn_id.div (by fun_prop) fun y hy ↦ by linarith [hy.1]
  have h2 : ContinuousOn twist (Icc 0 1) := by
    refine ContinuousOn.congr (f := fun y ↦ 2 * y / (1 + y)) ?_ fun y hy ↦ twist_of_nonneg hy.1
    exact ContinuousOn.div (by fun_prop) (by fun_prop) fun y hy ↦ by linarith [hy.1]
  rw [← Icc_union_Icc_eq_Icc (a := (-1 : ℝ)) (b := 0) (by norm_num) zero_le_one]
  exact h1.union_of_isClosed h2 isClosed_Icc isClosed_Icc

theorem twist_mem (hy : y ∈ Icc (-1 : ℝ) 1) : twist y ∈ Icc (-1 : ℝ) 1 := by
  have h1 := strictMonoOn_twist.monotoneOn (left_mem_Icc.2 (by norm_num)) hy hy.1
  have h2 := strictMonoOn_twist.monotoneOn hy (right_mem_Icc.2 (by norm_num)) hy.2
  rw [twist_neg_one] at h1
  rw [twist_one] at h2
  exact ⟨h1, h2⟩

end Twist

section Reparam

/-- The path `A` on `[a, b]` is a reparametrisation of the path `B` on `[c, d]`. -/
private def Match (A B : ℝ → ℝ) (a b c d : ℝ) : Prop :=
  ∃ τ : ℝ → ℝ, ContinuousOn τ (Icc a b) ∧ StrictMonoOn τ (Icc a b) ∧ τ a = c ∧ τ b = d ∧
    ∀ t ∈ Icc a b, A t = B (τ t)

private theorem Match.trans {A B : ℝ → ℝ} {a b b' c d d' : ℝ} (hab : a ≤ b) (hb : b ≤ b')
    (h : Match A B a b c d) (h' : Match A B b b' d d') : Match A B a b' c d' := by
  obtain ⟨τ, h1, h2, h3, h4, h5⟩ := h
  obtain ⟨σ, g1, g2, g3, g4, g5⟩ := h'
  let ρ : ℝ → ℝ := fun t ↦ if t ≤ b then τ t else σ t
  have e1 : EqOn ρ τ (Icc a b) := fun t ht ↦ ite_eq_left ht.2
  have e2 : EqOn ρ σ (Icc b b') := fun t ht ↦ by
    rcases ht.1.eq_or_lt with rfl | h
    · exact (ite_eq_left le_rfl).trans (h4.trans g3.symm)
    · exact ite_eq_right (not_le.2 h)
  have hU : Icc a b' = Icc a b ∪ Icc b b' := (Icc_union_Icc_eq_Icc hab hb).symm
  refine ⟨ρ, ?_, ?_, ?_, ?_, fun t ht ↦ ?_⟩
  · rw [hU]
    exact (h1.congr e1).union_of_isClosed (g1.congr e2) isClosed_Icc isClosed_Icc
  · rw [hU]
    exact StrictMonoOn.union (StrictMonoOn.congr h2 e1.symm) (StrictMonoOn.congr g2 e2.symm)
      (isGreatest_Icc hab) (isLeast_Icc hb)
  · rw [e1 (left_mem_Icc.2 hab), h3]
  · rw [e2 (right_mem_Icc.2 hb), g4]
  · rw [hU] at ht
    rcases ht with ht | ht
    · rw [e1 ht, h5 t ht]
    · rw [e2 ht, g5 t ht]

private theorem match_up {F G : ℝ → ℝ} {a b c d p q v w : ℝ}
    (hF : ∀ t ∈ Icc a b, F t = t + p) (hG : ∀ r ∈ Icc c d, G r = r + q) (hab : a ≤ b)
    (hv : a + p = v) (hw : b + p = w) (hc : twist v = c + q) (hd : twist w = d + q)
    (h0 : -1 ≤ v) (h1 : w ≤ 1) : Match (fun t ↦ twist (F t)) G a b c d := by
  have hm : MapsTo (fun t ↦ t + p) (Icc a b) (Icc (-1) 1) := fun t ht ↦
    ⟨by linarith [ht.1], by linarith [ht.2]⟩
  have hs : StrictMonoOn (fun t ↦ twist (t + p) - q) (Icc a b) := fun t ht s hs hts ↦
    sub_lt_sub_right (strictMonoOn_twist (hm ht) (hm hs) (by simpa using hts)) q
  refine ⟨fun t ↦ twist (t + p) - q, ?_, hs, ?_, ?_, fun t ht ↦ ?_⟩
  · exact (continuousOn_twist.comp (by fun_prop) hm).sub continuousOn_const
  · change twist (a + p) - q = c
    rw [hv, hc]; ring
  · change twist (b + p) - q = d
    rw [hw, hd]; ring
  · have h2 : twist (a + p) - q ≤ twist (t + p) - q :=
      hs.monotoneOn (left_mem_Icc.2 hab) ht ht.1
    have h3 : twist (t + p) - q ≤ twist (b + p) - q :=
      hs.monotoneOn ht (right_mem_Icc.2 hab) ht.2
    rw [hv, hc] at h2
    rw [hw, hd] at h3
    change twist (F t) = G (twist (t + p) - q)
    rw [hF t ht, hG _ ⟨by linarith, by linarith⟩]; ring

private theorem match_down {F G : ℝ → ℝ} {a b c d p q v w : ℝ}
    (hF : ∀ t ∈ Icc a b, F t = p - t) (hG : ∀ r ∈ Icc c d, G r = q - r) (hab : a ≤ b)
    (hv : p - a = v) (hw : p - b = w) (hc : twist v = q - c) (hd : twist w = q - d)
    (h0 : -1 ≤ w) (h1 : v ≤ 1) : Match (fun t ↦ twist (F t)) G a b c d := by
  have hm : MapsTo (fun t ↦ p - t) (Icc a b) (Icc (-1) 1) := fun t ht ↦
    ⟨by linarith [ht.2], by linarith [ht.1]⟩
  have hs : StrictMonoOn (fun t ↦ q - twist (p - t)) (Icc a b) := fun t ht s hs hts ↦
    sub_lt_sub_left (strictMonoOn_twist (hm hs) (hm ht) (by simpa using hts)) q
  refine ⟨fun t ↦ q - twist (p - t), ?_, hs, ?_, ?_, fun t ht ↦ ?_⟩
  · exact continuousOn_const.sub (continuousOn_twist.comp (by fun_prop) hm)
  · change q - twist (p - a) = c
    rw [hv, hc]; ring
  · change q - twist (p - b) = d
    rw [hw, hd]; ring
  · have h2 : q - twist (p - a) ≤ q - twist (p - t) :=
      hs.monotoneOn (left_mem_Icc.2 hab) ht ht.1
    have h3 : q - twist (p - t) ≤ q - twist (p - b) :=
      hs.monotoneOn ht (right_mem_Icc.2 hab) ht.2
    rw [hv, hc] at h2
    rw [hw, hd] at h3
    change twist (F t) = G (q - twist (p - t))
    rw [hF t ht, hG _ ⟨by linarith, by linarith⟩]; ring

private theorem match_zig {e : ℝ} (h0 : 0 ≤ e) (h1 : e ≤ 1) :
    Match (fun t ↦ twist (zig e t)) (zig (twist e)) 0 12 0 12 := by
  have k0 := twist_nonneg h0
  have k1 : twist e ≤ 1 := (twist_mem ⟨by linarith, h1⟩).2
  have k2 := twist_sub_one h0 h1
  have k3 := twist_one
  have k4 := twist_neg_one
  have p1 : Match (fun t ↦ twist (zig e t)) (zig (twist e)) 0 (1 - e) 0 (1 - twist e) :=
    match_down (p := 1) (q := 1) (v := 1) (w := e) (fun t ht ↦ zig_one h1 ht.1 ht.2)
      (fun t ht ↦ zig_one k1 ht.1 ht.2) (by linarith) (by ring) (by ring)
      (by linarith) (by linarith) (by linarith) (by linarith)
  have p2 : Match (fun t ↦ twist (zig e t)) (zig (twist e)) (1 - e) (2 - 2 * e)
      (1 - twist e) (2 - 2 * twist e) :=
    match_up (p := 2 * e - 1) (q := 2 * twist e - 1) (v := e) (w := 1)
      (fun t ht ↦ by rw [zig_two h1 ht.1 ht.2]; ring)
      (fun t ht ↦ by rw [zig_two k1 ht.1 ht.2]; ring) (by linarith)
      (by ring) (by ring) (by linarith) (by linarith) (by linarith) (by linarith)
  have p3 : Match (fun t ↦ twist (zig e t)) (zig (twist e)) (2 - 2 * e) (4 - 3 * e)
      (2 - 2 * twist e) (4 - 3 * twist e) :=
    match_down (p := 3 - 2 * e) (q := 3 - 2 * twist e) (v := 1) (w := e - 1)
      (fun t ht ↦ zig_three h1 ht.1 ht.2)
      (fun t ht ↦ zig_three k1 ht.1 ht.2) (by linarith)
      (by ring) (by ring) (by linarith) (by linarith) (by linarith)
      (by linarith)
  have p4 : Match (fun t ↦ twist (zig e t)) (zig (twist e)) (4 - 3 * e) (6 - 4 * e)
      (4 - 3 * twist e) (6 - 4 * twist e) :=
    match_up (p := 4 * e - 5) (q := 4 * twist e - 5) (v := e - 1) (w := 1)
      (fun t ht ↦ by rw [zig_four h1 ht.1 ht.2]; ring)
      (fun t ht ↦ by rw [zig_four k1 ht.1 ht.2]; ring) (by linarith)
      (by ring) (by ring) (by linarith) (by linarith) (by linarith)
      (by linarith)
  have p5 : Match (fun t ↦ twist (zig e t)) (zig (twist e)) (6 - 4 * e) (8 - 4 * e)
      (6 - 4 * twist e) (8 - 4 * twist e) :=
    match_down (p := 7 - 4 * e) (q := 7 - 4 * twist e) (v := 1) (w := -1)
      (fun t ht ↦ zig_five h0 h1 ht.1 ht.2)
      (fun t ht ↦ zig_five k0 k1 ht.1 ht.2) (by linarith)
      (by ring) (by ring) (by linarith) (by linarith) (by linarith)
      (by linarith)
  have p6 : Match (fun t ↦ twist (zig e t)) (zig (twist e)) (8 - 4 * e) (9 - 3 * e)
      (8 - 4 * twist e) (9 - 3 * twist e) :=
    match_up (p := 4 * e - 9) (q := 4 * twist e - 9) (v := -1) (w := e)
      (fun t ht ↦ by rw [zig_six h0 ht.1 ht.2]; ring)
      (fun t ht ↦ by rw [zig_six k0 ht.1 ht.2]; ring) (by linarith)
      (by ring) (by ring) (by linarith) (by linarith) (by linarith)
      (by linarith)
  have p7 : Match (fun t ↦ twist (zig e t)) (zig (twist e)) (9 - 3 * e) (10 - 2 * e)
      (9 - 3 * twist e) (10 - 2 * twist e) :=
    match_down (p := 9 - 2 * e) (q := 9 - 2 * twist e) (v := e) (w := -1)
      (fun t ht ↦ zig_seven h0 ht.1 ht.2)
      (fun t ht ↦ zig_seven k0 ht.1 ht.2) (by linarith)
      (by ring) (by ring) (by linarith) (by linarith) (by linarith)
      (by linarith)
  have p8 : Match (fun t ↦ twist (zig e t)) (zig (twist e)) (10 - 2 * e) (10 - e)
      (10 - 2 * twist e) (10 - twist e) :=
    match_up (p := 2 * e - 11) (q := 2 * twist e - 11) (v := -1) (w := e - 1)
      (fun t ht ↦ by rw [zig_eight h0 ht.1 ht.2]; ring)
      (fun t ht ↦ by rw [zig_eight k0 ht.1 ht.2]; ring) (by linarith)
      (by ring) (by ring) (by linarith) (by linarith) (by linarith)
      (by linarith)
  have p9 : Match (fun t ↦ twist (zig e t)) (zig (twist e)) (10 - e) 10 (10 - twist e) 10 :=
    match_down (p := 9) (q := 9) (v := e - 1) (w := -1) (fun t ht ↦ zig_nine h0 ht.1 ht.2)
      (fun t ht ↦ zig_nine k0 ht.1 ht.2) (by linarith)
      (by ring) (by ring) (by linarith) (by linarith) (by linarith)
      (by linarith)
  have p10 : Match (fun t ↦ twist (zig e t)) (zig (twist e)) 10 12 10 12 :=
    match_up (p := -11) (q := -11) (v := -1) (w := 1)
      (fun t ht ↦ by rw [zig_ten h0 ht.1]; ring)
      (fun t ht ↦ by rw [zig_ten k0 ht.1]; ring) (by linarith)
      (by ring) (by ring) (by linarith) (by linarith) (by linarith)
      (by linarith)
  exact ((((((((p1.trans (by linarith) (by linarith) p2).trans (by linarith) (by linarith)
    p3).trans (by linarith) (by linarith) p4).trans (by linarith) (by linarith)
    p5).trans (by linarith) (by linarith) p6).trans (by linarith) (by linarith)
    p7).trans (by linarith) (by linarith) p8).trans (by linarith) (by linarith)
    p9).trans (by linarith) (by linarith) p10

/-- The path `twist ∘ zig e` is a reparametrisation of `zig (twist e)`. -/
theorem exists_reparam {e : ℝ} (h0 : 0 ≤ e) (h1 : e ≤ 1) : ∃ τ : ℝ → ℝ,
    ContinuousOn τ (Icc 0 12) ∧ StrictMonoOn τ (Icc 0 12) ∧ τ 0 = 0 ∧ τ 12 = 12 ∧
    ∀ t ∈ Icc (0 : ℝ) 12, twist (zig e t) = zig (twist e) (τ t) := match_zig h0 h1

end Reparam

end

end TopologyByExample.OpenProblems.Resolved.ZigzagPath
