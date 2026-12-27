/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.MeasureTheory.Measure.Haar.Basic
public import Mathlib.MeasureTheory.Integral.Bochner.Set
public import Mathlib.MeasureTheory.Group.Integral
public import Mathlib.Topology.Order.IntermediateValue

/-!
# A real homomorphism on a group with two connected ends

Let `p` be a continuous real function on a topological group whose slabs are compact and connected
and whose half-spaces are connected. Truncate `p` to a function `f` with values in `[0, 1]`.
For each `g` the function `x ↦ f x - f (g⁻¹ * x)` has compact support, and its Haar integral is a
continuous homomorphism from the group to the real line. Its sublevel sets are compact.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public section

open Set Filter Topology MeasureTheory

noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.CubeLine

/-- A real function whose slabs are compact and connected and whose half-spaces are connected. -/
structure IsTwoEnded {G : Type*} [Group G] [TopologicalSpace G] (p : G → ℝ) : Prop where
  /-- The function is continuous. -/
  cont : Continuous p
  /-- The identity lies at level zero. -/
  one : p 1 = 0
  /-- Every real number is a value. -/
  surj : Function.Surjective p
  /-- Slabs are compact. -/
  compact_slab : ∀ a b, IsCompact {x | a ≤ p x ∧ p x ≤ b}
  /-- Slabs are connected. -/
  conn_slab : ∀ a b, IsPreconnected {x | a ≤ p x ∧ p x ≤ b}
  /-- Lower half-spaces are connected. -/
  conn_low : ∀ a, IsPreconnected {x | p x ≤ a}
  /-- Upper half-spaces are connected. -/
  conn_high : ∀ a, IsPreconnected {x | a ≤ p x}

theorem above_of_avoid {X : Type*} [TopologicalSpace X] {S : Set X} (hS : IsPreconnected S)
    {q : X → ℝ} (hq : ContinuousOn q S) {a b : ℝ} (hab : a ≤ b)
    (hav : ∀ x ∈ S, ¬ (a ≤ q x ∧ q x ≤ b)) {x : X} (hx : x ∈ S) (hbx : b < q x) :
    ∀ y ∈ S, b < q y := by
  intro y hy
  by_contra h
  obtain ⟨z, hz, hzb⟩ := hS.intermediate_value hy hx hq
    (show b ∈ Icc (q y) (q x) from ⟨not_lt.1 h, hbx.le⟩)
  exact hav z hz ⟨hzb ▸ hab, hzb.le⟩

theorem below_of_avoid {X : Type*} [TopologicalSpace X] {S : Set X} (hS : IsPreconnected S)
    {q : X → ℝ} (hq : ContinuousOn q S) {a b : ℝ} (hab : a ≤ b)
    (hav : ∀ x ∈ S, ¬ (a ≤ q x ∧ q x ≤ b)) {x : X} (hx : x ∈ S) (hbx : q x < a) :
    ∀ y ∈ S, q y < a := by
  intro y hy
  by_contra h
  obtain ⟨z, hz, hzb⟩ := hS.intermediate_value hx hy hq
    (show a ∈ Icc (q x) (q y) from ⟨hbx.le, not_lt.1 h⟩)
  exact hav z hz ⟨hzb.ge, hzb ▸ hab⟩

namespace IsTwoEnded

variable {G : Type*} [Group G] [TopologicalSpace G] {p : G → ℝ}

theorem exists_bound (hp : IsTwoEnded p) {K : Set G} (hK : IsCompact K) :
    ∃ c, 0 ≤ c ∧ ∀ x ∈ K, |p x| ≤ c := by
  obtain ⟨c, hc⟩ := (hK.image hp.cont).isBounded.subset_closedBall 0
  refine ⟨max c 0, le_max_right _ _, fun x hx ↦ ?_⟩
  have := hc (mem_image_of_mem p hx)
  rw [Metric.mem_closedBall, dist_zero_right, Real.norm_eq_abs] at this
  exact this.trans (le_max_left _ _)

/-- Bounded translations move points far out only to points far out on the same side. -/
theorem drift (hp : IsTwoEnded p) {T T' : G → G → G}
    (hT' : Continuous fun z : G × G ↦ T' z.1 z.2) (hinv : ∀ s x, T' s (T s x) = x)
    (hT : ∀ x, Continuous fun s ↦ T s x) (h1 : ∀ x, T 1 x = x) {n M : ℝ} (hn : 0 ≤ n)
    (hM : 0 ≤ M) : ∃ c, M ≤ c ∧ ∀ s, |p s| ≤ n → ∀ x,
      (c < p x → M < p (T s x)) ∧ (p x < -c → p (T s x) < -M) := by
  obtain ⟨c, hc0, hc⟩ := hp.exists_bound
    (((hp.compact_slab (-n) n).prod (hp.compact_slab (-M) M)).image hT')
  have key : ∀ x, c < |p x| → ∀ s ∈ {s | -n ≤ p s ∧ p s ≤ n},
      ¬ (-M ≤ p (T s x) ∧ p (T s x) ≤ M) := by
    intro x hx s hs h
    have := hc x ⟨(s, T s x), ⟨hs, h⟩, hinv s x⟩
    linarith
  have hone : (1 : G) ∈ {s | -n ≤ p s ∧ p s ≤ n} := by
    simp only [mem_ofPred_eq, hp.one]; constructor <;> linarith
  refine ⟨max c M, le_max_right _ _, fun s hs x ↦ ⟨fun hx ↦ ?_, fun hx ↦ ?_⟩⟩
  · have h2 : c < p x := (le_max_left _ _).trans_lt hx
    refine above_of_avoid (hp.conn_slab (-n) n) (q := fun s ↦ p (T s x))
      (hp.cont.comp (hT x)).continuousOn (by linarith)
      (key x (h2.trans_le (le_abs_self _))) hone ?_ s (abs_le.1 hs)
    rw [h1]
    exact (le_max_right _ _).trans_lt hx
  · have h2 : c < -p x := lt_of_le_of_lt (le_max_left _ M) (by linarith)
    refine below_of_avoid (hp.conn_slab (-n) n) (q := fun s ↦ p (T s x))
      (hp.cont.comp (hT x)).continuousOn (by linarith)
      (key x (h2.trans_le (neg_le_abs _))) hone ?_ s (abs_le.1 hs)
    rw [h1]
    have := le_max_right c M
    linarith

variable [IsTopologicalGroup G]

theorem drift_left (hp : IsTwoEnded p) {n M : ℝ} (hn : 0 ≤ n) (hM : 0 ≤ M) :
    ∃ c, M ≤ c ∧ ∀ s, |p s| ≤ n → ∀ x,
      (c < p x → M < p (s⁻¹ * x)) ∧ (p x < -c → p (s⁻¹ * x) < -M) :=
  hp.drift (T := fun s x ↦ s⁻¹ * x) (T' := fun s x ↦ s * x) (by fun_prop) (by simp)
    (fun x ↦ by fun_prop) (by simp) hn hM

theorem drift_right (hp : IsTwoEnded p) {n M : ℝ} (hn : 0 ≤ n) (hM : 0 ≤ M) :
    ∃ c, M ≤ c ∧ ∀ s, |p s| ≤ n → ∀ x,
      (c < p x → M < p (x * s⁻¹)) ∧ (p x < -c → p (x * s⁻¹) < -M) :=
  hp.drift (T := fun s x ↦ x * s⁻¹) (T' := fun s x ↦ x * s) (by fun_prop) (by simp)
    (fun x ↦ by fun_prop) (by simp) hn hM

/-- The truncation of the level function. -/
def cut (p : G → ℝ) (x : G) : ℝ := max 0 (min 1 (p x))

omit [TopologicalSpace G] [IsTopologicalGroup G] [Group G] in
theorem cut_nonneg (x : G) : 0 ≤ cut p x := le_max_left _ _

omit [TopologicalSpace G] [IsTopologicalGroup G] [Group G] in
theorem cut_le_one (x : G) : cut p x ≤ 1 := max_le zero_le_one (min_le_left _ _)

omit [TopologicalSpace G] [IsTopologicalGroup G] [Group G] in
theorem cut_of_ge {x : G} (h : 1 ≤ p x) : cut p x = 1 := by
  rw [cut, min_eq_left h, max_eq_right zero_le_one]

omit [TopologicalSpace G] [IsTopologicalGroup G] [Group G] in
theorem cut_of_le {x : G} (h : p x ≤ 0) : cut p x = 0 :=
  max_eq_left ((min_le_right _ _).trans h)

omit [IsTopologicalGroup G] in
theorem continuous_cut (hp : IsTwoEnded p) : Continuous (cut p) :=
  continuous_const.max (continuous_const.min hp.cont)

theorem diff_eq_zero (hp : IsTwoEnded p) {n : ℝ} (hn : 0 ≤ n) :
    ∃ c, ∀ s, |p s| ≤ n → ∀ x, x ∉ {x | -c ≤ p x ∧ p x ≤ c} →
      cut p x - cut p (s⁻¹ * x) = 0 := by
  obtain ⟨c, hc1, hc⟩ := hp.drift_left hn zero_le_one
  refine ⟨c, fun s hs x hx ↦ ?_⟩
  rcases lt_or_ge c (p x) with h | h
  · rw [cut_of_ge (hc1.trans h.le), cut_of_ge ((hc s hs x).1 h).le, sub_self]
  · have h2 : p x < -c := by
      by_contra h3
      exact hx ⟨not_lt.1 h3, h⟩
    rw [cut_of_le (by linarith), cut_of_le (by linarith [(hc s hs x).2 h2]), sub_self]

variable [MeasurableSpace G] [BorelSpace G] (μ : Measure G) [μ.IsHaarMeasure]

/-- The average displacement of a left translation. -/
def disp (p : G → ℝ) (μ : Measure G) (g : G) : ℝ := ∫ x, (cut p x - cut p (g⁻¹ * x)) ∂μ

omit [MeasurableSpace G] [BorelSpace G] in
theorem compactSupport (hp : IsTwoEnded p) (g : G) :
    HasCompactSupport fun x ↦ cut p x - cut p (g⁻¹ * x) := by
  obtain ⟨c, hc⟩ := hp.diff_eq_zero (abs_nonneg (p g))
  refine HasCompactSupport.of_support_subset_isCompact (hp.compact_slab (-c) c) fun x hx ↦ ?_
  by_contra h
  exact hx (hc g le_rfl x h)

omit [MeasurableSpace G] [BorelSpace G] in
theorem continuous_diff (hp : IsTwoEnded p) (g : G) :
    Continuous fun x ↦ cut p x - cut p (g⁻¹ * x) :=
  hp.continuous_cut.sub (hp.continuous_cut.comp (continuous_const.mul continuous_id))

theorem integrable_diff (hp : IsTwoEnded p) (g : G) :
    Integrable (fun x ↦ cut p x - cut p (g⁻¹ * x)) μ :=
  (hp.continuous_diff g).integrable_of_hasCompactSupport (hp.compactSupport g)

theorem disp_mul (hp : IsTwoEnded p) (g h : G) :
    disp p μ (g * h) = disp p μ g + disp p μ h := by
  have h1 : disp p μ h = ∫ x, (cut p (g⁻¹ * x) - cut p (h⁻¹ * (g⁻¹ * x))) ∂μ :=
    (integral_mul_left_eq_self (fun x ↦ cut p x - cut p (h⁻¹ * x)) g⁻¹).symm
  have h2 : Integrable (fun x ↦ cut p (g⁻¹ * x) - cut p (h⁻¹ * (g⁻¹ * x))) μ :=
    (hp.integrable_diff μ h).comp_mul_left g⁻¹
  rw [h1, disp, disp, ← integral_add (hp.integrable_diff μ g) h2]
  congr 1
  ext x
  rw [mul_inv_rev, mul_assoc]
  ring

omit [TopologicalSpace G] [IsTopologicalGroup G] [BorelSpace G] [μ.IsHaarMeasure] in
theorem disp_one : disp p μ 1 = 0 := by simp [disp]

theorem disp_inv (hp : IsTwoEnded p) (g : G) : disp p μ g⁻¹ = -disp p μ g := by
  have := hp.disp_mul μ g g⁻¹
  rw [mul_inv_cancel, disp_one μ] at this
  linarith

theorem disp_pow (hp : IsTwoEnded p) (g : G) (n : ℕ) : disp p μ (g ^ n) = n * disp p μ g := by
  induction n with
  | zero => simp [disp_one]
  | succ n ih => rw [pow_succ, hp.disp_mul μ, ih]; push_cast; ring

theorem continuous_disp (hp : IsTwoEnded p) : Continuous (disp p μ) := by
  rw [continuous_iff_continuousAt]
  intro g
  obtain ⟨c, hc⟩ := hp.diff_eq_zero (n := |p g| + 1) (by positivity)
  have h1 : ContinuousOn (disp p μ) {s | |p s| ≤ |p g| + 1} := by
    refine continuousOn_integral_of_compact_support (hp.compact_slab (-c) c) ?_
      fun s x hs hx ↦ hc s hs x hx
    refine Continuous.continuousOn ?_
    exact (hp.continuous_cut.comp continuous_snd).sub
      (hp.continuous_cut.comp (continuous_fst.inv.mul continuous_snd))
  refine h1.continuousAt ?_
  have h2 : IsOpen {s | |p s| < |p g| + 1} := isOpen_lt hp.cont.abs continuous_const
  exact mem_of_superset (h2.mem_nhds (by simp)) fun s (hs : |p s| < _) ↦ hs.le

theorem disp_sign (hp : IsTwoEnded p) :
    ∃ c, 0 ≤ c ∧ ∀ g, (c < p g → 0 < disp p μ g) ∧ (p g < -c → disp p μ g < 0) := by
  have hK := hp.compact_slab 0 1
  obtain ⟨c, hc0, hc⟩ := hp.exists_bound (hK.mul hK.inv)
  have hone : (1 : G) ∈ {x | 0 ≤ p x ∧ p x ≤ 1} := by simp [hp.one]
  have key : ∀ g, max c 1 < |p g| → ∀ x ∈ {x | 0 ≤ p x ∧ p x ≤ 1},
      ¬ (0 ≤ p (g * x) ∧ p (g * x) ≤ 1) := by
    intro g hg x hx h
    have h1 := hc g ⟨g * x, h, x⁻¹, Set.inv_mem_inv.2 hx, by simp⟩
    exact absurd (lt_of_le_of_lt (le_max_left c 1) hg) (not_lt.2 h1)
  have hcont : ∀ g : G, Continuous fun x ↦ p (g * x) := fun g ↦
    hp.cont.comp (continuous_const.mul continuous_id)
  refine ⟨max c 1, le_max_of_le_left hc0, fun g ↦ ?_⟩
  obtain ⟨d, hd0, hd⟩ := hp.drift_left (n := |p g|) (abs_nonneg _) zero_le_one
  constructor
  · intro hg
    have h1 : ∀ x ∈ {x | 0 ≤ p x ∧ p x ≤ 1}, 1 < p (g * x) := by
      refine above_of_avoid (hp.conn_slab 0 1) (hcont g).continuousOn zero_le_one
        (key g (hg.trans_le (le_abs_self _))) hone ?_
      rw [mul_one]; exact (le_max_right _ _).trans_lt hg
    have h2 : ∀ x ∈ {x | p x ≤ 1}, p (g⁻¹ * x) < 0 := by
      obtain ⟨x₀, hx₀⟩ := hp.surj (-d - 1)
      refine below_of_avoid (hp.conn_low 1) (hcont g⁻¹).continuousOn zero_le_one ?_
        (x := x₀) ?_ ?_
      · intro x hx h
        have := h1 _ h
        rw [mul_inv_cancel_left] at this
        exact absurd hx (not_le.2 this)
      · change p x₀ ≤ 1; linarith
      · have := (hd g le_rfl x₀).2 (by linarith)
        linarith
    obtain ⟨x₁, hx₁⟩ := hp.surj 1
    refine (hp.continuous_diff g).integral_pos_of_hasCompactSupport_nonneg_ne_zero
      (hp.compactSupport g) (fun x ↦ ?_) (x := x₁) ?_
    · change 0 ≤ cut p x - cut p (g⁻¹ * x)
      rcases le_or_gt (p x) 1 with hx | hx
      · rw [cut_of_le (h2 x hx).le, sub_zero]; exact cut_nonneg x
      · rw [cut_of_ge hx.le]; exact sub_nonneg.2 (cut_le_one _)
    · rw [cut_of_le (h2 x₁ hx₁.le).le, cut_of_ge hx₁.ge]
      norm_num
  · intro hg
    have hg' : max c 1 < |p g| := lt_of_lt_of_le (by linarith) (neg_le_abs _)
    have h1 : ∀ x ∈ {x | 0 ≤ p x ∧ p x ≤ 1}, p (g * x) < 0 := by
      refine below_of_avoid (hp.conn_slab 0 1) (hcont g).continuousOn zero_le_one
        (key g hg') hone ?_
      rw [mul_one]; have := le_max_right c 1; linarith
    have h2 : ∀ x ∈ {x | 0 ≤ p x}, 1 < p (g⁻¹ * x) := by
      obtain ⟨x₀, hx₀⟩ := hp.surj (d + 1)
      refine above_of_avoid (hp.conn_high 0) (hcont g⁻¹).continuousOn zero_le_one ?_
        (x := x₀) ?_ ?_
      · intro x hx h
        have := h1 _ h
        rw [mul_inv_cancel_left] at this
        exact absurd hx (not_le.2 this)
      · change 0 ≤ p x₀; linarith
      · exact (hd g le_rfl x₀).1 (by linarith)
    have h3 : 0 < -disp p μ g := by
      rw [disp, ← integral_neg]
      refine (hp.continuous_diff g).neg.integral_pos_of_hasCompactSupport_nonneg_ne_zero
        (hp.compactSupport g).neg (fun x ↦ ?_) (x := 1) ?_
      · change 0 ≤ -(cut p x - cut p (g⁻¹ * x))
        rcases le_or_gt 0 (p x) with hx | hx
        · rw [cut_of_ge (h2 x hx).le]; linarith [cut_le_one (p := p) x]
        · rw [cut_of_le hx.le]; linarith [cut_nonneg (p := p) (g⁻¹ * x)]
      · rw [cut_of_le hp.one.le, cut_of_ge (h2 1 hp.one.ge).le]
        norm_num
    linarith

/-- Sets on which the displacement is bounded lie in a slab. -/
theorem exists_slab (hp : IsTwoEnded p) (M : ℝ) :
    ∃ b, 0 ≤ b ∧ ∀ g, |disp p μ g| ≤ M → |p g| ≤ b := by
  obtain ⟨c, hc0, hc⟩ := hp.disp_sign μ
  obtain ⟨h, hh⟩ := hp.surj (c + 1)
  have hh0 : 0 < disp p μ h := (hc h).1 (by linarith)
  obtain ⟨n, hn⟩ := exists_nat_gt (M / disp p μ h)
  have hn' : M < disp p μ (h ^ n) := by
    rw [hp.disp_pow μ]; exact (div_lt_iff₀ hh0).1 hn
  obtain ⟨d₁, hd₁, h₁⟩ := hp.drift_right (abs_nonneg (p (h ^ n))) hc0
  obtain ⟨d₂, hd₂, h₂⟩ := hp.drift_right (abs_nonneg (p (h ^ n)⁻¹)) hc0
  refine ⟨max d₁ d₂, le_max_of_le_left (hc0.trans hd₁), fun g hg ↦ ?_⟩
  rw [abs_le] at hg ⊢
  constructor
  · by_contra hlt
    have h3 := (h₂ _ le_rfl g).2 (by have := le_max_right d₁ d₂; linarith)
    have h4 := (hc _).2 h3
    rw [inv_inv, hp.disp_mul μ] at h4
    linarith
  · by_contra hlt
    have h3 := (h₁ _ le_rfl g).1 (by have := le_max_left d₁ d₂; linarith)
    have h4 := (hc _).1 h3
    rw [hp.disp_mul μ, hp.disp_inv μ] at h4
    linarith

end IsTwoEnded

end TopologyByExample.OpenProblems.Resolved.CubeLine
