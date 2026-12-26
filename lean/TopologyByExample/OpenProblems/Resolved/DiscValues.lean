/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
public import Mathlib.Topology.UnitInterval
import Mathlib.Tactic

/-!
# Finite sets of points of the circle which depend continuously on a point of the disc

To each point of the closed unit disc we assign a nonempty set of at most four points of the circle.
The assignment is continuous, and it assigns to each point of the circle the set which consists of
this point. In terms of polar coordinates it is given by a homotopy between the loop `t ↦ {e t}` and
a constant loop in the space of finite subsets of the circle: the loop is first deformed to the loop
`t ↦ {1, e (2 t)}`, and then the loop `t ↦ {1, e t}` is contracted by the sets `{1, e u, e (u t)}`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology unitInterval

namespace TopologyByExample.OpenProblems.Resolved.DiscValues

/-- The parametrization of the circle by the unit interval. -/
noncomputable def e (t : ℝ) : Circle := Circle.exp (2 * Real.pi * t)

theorem continuous_e : Continuous e := Circle.exp.continuous.comp (by fun_prop)

theorem e_zero : e 0 = 1 := by simp [e]

theorem e_one : e 1 = 1 := by simp [e]

theorem e_eq {s t : I} (h : e s = e t) : s = t ∨ s = 0 ∧ t = 1 ∨ s = 1 ∧ t = 0 := by
  obtain ⟨m, hm⟩ := Circle.exp_eq_exp.1 h
  have h1 : (s : ℝ) = t + m := by
    have := Real.pi_pos
    have h2 : 2 * Real.pi * ((s : ℝ) - (t + m)) = 0 := by linear_combination hm
    rcases mul_eq_zero.1 h2 with h3 | h3 <;> linarith
  have hs := s.property
  have ht := t.property
  have h2 : (-1 : ℝ) ≤ m := by linarith [hs.1, ht.2]
  have h3 : (m : ℝ) ≤ 1 := by linarith [hs.2, ht.1]
  have h4 : m = -1 ∨ m = 0 ∨ m = 1 := by
    have h5 : -1 ≤ m := by exact_mod_cast h2
    have h6 : m ≤ 1 := by exact_mod_cast h3
    omega
  rcases h4 with rfl | rfl | rfl
  · refine .inr (.inl ⟨Subtype.ext ?_, Subtype.ext ?_⟩) <;> push_cast at h1 ⊢ <;>
      linarith [hs.1, ht.2]
  · exact .inl (Subtype.ext (by simpa using h1))
  · refine .inr (.inr ⟨Subtype.ext ?_, Subtype.ext ?_⟩) <;> push_cast at h1 ⊢ <;>
      linarith [hs.2, ht.1]

theorem exists_e (z : Circle) : ∃ t : I, e t = z := by
  have hp := Real.pi_pos
  have h1 := Complex.neg_pi_lt_arg (z : ℂ)
  have h2 := Complex.arg_le_pi (z : ℂ)
  have h3 : Circle.exp (Complex.arg z) = z := Circle.exp_arg z
  by_cases h : 0 ≤ Complex.arg z
  · refine ⟨⟨Complex.arg z / (2 * Real.pi), by positivity, ?_⟩, ?_⟩
    · rw [div_le_one (by positivity)]
      linarith
    · exact (congrArg Circle.exp (mul_div_cancel₀ _ (by positivity))).trans h3
  · push Not at h
    refine ⟨⟨Complex.arg z / (2 * Real.pi) + 1, ?_, ?_⟩, ?_⟩
    · have : -1 ≤ Complex.arg z / (2 * Real.pi) := by
        rw [le_div_iff₀ (by positivity)]
        linarith
      linarith
    · have : Complex.arg z / (2 * Real.pi) ≤ 0 :=
        div_nonpos_of_nonpos_of_nonneg h.le (by positivity)
      linarith
    · refine Eq.trans (Circle.exp_eq_exp.2 ⟨1, ?_⟩) h3
      have h4 : 2 * Real.pi * (Complex.arg z / (2 * Real.pi)) = Complex.arg z :=
        mul_div_cancel₀ _ (by positivity)
      push_cast
      linear_combination h4

/-- The first point of the deformed loop. -/
def lo (s t : ℝ) : ℝ := max 0 ((1 + s) * t - s)

/-- The second point of the deformed loop. -/
def hi (s t : ℝ) : ℝ := min 1 ((1 + s) * t)

/-- The parameters. The first coordinate distinguishes the two homotopies. -/
abbrev Par : Type := Bool × I × I

/-- The point of the disc. -/
noncomputable def pos (p : Par) : ℂ :=
  bif p.1 then ((1 - (p.2.1 : ℝ) / 2 : ℝ) : ℂ) * e p.2.2 else (((p.2.1 : ℝ) / 2 : ℝ) : ℂ) * e p.2.2

/-- The arguments of the points of the circle. -/
def val (k : Fin 4) (p : Par) : ℝ :=
  bif p.1 then ![lo p.2.1 p.2.2, hi p.2.1 p.2.2, lo p.2.1 p.2.2, hi p.2.1 p.2.2] k else
    ![0, (p.2.1 : ℝ), (p.2.1 : ℝ) * lo 1 p.2.2, (p.2.1 : ℝ) * hi 1 p.2.2] k

theorem continuous_pos : Continuous pos := by
  refine continuous_prod_of_discrete_left.2 fun b ↦ ?_
  have := continuous_e
  cases b
  · change Continuous fun p : I × I ↦ (((p.1 : ℝ) / 2 : ℝ) : ℂ) * (e p.2 : ℂ)
    fun_prop
  · change Continuous fun p : I × I ↦ ((1 - (p.1 : ℝ) / 2 : ℝ) : ℂ) * (e p.2 : ℂ)
    fun_prop

theorem continuous_val (k : Fin 4) : Continuous (val k) := by
  refine continuous_prod_of_discrete_left.2 fun b ↦ ?_
  have h1 : Continuous fun p : I × I ↦ lo p.1 p.2 := by
    unfold lo
    fun_prop
  have h2 : Continuous fun p : I × I ↦ hi p.1 p.2 := by
    unfold hi
    fun_prop
  have h3 : Continuous fun p : I × I ↦ (p.1 : ℝ) * lo 1 p.2 := by
    unfold lo
    fun_prop
  have h4 : Continuous fun p : I × I ↦ (p.1 : ℝ) * hi 1 p.2 := by
    unfold hi
    fun_prop
  have h5 : Continuous fun p : I × I ↦ (p.1 : ℝ) := by fun_prop
  cases b <;> fin_cases k
  exacts [continuous_const, h5, h3, h4, h1, h2, h1, h2]

/-- The set of points given by a parameter. -/
noncomputable def pts (p : Par) : Set Circle := range fun k ↦ e (val k p)

theorem pts_false (u t : I) : pts (false, u, t) = {1, e u, e (u * lo 1 t), e (u * hi 1 t)} := by
  ext z
  simp only [pts, mem_range, Fin.exists_fin_succ, val]
  simp [e_zero, eq_comm]

theorem pts_true (s t : I) : pts (true, s, t) = {e (lo s t), e (hi s t)} := by
  ext z
  simp only [pts, mem_range, Fin.exists_fin_succ, val]
  simp only [Bool.cond_true, Matrix.cons_val_zero, Matrix.cons_val_succ, IsEmpty.exists_iff,
    or_false, mem_insert_iff, mem_singleton_iff]
  tauto

theorem lo_zero (s : I) : lo s 0 = 0 := by
  have := s.property.1
  simp [lo, this]

theorem hi_zero (s : I) : hi s 0 = 0 := by simp [hi]

theorem lo_one (s : I) : lo s 1 = 1 := by simp [lo]

theorem hi_one (s : I) : hi s 1 = 1 := by
  have := s.property.1
  simp [hi, this]

theorem pts_ends (b : Bool) (s : I) : pts (b, s, 0) = pts (b, s, 1) := by
  cases b
  · rw [pts_false, pts_false]
    have h1 := lo_zero 1
    have h2 := hi_zero 1
    have h3 := lo_one 1
    have h4 := hi_one 1
    simp only [Icc.coe_one, Icc.coe_zero] at h1 h2 h3 h4 ⊢
    rw [h1, h2, h3, h4]
    ext z
    simp only [mul_zero, mul_one, e_zero, mem_insert_iff, mem_singleton_iff]
    tauto
  · rw [pts_true, pts_true, Icc.coe_zero, Icc.coe_one, lo_zero, hi_zero, lo_one, hi_one, e_zero,
      e_one]

theorem pts_of_e {b : Bool} {s t t' : I} (h : e t = e t') : pts (b, s, t) = pts (b, s, t') := by
  rcases e_eq h with rfl | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
  · rfl
  · exact pts_ends b s
  · exact (pts_ends b s).symm

theorem pts_mid (t : I) : pts (false, 1, t) = pts (true, 1, t) := by
  rw [pts_false, pts_true]
  have h : e (lo 1 t) = 1 ∨ e (hi 1 t) = 1 := by
    rcases le_total (t : ℝ) (1 / 2) with h | h
    · refine .inl ?_
      rw [lo, max_eq_left (by linarith), e_zero]
    · refine .inr ?_
      rw [hi, min_eq_left (by linarith), e_one]
  simp only [Icc.coe_one, one_mul, e_one]
  ext z
  simp only [mem_insert_iff, mem_singleton_iff]
  constructor
  · rintro (rfl | rfl | h1 | h1)
    · exact h.imp Eq.symm Eq.symm
    · exact h.imp Eq.symm Eq.symm
    · exact .inl h1
    · exact .inr h1
  · exact fun h1 ↦ .inr (.inr h1)

/-- The norm of the point of the disc. -/
noncomputable def rad (p : Par) : ℝ := bif p.1 then 1 - (p.2.1 : ℝ) / 2 else (p.2.1 : ℝ) / 2

theorem pos_eq (p : Par) : pos p = (rad p : ℂ) * e p.2.2 := by
  obtain ⟨b, s, t⟩ := p
  cases b <;> rfl

theorem rad_mem (p : Par) : 0 ≤ rad p ∧ rad p ≤ 1 := by
  obtain ⟨b, s, t⟩ := p
  have := s.property
  cases b
  · change 0 ≤ (s : ℝ) / 2 ∧ (s : ℝ) / 2 ≤ 1
    constructor <;> linarith [this.1, this.2]
  · change 0 ≤ 1 - (s : ℝ) / 2 ∧ 1 - (s : ℝ) / 2 ≤ 1
    constructor <;> linarith [this.1, this.2]

theorem norm_pos (p : Par) : ‖pos p‖ = rad p := by
  rw [pos_eq, norm_mul, Circle.norm_coe, mul_one, Complex.norm_real, Real.norm_of_nonneg
    (rad_mem p).1]

theorem pts_eq {p p' : Par} (h : pos p = pos p') : pts p = pts p' := by
  have hr : rad p = rad p' := by rw [← norm_pos, ← norm_pos, h]
  have he : rad p = 0 ∨ e p.2.2 = e p'.2.2 := by
    refine or_iff_not_imp_left.2 fun h0 ↦ ?_
    rw [pos_eq, pos_eq, ← hr] at h
    exact Circle.ext (mul_left_cancel₀ (Complex.ofReal_ne_zero.2 h0) h)
  have key : ∀ (s s' t t' : I), 1 - (s : ℝ) / 2 = (s' : ℝ) / 2 →
      ((s' : ℝ) / 2 = 0 ∨ e t = e t') → pts (true, s, t) = pts (false, s', t') := by
    intro s s' t t' h1 h2
    have hs := s.property.2
    have hs' := s'.property.2
    obtain rfl : s = 1 := Subtype.ext (le_antisymm hs (by change (1 : ℝ) ≤ s; linarith))
    obtain rfl : s' = 1 := Subtype.ext (le_antisymm hs' (by
      change (1 : ℝ) ≤ s'
      rw [Icc.coe_one] at h1
      linarith))
    rw [← pts_mid]
    refine pts_of_e (h2.resolve_left ?_)
    norm_num
  obtain ⟨b, s, t⟩ := p
  obtain ⟨b', s', t'⟩ := p'
  cases b <;> cases b'
  · have h1 : (s : ℝ) / 2 = (s' : ℝ) / 2 := hr
    obtain rfl : s = s' := Subtype.ext (by linarith)
    rcases he with h2 | h2
    · have h3 : (s : ℝ) / 2 = 0 := h2
      obtain rfl : s = 0 := Subtype.ext (by change (s : ℝ) = 0; linarith)
      rw [pts_false, pts_false]
      simp
    · exact pts_of_e h2
  · exact (key s' s t' t hr.symm (he.imp id Eq.symm)).symm
  · exact key s s' t t' hr (he.imp (fun h ↦ hr.symm.trans h) id)
  · have h1 : 1 - (s : ℝ) / 2 = 1 - (s' : ℝ) / 2 := hr
    obtain rfl : s = s' := Subtype.ext (by linarith)
    refine pts_of_e (he.resolve_left fun h2 ↦ ?_)
    have h3 : 1 - (s : ℝ) / 2 = 0 := h2
    linarith [s.property.2]

theorem exists_pos {v : ℂ} (hv : ‖v‖ ≤ 1) : ∃ p, pos p = v := by
  obtain ⟨t, ht⟩ : ∃ t : I, v = ‖v‖ * (e t : ℂ) := by
    by_cases h : v = 0
    · exact ⟨0, by simp [h]⟩
    · have h1 : ‖v‖ ≠ 0 := norm_ne_zero_iff.2 h
      obtain ⟨t, ht⟩ := exists_e ⟨v / ‖v‖, by
        refine mem_sphere_zero_iff_norm.2 ?_
        rw [norm_div, Complex.norm_real, norm_norm, div_self h1]⟩
      refine ⟨t, ?_⟩
      rw [ht]
      exact (mul_div_cancel₀ v (Complex.ofReal_ne_zero.2 h1)).symm
  rcases le_total (1 / 2) ‖v‖ with h | h
  · refine ⟨(true, ⟨2 - 2 * ‖v‖, by linarith, by linarith⟩, t), ?_⟩
    refine (pos_eq _).trans (Eq.trans ?_ ht.symm)
    congr 2
    change 1 - (2 - 2 * ‖v‖) / 2 = _
    ring
  · refine ⟨(false, ⟨2 * ‖v‖, by positivity, by linarith⟩, t), ?_⟩
    refine (pos_eq _).trans (Eq.trans ?_ ht.symm)
    congr 2
    change (2 * ‖v‖) / 2 = _
    ring

/-- The set of points of the circle which is assigned to a point of the disc. -/
def Rel (v : ℂ) (z : Circle) : Prop := ∃ p, pos p = v ∧ z ∈ pts p

theorem exists_rel {v : ℂ} (hv : ‖v‖ ≤ 1) : ∃ z, Rel v z := by
  obtain ⟨p, hp⟩ := exists_pos hv
  exact ⟨_, p, hp, 0, rfl⟩

theorem finite_rel (v : ℂ) : {z | Rel v z}.Finite := by
  by_cases h : ∃ p, pos p = v
  · obtain ⟨p, hp⟩ := h
    refine (finite_range fun k ↦ e (val k p)).subset ?_
    rintro z ⟨p', hp', hz⟩
    have h1 := pts_eq (hp'.trans hp.symm)
    exact h1.le hz
  · refine finite_empty.subset ?_
    rintro z ⟨p, hp, -⟩
    exact h ⟨p, hp⟩

theorem isClosed_rel : IsClosed {q : ℂ × Circle | Rel q.1 q.2} := by
  have h : {q : ℂ × Circle | Rel q.1 q.2} = ⋃ k, range fun p ↦ (pos p, e (val k p)) := by
    ext ⟨v, z⟩
    rw [mem_iUnion]
    constructor
    · rintro ⟨p, rfl, k, rfl⟩
      exact ⟨k, p, rfl⟩
    · rintro ⟨k, p, hp⟩
      cases hp
      exact ⟨p, rfl, k, rfl⟩
  rw [h]
  exact isClosed_iUnion_of_finite fun k ↦ (isCompact_range (continuous_pos.prodMk
    (continuous_e.comp (continuous_val k)))).isClosed

/-- The assignment is lower semicontinuous. -/
theorem eventually_rel {v : ℂ} {z : Circle} (h : Rel v z) {V : Set Circle} (hV : V ∈ 𝓝 z) :
    ∀ᶠ v' in 𝓝 v, ‖v'‖ ≤ 1 → ∃ z' ∈ V, Rel v' z' := by
  let B : Set Par := {p | ∀ k, e (val k p) ∉ interior V}
  have hB : IsClosed B := by
    simp only [B, ofPred_forall]
    exact isClosed_iInter fun k ↦ (isOpen_interior.preimage
      (continuous_e.comp (continuous_val k))).isClosed_compl
  have h1 : IsClosed (pos '' B) := (hB.isCompact.image continuous_pos).isClosed
  have h2 : v ∉ pos '' B := by
    rintro ⟨p, hp, hpv⟩
    obtain ⟨p', hp', hz⟩ := h
    obtain ⟨k, rfl⟩ := (pts_eq (hp'.trans hpv.symm)).le hz
    exact hp k (mem_interior_iff_mem_nhds.2 hV)
  filter_upwards [h1.isOpen_compl.mem_nhds h2] with v' hv' hn
  obtain ⟨p, rfl⟩ := exists_pos hn
  have h3 : p ∉ B := fun h ↦ hv' ⟨p, h, rfl⟩
  simp only [B, mem_ofPred_eq, not_forall, not_not] at h3
  obtain ⟨k, hk⟩ := h3
  exact ⟨_, interior_subset hk, p, rfl, k, rfl⟩

theorem rel_boundary {v : ℂ} (hv : ‖v‖ = 1) {z : Circle} (h : Rel v z) : (z : ℂ) = v := by
  obtain ⟨p, rfl, hz⟩ := h
  rw [norm_pos] at hv
  rw [pos_eq, hv, Complex.ofReal_one, one_mul]
  obtain ⟨b, s, t⟩ := p
  have hs := s.property
  cases b
  · have h1 : (s : ℝ) / 2 = 1 := hv
    linarith [hs.2]
  · have h1 : 1 - (s : ℝ) / 2 = 1 := hv
    obtain rfl : s = 0 := Subtype.ext (by change (s : ℝ) = 0; linarith)
    rw [pts_true] at hz
    have h2 : lo (0 : I) t = t := by simp [lo, t.property.1]
    have h3 : hi (0 : I) t = t := by simp [hi, t.property.2]
    rw [h2, h3, pair_eq_singleton] at hz
    exact congrArg _ hz

end TopologyByExample.OpenProblems.Resolved.DiscValues
