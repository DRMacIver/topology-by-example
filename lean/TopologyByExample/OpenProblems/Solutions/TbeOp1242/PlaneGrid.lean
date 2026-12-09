/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp1242.PlaneCircles

/-!
# A shifted rational grid missing the rational circles

For Charalambous's construction (Fund. Math. 192 (2006) 67–76) one removes from the plane a
countable dense set `C` disjoint from `P`. We choose `C` to be a shifted rational grid
`(x₀ + ℚ) × (y₀ + ℚ)`: the shift exists by the Baire category theorem, since the condition
"`(x₀ + p, y₀ + q)` lies on the rational circle `S`" puts `(x₀, y₀)` on a translate of `S`, a
closed set with empty interior, and there are countably many such conditions
(`exists_grid_shift`).

With this choice the final subspace `A = ℂ \ Cgrid` splits as `Q0 ∪ Q1`, where `Q0` consists of
the points with both coordinates off the grid and `Q1` of those with exactly one coordinate on
the grid, and both pieces are zero-dimensional:

* `Q0` has a base of rectangles bounded by grid lines, which are clopen in `Q0`;
* `Q1` has a base of rectangles bounded by the diagonal lines
  `(x - x₀) ∓ (y - y₀) = k` with `k` rational; on such a line `x` is on the grid exactly when
  `y` is, so these lines miss `Q1`.

The choice of a grid and of the pieces `Q0`, `Q1` is our arrangement: the paper takes an
arbitrary countable dense set. The diagonal rectangles for `Q1` are our own device (they avoid
a countable closed sum theorem).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Complex Metric

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1242

/-- There is a shift `(x₀, y₀)` such that no point of the grid `(x₀ + ℚ) + (y₀ + ℚ) i` lies on a
rational circle. -/
theorem exists_grid_shift : ∃ x₀ y₀ : ℝ, ∀ p q : ℚ,
    ((x₀ + p : ℝ) : ℂ) + ((y₀ + q : ℝ) : ℂ) * I ∉ P := by
  let F : RatCircleIdx × ℚ × ℚ → Set ℂ := fun i =>
    sphere (i.1.centre - ((i.2.1 : ℂ) + (i.2.2 : ℂ) * I)) i.1.radius
  have hclosed : ∀ i, IsClosed (F i) := fun _ => isClosed_sphere
  have hint : ∀ i, interior (F i) = ∅ := fun i => interior_sphere _ i.1.radius_pos.ne'
  have hne : (⋃ i, F i) ≠ univ := by
    intro h
    obtain ⟨i, hi⟩ := nonempty_interior_of_iUnion_of_closed hclosed h
    rw [hint i] at hi
    exact hi.ne_empty rfl
  obtain ⟨z, hz⟩ := (ne_univ_iff_exists_notMem _).1 hne
  refine ⟨z.re, z.im, fun p q hP => ?_⟩
  obtain ⟨c, hc⟩ := mem_iUnion.1 hP
  apply hz
  refine mem_iUnion.2 ⟨(c, p, q), ?_⟩
  have hpt : ((z.re + p : ℝ) : ℂ) + ((z.im + q : ℝ) : ℂ) * I = z + ((p : ℂ) + (q : ℂ) * I) := by
    apply Complex.ext <;> simp
  rw [mem_ratCircle, hpt, dist_eq_norm] at hc
  rw [mem_sphere, dist_eq_norm]
  convert hc using 2
  ring

/-- The horizontal shift of the grid. -/
def x₀ : ℝ := exists_grid_shift.choose

/-- The vertical shift of the grid. -/
def y₀ : ℝ := exists_grid_shift.choose_spec.choose

/-- No grid point lies on a rational circle. -/
theorem gridPt_notMem_P (p q : ℚ) : ((x₀ + p : ℝ) : ℂ) + ((y₀ + q : ℝ) : ℂ) * I ∉ P :=
  exists_grid_shift.choose_spec.choose_spec p q

/-- `onGrid t s`: `s` lies in the shifted copy `t + ℚ` of the rationals. -/
def onGrid (t s : ℝ) : Prop := ∃ p : ℚ, s = t + p

/-- The grid `(x₀ + ℚ) × (y₀ + ℚ)`. -/
def Cgrid : Set ℂ := {z | onGrid x₀ z.re ∧ onGrid y₀ z.im}

/-- The underlying set of Charalambous's space: the plane minus the grid. -/
def A : Set ℂ := Cgridᶜ

/-- The points with both coordinates off the grid. -/
def Q0 : Set ℂ := {z | ¬ onGrid x₀ z.re ∧ ¬ onGrid y₀ z.im}

/-- The points of `A` with exactly one coordinate on the grid. -/
def Q1 : Set ℂ := A \ Q0

/-- Every point of the grid is a grid point `(x₀ + p) + (y₀ + q) i`. -/
theorem eq_gridPt_of_mem_Cgrid {z : ℂ} (hz : z ∈ Cgrid) :
    ∃ p q : ℚ, z = ((x₀ + p : ℝ) : ℂ) + ((y₀ + q : ℝ) : ℂ) * I := by
  obtain ⟨⟨p, hp⟩, ⟨q, hq⟩⟩ := hz
  exact ⟨p, q, Complex.ext (by simp [hp]) (by simp [hq])⟩

/-- The grid is countable. -/
theorem Cgrid_countable : Cgrid.Countable := by
  refine (countable_range fun pq : ℚ × ℚ =>
    ((x₀ + pq.1 : ℝ) : ℂ) + ((y₀ + pq.2 : ℝ) : ℂ) * I).mono ?_
  intro z hz
  obtain ⟨p, q, rfl⟩ := eq_gridPt_of_mem_Cgrid hz
  exact ⟨(p, q), rfl⟩

/-- The grid is dense. -/
theorem Cgrid_dense : Dense Cgrid := by
  rw [Metric.dense_iff]
  intro z ε hε
  obtain ⟨p, q, h⟩ := exists_rat_near x₀ y₀ z hε
  refine ⟨((x₀ + p : ℝ) : ℂ) + ((y₀ + q : ℝ) : ℂ) * I, ?_, ⟨p, ?_⟩, ⟨q, ?_⟩⟩
  · rw [mem_ball, dist_comm]
    exact h
  · simp
  · simp

/-- The grid misses `P`. -/
theorem Cgrid_disjoint_P : Disjoint Cgrid P := by
  rw [Set.disjoint_left]
  intro z hz
  obtain ⟨p, q, rfl⟩ := eq_gridPt_of_mem_Cgrid hz
  exact gridPt_notMem_P p q

/-- `P ⊆ A`. -/
theorem P_subset_A : P ⊆ A := fun _ hz hC => Set.disjoint_left.1 Cgrid_disjoint_P hC hz

/-- `Q0 ⊆ A`. -/
theorem Q0_subset_A : Q0 ⊆ A := fun _ hz hC => hz.1 hC.1

/-- `A` is the union of `Q0` and `Q1`. -/
theorem Q0_union_Q1 : Q0 ∪ Q1 = A := by
  rw [Q1, union_sdiff_self, union_eq_right.2 Q0_subset_A]

/-! ### Boxes -/

/-- A box `a₁ < f < a₂`, `b₁ < g < b₂` in two continuous coordinates whose closed version lies
in a ball, and whose boundary misses `T`, satisfies the hypothesis of
`zeroDimensionalSpace_of_local`. -/
theorem box_aux {T : Set ℂ} {f g : ℂ → ℝ} (hf : Continuous f) (hg : Continuous g) {z : ℂ}
    {ε a₁ a₂ b₁ b₂ : ℝ} (ha₁ : a₁ < f z) (ha₂ : f z < a₂) (hb₁ : b₁ < g z) (hb₂ : g z < b₂)
    (hT : ∀ y ∈ T, f y ≠ a₁ ∧ f y ≠ a₂ ∧ g y ≠ b₁ ∧ g y ≠ b₂)
    (hball : {y | f y ∈ Icc a₁ a₂ ∧ g y ∈ Icc b₁ b₂} ⊆ ball z ε) :
    ∃ U F : Set ℂ, IsOpen U ∧ IsClosed F ∧ U ⊆ F ∧ z ∈ U ∧ F ⊆ ball z ε ∧ T ∩ F ⊆ U := by
  refine ⟨{y | f y ∈ Ioo a₁ a₂ ∧ g y ∈ Ioo b₁ b₂}, {y | f y ∈ Icc a₁ a₂ ∧ g y ∈ Icc b₁ b₂},
    (isOpen_Ioo.preimage hf).inter (isOpen_Ioo.preimage hg),
    (isClosed_Icc.preimage hf).inter (isClosed_Icc.preimage hg),
    fun y hy => ⟨Ioo_subset_Icc_self hy.1, Ioo_subset_Icc_self hy.2⟩,
    ⟨⟨ha₁, ha₂⟩, ⟨hb₁, hb₂⟩⟩, hball, ?_⟩
  rintro y ⟨hyT, ⟨hf1, hf2⟩, ⟨hg1, hg2⟩⟩
  obtain ⟨n1, n2, n3, n4⟩ := hT y hyT
  exact ⟨⟨lt_of_le_of_ne hf1 (Ne.symm n1), lt_of_le_of_ne hf2 n2⟩,
    ⟨lt_of_le_of_ne hg1 (Ne.symm n3), lt_of_le_of_ne hg2 n4⟩⟩

/-- `Q0` is zero-dimensional: rectangles bounded by grid lines are clopen in it. -/
theorem zeroDimensionalSpace_Q0 : ZeroDimensionalSpace Q0 := by
  apply zeroDimensionalSpace_of_local
  intro z _ ε hε
  obtain ⟨p₁, hp₁, hp₁'⟩ := exists_rat_btwn (show z.re - x₀ - ε / 4 < z.re - x₀ by linarith)
  obtain ⟨p₂, hp₂, hp₂'⟩ := exists_rat_btwn (show z.re - x₀ < z.re - x₀ + ε / 4 by linarith)
  obtain ⟨q₁, hq₁, hq₁'⟩ := exists_rat_btwn (show z.im - y₀ - ε / 4 < z.im - y₀ by linarith)
  obtain ⟨q₂, hq₂, hq₂'⟩ := exists_rat_btwn (show z.im - y₀ < z.im - y₀ + ε / 4 by linarith)
  refine box_aux (f := re) (g := im) continuous_re continuous_im
    (a₁ := x₀ + p₁) (a₂ := x₀ + p₂) (b₁ := y₀ + q₁) (b₂ := y₀ + q₂)
    (by linarith) (by linarith) (by linarith) (by linarith) ?_ ?_
  · rintro y ⟨hx, hy⟩
    exact ⟨fun h => hx ⟨p₁, h⟩, fun h => hx ⟨p₂, h⟩, fun h => hy ⟨q₁, h⟩, fun h => hy ⟨q₂, h⟩⟩
  · rintro y ⟨⟨h1, h2⟩, ⟨h3, h4⟩⟩
    rw [mem_ball, dist_eq_norm]
    refine (norm_le_abs_re_add_abs_im _).trans_lt ?_
    rw [sub_re, sub_im]
    have e1 : |y.re - z.re| < ε / 4 := abs_lt.2 ⟨by linarith, by linarith⟩
    have e2 : |y.im - z.im| < ε / 4 := abs_lt.2 ⟨by linarith, by linarith⟩
    linarith

/-- On a line `(x - x₀) - (y - y₀) = k` or `(x - x₀) + (y - y₀) = k` with `k` rational, a point
has its first coordinate on the grid exactly when its second one is. -/
theorem onGrid_iff_of_line {y : ℂ} {k : ℚ}
    (h : (y.re - x₀) - (y.im - y₀) = k ∨ (y.re - x₀) + (y.im - y₀) = k) :
    onGrid x₀ y.re ↔ onGrid y₀ y.im := by
  constructor
  · rintro ⟨p, hp⟩
    rcases h with h | h
    · exact ⟨p - k, by push_cast; linarith⟩
    · exact ⟨k - p, by push_cast; linarith⟩
  · rintro ⟨q, hq⟩
    rcases h with h | h
    · exact ⟨k + q, by push_cast; linarith⟩
    · exact ⟨k - q, by push_cast; linarith⟩

/-- The diagonal lines with rational offsets miss `Q1`. -/
theorem notMem_Q1_of_line {y : ℂ} {k : ℚ}
    (h : (y.re - x₀) - (y.im - y₀) = k ∨ (y.re - x₀) + (y.im - y₀) = k) : y ∉ Q1 := by
  rintro ⟨hA, hQ0⟩
  have hiff := onGrid_iff_of_line h
  by_cases hx : onGrid x₀ y.re
  · exact hA ⟨hx, hiff.1 hx⟩
  · exact hQ0 ⟨hx, fun hy => hx (hiff.2 hy)⟩

/-- `Q1` is zero-dimensional: rectangles bounded by the diagonal lines
`(x - x₀) ∓ (y - y₀) = k`, `k ∈ ℚ`, are clopen in it. -/
theorem zeroDimensionalSpace_Q1 : ZeroDimensionalSpace Q1 := by
  apply zeroDimensionalSpace_of_local
  intro z _ ε hε
  set u : ℂ → ℝ := fun y => (y.re - x₀) - (y.im - y₀) with hu
  set v : ℂ → ℝ := fun y => (y.re - x₀) + (y.im - y₀) with hv
  have hcu : Continuous u := by fun_prop
  have hcv : Continuous v := by fun_prop
  obtain ⟨k₁, hk₁, hk₁'⟩ := exists_rat_btwn (show u z - ε / 4 < u z by linarith)
  obtain ⟨k₂, hk₂, hk₂'⟩ := exists_rat_btwn (show u z < u z + ε / 4 by linarith)
  obtain ⟨l₁, hl₁, hl₁'⟩ := exists_rat_btwn (show v z - ε / 4 < v z by linarith)
  obtain ⟨l₂, hl₂, hl₂'⟩ := exists_rat_btwn (show v z < v z + ε / 4 by linarith)
  refine box_aux hcu hcv (a₁ := k₁) (a₂ := k₂) (b₁ := l₁) (b₂ := l₂)
    hk₁' hk₂ hl₁' hl₂ ?_ ?_
  · intro y hy
    refine ⟨fun h => notMem_Q1_of_line (k := k₁) (Or.inl h) hy,
      fun h => notMem_Q1_of_line (k := k₂) (Or.inl h) hy,
      fun h => notMem_Q1_of_line (k := l₁) (Or.inr h) hy,
      fun h => notMem_Q1_of_line (k := l₂) (Or.inr h) hy⟩
  · rintro y ⟨⟨h1, h2⟩, ⟨h3, h4⟩⟩
    rw [mem_ball, dist_eq_norm]
    refine (norm_le_abs_re_add_abs_im _).trans_lt ?_
    simp only [hu, hv] at h1 h2 h3 h4 hk₁ hk₂' hl₁ hl₂' hk₁' hk₂ hl₁' hl₂
    rw [sub_re, sub_im]
    have e1 : |y.re - z.re| < ε / 4 := abs_lt.2 ⟨by linarith, by linarith⟩
    have e2 : |y.im - z.im| < ε / 4 := abs_lt.2 ⟨by linarith, by linarith⟩
    linarith

end TopologyByExample.OpenProblems.Solutions.TbeOp1242
