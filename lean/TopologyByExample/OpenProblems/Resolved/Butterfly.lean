/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.CompactOpenQuestions
import Mathlib.Tactic
import TopologyByExample.OpenProblems.Resolved.GrpSqueeze

/-!
# The homeomorphism group of the butterfly space

Inversion of homeomorphisms of the butterfly space is not continuous in the compact-open topology.

Let `p` be the origin. For a small number `m` we move the point `(0, m²)` horizontally to `(m, m²)`
by a homeomorphism which moves only points near `p` and which moves points with a nonpositive first
coordinate only if they lie above the lines with slope `±1` through `p`. A compact set that
contains `p` lies below lines through `p` with arbitrarily small slope near `p`. This implies that
the homeomorphisms converge to the identity as `m` tends to `0`. The points `(m, m²)` converge to
`p`, but their preimages do not.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.Squeeze

/-- A sequence of homeomorphisms that converges to the identity and whose inverses do not converge
shows that inversion is not continuous. -/
public theorem not_compactOpenHomeoGroup {X : Type*} [TopologicalSpace X] (h : ℕ → X ≃ₜ X)
    (hh : ∀ K U : Set X, IsCompact K → IsOpen U → K ⊆ U → ∀ᶠ n in atTop, MapsTo (h n) K U)
    {K U : Set X} (hK : IsCompact K) (hU : IsOpen U) (hKU : K ⊆ U)
    (hn : ∀ n, ¬MapsTo (h n).symm K U) : ¬CompactOpenHomeoGroup X := by
  intro hX
  let t : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  have h1 : Tendsto h atTop (𝓝 (Homeomorph.refl X)) := by
    rw [nhds_induced, tendsto_comap_iff]
    refine ContinuousMap.tendsto_nhds_compactOpen.2 fun K hK U hU hKU ↦ ?_
    exact hh K U hK hU hKU
  have h2 := (hX.continuous_symm.tendsto (Homeomorph.refl X)).comp h1
  obtain ⟨n, h3⟩ := (h2.eventually (eventually_mapsTo hK hU hKU)).exists
  exact hn n h3

/-! ### Piecewise linear homeomorphisms of the line -/

theorem min_max_eq {f₁ f₂ g₁ g₂ : ℝ → ℝ} (h₁ : ∀ x, g₁ (f₁ x) = x) (h₂ : ∀ x, g₂ (f₂ x) = x)
    (m₁ : Monotone g₁) (m₂ : Monotone g₂) (s y : ℝ) (hy : y = max s (min (f₁ s) (f₂ s))) :
    min y (max (g₁ y) (g₂ y)) = s := by
  refine le_antisymm ?_ (le_min (hy ▸ le_max_left _ _) ?_)
  · rcases le_total (min (f₁ s) (f₂ s)) s with h | h
    · rw [max_eq_left h] at hy
      exact (min_le_left _ _).trans hy.le
    · rw [max_eq_right h] at hy
      refine (min_le_right _ _).trans (max_le ?_ ?_)
      · exact (m₁ (hy.trans_le (min_le_left _ _))).trans (h₁ s).le
      · exact (m₂ (hy.trans_le (min_le_right _ _))).trans (h₂ s).le
  · have h : min (f₁ s) (f₂ s) ≤ y := hy ▸ le_max_right _ _
    rcases min_le_iff.1 h with h | h
    · exact ((h₁ s).symm.trans_le (m₁ h)).trans (le_max_left _ _)
    · exact ((h₂ s).symm.trans_le (m₂ h)).trans (le_max_right _ _)

theorem max_min_eq {f₁ f₂ g₁ g₂ : ℝ → ℝ} (h₁ : ∀ x, f₁ (g₁ x) = x) (h₂ : ∀ x, f₂ (g₂ x) = x)
    (m₁ : Monotone f₁) (m₂ : Monotone f₂) (s y : ℝ) (hs : s = min y (max (g₁ y) (g₂ y))) :
    max s (min (f₁ s) (f₂ s)) = y := by
  refine le_antisymm (max_le (hs ▸ min_le_left _ _) ?_) ?_
  · have h : s ≤ max (g₁ y) (g₂ y) := hs ▸ min_le_right _ _
    rcases le_max_iff.1 h with h | h
    · exact (min_le_left _ _).trans ((m₁ h).trans (h₁ y).le)
    · exact (min_le_right _ _).trans ((m₂ h).trans (h₂ y).le)
  · rcases le_total y (max (g₁ y) (g₂ y)) with h | h
    · rw [min_eq_left h] at hs
      exact hs.symm.le.trans (le_max_left _ _)
    · rw [min_eq_right h] at hs
      refine (le_min ?_ ?_).trans (le_max_right _ _)
      · exact (h₁ y).symm.le.trans (m₁ ((le_max_left _ _).trans hs.symm.le))
      · exact (h₂ y).symm.le.trans (m₂ ((le_max_right _ _).trans hs.symm.le))

/-! ### The homeomorphisms -/

section Shift

variable (m : ℝ)

/-- The height at which the points are moved. -/
noncomputable def bump (t : ℝ) : ℝ := max 0 (1 - |t - m ^ 2| * (2 / m ^ 2))

/-- The first coordinate of the image. -/
noncomputable def push (q : ℝ × ℝ) : ℝ := max q.1 (min ((1 + bump m q.2 * (2 / m)) * q.1 +
  bump m q.2 * m) ((1 - bump m q.2 / 3) * q.1 + bump m q.2 * m))

/-- The first coordinate of the preimage. -/
noncomputable def pull (q : ℝ × ℝ) : ℝ := min q.1 (max ((q.1 - bump m q.2 * m) /
  (1 + bump m q.2 * (2 / m))) ((q.1 - bump m q.2 * m) / (1 - bump m q.2 / 3)))

theorem bump_nonneg (t : ℝ) : 0 ≤ bump m t := le_max_left _ _

theorem bump_le_one (t : ℝ) : bump m t ≤ 1 := by
  refine max_le zero_le_one ?_
  have : 0 ≤ |t - m ^ 2| * (2 / m ^ 2) := by positivity
  linarith

theorem continuous_bump : Continuous (bump m) := by
  unfold bump
  fun_prop

variable {m}

theorem bump_eq_zero (hm : 0 < m) {t : ℝ} (ht : m ^ 2 / 2 ≤ |t - m ^ 2|) : bump m t = 0 := by
  refine max_eq_left ?_
  have h1 : 1 ≤ |t - m ^ 2| * (2 / m ^ 2) := by
    rw [mul_div_assoc', one_le_div (by positivity)]
    linarith
  linarith

theorem bump_self : bump m (m ^ 2) = 1 := by
  simp [bump]

theorem slopes_pos (hm : 0 < m) (t : ℝ) :
    0 < 1 + bump m t * (2 / m) ∧ 0 < 1 - bump m t / 3 := by
  have h1 := bump_nonneg m t
  have h2 := bump_le_one m t
  exact ⟨by positivity, by linarith⟩

theorem continuous_push : Continuous (push m) := by
  have h1 := (continuous_bump m).comp (continuous_snd (X := ℝ) (Y := ℝ))
  unfold push
  exact continuous_fst.max ((((continuous_const.add (h1.mul continuous_const)).mul
    continuous_fst).add (h1.mul continuous_const)).min
      (((continuous_const.sub (h1.div_const 3)).mul continuous_fst).add (h1.mul continuous_const)))

theorem continuous_pull (hm : 0 < m) : Continuous (pull m) := by
  have h1 := (continuous_bump m).comp (continuous_snd (X := ℝ) (Y := ℝ))
  have h2 : Continuous fun q : ℝ × ℝ ↦ q.1 - bump m q.2 * m :=
    continuous_fst.sub (h1.mul continuous_const)
  unfold pull
  exact continuous_fst.min ((h2.div (continuous_const.add (h1.mul continuous_const))
    fun q ↦ (slopes_pos hm q.2).1.ne').max (h2.div (continuous_const.sub (h1.div_const 3))
      fun q ↦ (slopes_pos hm q.2).2.ne'))

theorem pull_push (hm : 0 < m) (s t : ℝ) : pull m (push m (s, t), t) = s := by
  obtain ⟨h1, h2⟩ := slopes_pos hm t
  refine min_max_eq (f₁ := fun s ↦ (1 + bump m t * (2 / m)) * s + bump m t * m)
    (f₂ := fun s ↦ (1 - bump m t / 3) * s + bump m t * m)
    (g₁ := fun y ↦ (y - bump m t * m) / (1 + bump m t * (2 / m)))
    (g₂ := fun y ↦ (y - bump m t * m) / (1 - bump m t / 3)) (fun x ↦ ?_) (fun x ↦ ?_)
    (fun x y h ↦ ?_) (fun x y h ↦ ?_) s _ rfl
  · simp only [add_sub_cancel_right, mul_div_cancel_left₀ _ h1.ne']
  · simp only [add_sub_cancel_right, mul_div_cancel_left₀ _ h2.ne']
  · exact div_le_div_of_nonneg_right (by linarith) h1.le
  · exact div_le_div_of_nonneg_right (by linarith) h2.le

theorem push_pull (hm : 0 < m) (s t : ℝ) : push m (pull m (s, t), t) = s := by
  obtain ⟨h1, h2⟩ := slopes_pos hm t
  refine max_min_eq (f₁ := fun s ↦ (1 + bump m t * (2 / m)) * s + bump m t * m)
    (f₂ := fun s ↦ (1 - bump m t / 3) * s + bump m t * m)
    (g₁ := fun y ↦ (y - bump m t * m) / (1 + bump m t * (2 / m)))
    (g₂ := fun y ↦ (y - bump m t * m) / (1 - bump m t / 3)) (fun x ↦ ?_) (fun x ↦ ?_)
    (fun x y h ↦ ?_) (fun x y h ↦ ?_) _ s rfl
  · simp only [mul_div_cancel₀ _ h1.ne', sub_add_cancel]
  · simp only [mul_div_cancel₀ _ h2.ne', sub_add_cancel]
  · have := mul_le_mul_of_nonneg_left h h1.le
    change _ * x + _ ≤ _ * y + _
    linarith
  · have := mul_le_mul_of_nonneg_left h h2.le
    change _ * x + _ ≤ _ * y + _
    linarith

theorem push_of_bump {q : ℝ × ℝ} (h : bump m q.2 = 0) : push m q = q.1 := by
  simp [push, h]

theorem pull_of_bump {q : ℝ × ℝ} (h : bump m q.2 = 0) : pull m q = q.1 := by
  simp [pull, h]

theorem le_push (q : ℝ × ℝ) : q.1 ≤ push m q := le_max_left _ _

/-- Points that are moved are near the origin, and their first coordinate is positive or their
second coordinate is large. -/
theorem push_moved (hm : 0 < m) (hm1 : m ≤ 1) {q : ℝ × ℝ} (h : push m q ≠ q.1) :
    |q.1| < 3 * m ∧ q.2 < 2 * m ∧ push m q < 4 * m ∧ (0 < q.1 ∨ |q.1| < q.2) := by
  have hb : bump m q.2 ≠ 0 := fun h1 ↦ h (push_of_bump h1)
  have hb0 := lt_of_le_of_ne (bump_nonneg m q.2) hb.symm
  have hb1 := bump_le_one m q.2
  have ht : |q.2 - m ^ 2| < m ^ 2 / 2 := not_le.1 fun h1 ↦ hb (bump_eq_zero hm h1)
  obtain ⟨h1, h2⟩ := abs_lt.1 ht
  have h3 : q.1 < min ((1 + bump m q.2 * (2 / m)) * q.1 + bump m q.2 * m)
      ((1 - bump m q.2 / 3) * q.1 + bump m q.2 * m) := by
    by_contra h4
    exact h (max_eq_left (not_lt.1 h4))
  obtain ⟨h4, h5⟩ := lt_min_iff.1 h3
  have h6 : q.1 < 3 * m := by nlinarith
  have h7 : 0 < 2 / m * q.1 + m := by nlinarith
  have h8 : 0 < 2 * q.1 + m ^ 2 := by
    have h9 : m * (2 / m * q.1 + m) = 2 * q.1 + m ^ 2 := by
      field_simp
    rw [← h9]
    positivity
  refine ⟨abs_lt.2 ⟨by nlinarith, h6⟩, by nlinarith, ?_, ?_⟩
  · refine max_lt (by linarith) ((min_le_right _ _).trans_lt ?_)
    rcases le_total 0 q.1 with h9 | h9
    · nlinarith
    · nlinarith
  · rcases lt_or_ge 0 q.1 with h9 | h9
    · exact .inl h9
    · right
      rw [abs_of_nonpos h9]
      linarith

end Shift

open Butterfly

theorem continuous_shift {m : ℝ} (hm : 0 < m) {Ψ : ℝ × ℝ → ℝ} (hΨ : Continuous Ψ)
    (h0 : ∀ q : ℝ × ℝ, bump m q.2 = 0 → Ψ q = q.1) :
    Continuous fun p : Butterfly ↦ ofPlane (Ψ p.toPlane, p.toPlane.2) := by
  refine continuous_iff_continuousAt.2 fun p ↦ ?_
  rcases p.snd_nonneg.eq_or_lt with hp | hp
  · refine continuousAt_id.congr ?_
    have h1 : ∀ᶠ q : Butterfly in 𝓝 p, q.toPlane.2 < m ^ 2 / 2 :=
      ((continuous_snd.comp continuous_toPlane).tendsto p).eventually_lt_const (by
        change p.toPlane.2 < _
        rw [← hp]
        positivity)
    filter_upwards [h1] with q hq
    rw [h0 _ (bump_eq_zero hm ?_), Prod.mk.eta, ofPlane_toPlane, id]
    rw [abs_sub_comm]
    exact (by linarith : m ^ 2 / 2 ≤ m ^ 2 - q.toPlane.2).trans (le_abs_self _)
  · refine ContinuousAt.comp (g := ofPlane) (f := fun p : Butterfly ↦ (Ψ p.toPlane, p.toPlane.2))
      (continuousAt_ofPlane hp) ?_
    exact ((hΨ.comp continuous_toPlane).prodMk
      (continuous_snd.comp continuous_toPlane)).continuousAt

/-- The homeomorphism of the butterfly space. -/
noncomputable def shift {m : ℝ} (hm : 0 < m) : Butterfly ≃ₜ Butterfly where
  toFun p := ofPlane (push m p.toPlane, p.toPlane.2)
  invFun p := ofPlane (pull m p.toPlane, p.toPlane.2)
  left_inv p := by
    change ofPlane (pull m (toPlane (ofPlane _)), (toPlane (ofPlane _)).2) = p
    rw [toPlane_ofPlane (q := (push m p.toPlane, p.toPlane.2)) p.snd_nonneg]
    change ofPlane (pull m (push m (p.toPlane.1, p.toPlane.2), p.toPlane.2), p.toPlane.2) = p
    rw [pull_push hm, Prod.mk.eta, ofPlane_toPlane]
  right_inv p := by
    change ofPlane (push m (toPlane (ofPlane _)), (toPlane (ofPlane _)).2) = p
    rw [toPlane_ofPlane (q := (pull m p.toPlane, p.toPlane.2)) p.snd_nonneg]
    change ofPlane (push m (pull m (p.toPlane.1, p.toPlane.2), p.toPlane.2), p.toPlane.2) = p
    rw [push_pull hm, Prod.mk.eta, ofPlane_toPlane]
  continuous_toFun := continuous_shift hm continuous_push fun _ ↦ push_of_bump
  continuous_invFun := continuous_shift hm (continuous_pull hm) fun _ ↦ pull_of_bump

theorem toPlane_shift {m : ℝ} (hm : 0 < m) (p : Butterfly) :
    (shift hm p).toPlane = (push m p.toPlane, p.toPlane.2) :=
  toPlane_ofPlane (q := (push m p.toPlane, p.toPlane.2)) p.snd_nonneg

theorem exists_far {K : Set Butterfly} (hK : IsCompact K) (h0 : axisPt 0 ∉ K) :
    ∃ δ > 0, ∀ p ∈ K, |p.toPlane.1| < δ → p.toPlane.2 < δ → False := by
  have h1 : ((0, 0) : ℝ × ℝ) ∈ (toPlane '' K)ᶜ := by
    rintro ⟨p, hp, h2⟩
    refine h0 ?_
    rwa [← toPlane_injective (h2.trans (toPlane_axisPt 0).symm)]
  obtain ⟨δ, hδ, h2⟩ := Metric.isOpen_iff.1
    (hK.image continuous_toPlane).isClosed.isOpen_compl _ h1
  refine ⟨δ, hδ, fun p hp h3 h4 ↦ h2 (?_ : p.toPlane ∈ _) ⟨p, hp, rfl⟩⟩
  rw [Metric.mem_ball, Prod.dist_eq, Real.dist_eq, Real.dist_eq, sub_zero, sub_zero,
    abs_of_nonneg p.snd_nonneg]
  exact max_lt h3 h4

theorem eventually_shift {K U : Set Butterfly} (hK : IsCompact K) (hU : IsOpen U) (hKU : K ⊆ U) :
    ∃ δ > 0, ∀ (m : ℝ) (hm : 0 < m), m < δ → MapsTo (shift hm) K U := by
  obtain ⟨ε, hε, hε1, hV⟩ : ∃ ε > 0, ε ≤ 1 ∧
      ((∀ p ∈ K, p ∉ insert (axisPt 0) (wings 0 ε)) ∨ insert (axisPt 0) (wings 0 ε) ⊆ U) := by
    by_cases h0 : axisPt 0 ∈ U
    · obtain ⟨ε, hε, h1⟩ := (hasBasis_nhds_axisPt 0).mem_iff.1 (hU.mem_nhds h0)
      exact ⟨min ε 1, lt_min hε one_pos, min_le_right _ _,
        .inr ((insert_subset_insert (wings_mono (min_le_left _ _))).trans h1)⟩
    · obtain ⟨δ, hδ, h1⟩ := exists_far hK fun h ↦ h0 (hKU h)
      refine ⟨min δ 1, lt_min hδ one_pos, min_le_right _ _, .inl fun p hp h2 ↦ ?_⟩
      rcases h2 with rfl | ⟨h2, h3⟩
      · exact h0 (hKU hp)
      · rw [sub_zero] at h2 h3
        refine h1 p hp (h2.trans_le (min_le_left _ _)) (h3.trans_le ?_)
        refine (mul_le_mul (min_le_left _ _) (h2.le.trans (min_le_right _ _)) (abs_nonneg _)
          hδ.le).trans (mul_one δ).le
  obtain ⟨δ, hδ, h1⟩ := exists_far (hK.diff (isOpen_insert_wings 0 hε)) fun h ↦
    h.2 (mem_insert _ _)
  refine ⟨min (δ / 3) (ε / 4), lt_min (by positivity) (by positivity), fun m hm hmδ p hp ↦ ?_⟩
  obtain ⟨hm1, hm2⟩ := lt_min_iff.1 hmδ
  by_cases h2 : push m p.toPlane = p.toPlane.1
  · have h3 : shift hm p = p := toPlane_injective (by rw [toPlane_shift, h2])
    rw [h3]
    exact hKU hp
  · obtain ⟨h3, h4, h5, h6⟩ := push_moved hm (by linarith) h2
    have h7 : p ∈ insert (axisPt 0) (wings 0 ε) := by
      by_contra h8
      exact h1 p ⟨hp, h8⟩ (by linarith) (by linarith)
    rcases hV with hV | hV
    · exact absurd h7 (hV p hp)
    refine hV (.inr ?_)
    rcases h7 with rfl | ⟨h7, h8⟩
    · rw [toPlane_axisPt] at h6
      simp at h6
    · rw [sub_zero] at h7 h8
      have h9 : 0 < p.toPlane.1 := by
        refine h6.resolve_right fun h9 ↦ ?_
        nlinarith [abs_nonneg p.toPlane.1]
      have h10 := le_push (m := m) p.toPlane
      rw [abs_of_pos h9] at h8
      refine ⟨?_, ?_⟩
      · rw [toPlane_shift, sub_zero, abs_of_pos (h9.trans_le h10)]
        linarith
      · rw [toPlane_shift, sub_zero, abs_of_pos (h9.trans_le h10)]
        exact h8.trans_le (mul_le_mul_of_nonneg_left h10 hε.le)

/-- **TBE-OP-5959.** The homeomorphism group of the butterfly space is not a topological group in
the compact-open topology, because inversion is not continuous. -/
public theorem op5959 : ¬CompactOpenQuestions.CompactOpenGroupButterflySpace := by
  let m (n : ℕ) : ℝ := 1 / ((n : ℝ) + 2)
  have hm (n : ℕ) : 0 < m n := by positivity
  have hm1 (n : ℕ) : m n < 1 := by
    rw [div_lt_one (by positivity)]
    linarith [n.cast_nonneg (α := ℝ)]
  have hlim : Tendsto m atTop (𝓝 0) := by
    have h1 : Tendsto (fun n : ℕ ↦ (n : ℝ) + 2) atTop atTop :=
      tendsto_atTop_add_const_right _ _ tendsto_natCast_atTop_atTop
    exact h1.const_div_atTop 1
  let k (n : ℕ) : Butterfly := ofPlane (m n, m n ^ 2)
  have hk0 (n : ℕ) : (k n).toPlane = (m n, m n ^ 2) :=
    toPlane_ofPlane (q := (m n, m n ^ 2)) (by positivity)
  have hk {ε : ℝ} {n : ℕ} (h : m n < ε) : k n ∈ insert (axisPt 0) (wings 0 ε) := by
    refine .inr ⟨?_, ?_⟩
    · rwa [hk0, sub_zero, abs_of_pos (hm n)]
    · rw [hk0, sub_zero, abs_of_pos (hm n)]
      nlinarith [hm n]
  have hkt : Tendsto k atTop (𝓝 (axisPt 0)) :=
    (hasBasis_nhds_axisPt 0).tendsto_right_iff.2 fun ε hε ↦
      (hlim.eventually_lt_const hε).mono fun n h ↦ hk h
  refine not_compactOpenHomeoGroup (fun n ↦ shift (hm n)) (fun K U hK hU hKU ↦ ?_)
    hkt.isCompact_insert_range (isOpen_insert_wings 0 one_pos) ?_ fun n h ↦ ?_
  · obtain ⟨δ, hδ, h1⟩ := eventually_shift hK hU hKU
    exact (hlim.eventually_lt_const hδ).mono fun n h ↦ h1 _ (hm n) h
  · rintro _ (rfl | ⟨n, rfl⟩)
    · exact mem_insert _ _
    · exact hk (hm1 n)
  · have h1 : shift (hm n) (ofPlane (0, m n ^ 2)) = k n := by
      refine toPlane_injective ?_
      have h2 := toPlane_ofPlane (q := (0, m n ^ 2)) (by positivity)
      rw [toPlane_shift, hk0, h2]
      refine Prod.ext ?_ rfl
      change push (m n) (0, m n ^ 2) = m n
      simp [push, bump_self, (hm n).le]
    have h2 := h (mem_insert_of_mem _ ⟨n, rfl⟩)
    rw [← h1, Homeomorph.symm_apply_apply] at h2
    have h3 := toPlane_ofPlane (q := (0, m n ^ 2)) (by positivity)
    rcases h2 with h2 | ⟨-, h2⟩
    · have h4 := congrArg (fun p ↦ (toPlane p).2) h2
      simp only [h3, toPlane_axisPt] at h4
      exact absurd h4 (pow_pos (hm n) 2).ne'
    · rw [h3] at h2
      simp only [sub_zero, abs_zero, mul_zero] at h2
      exact absurd h2 (pow_pos (hm n) 2).not_gt

end TopologyByExample.OpenProblems.Resolved.Squeeze
