/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
public import Mathlib.Analysis.Normed.Group.AddCircle
public import Mathlib.Topology.ContinuousMap.StoneWeierstrass
public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.LinearAlgebra.Complex.FiniteDimensional
public import Mathlib.SetTheory.Cardinal.Continuum

/-!
# Kronecker's theorem on simultaneous Diophantine approximation

Let `ι` be a finite type and `θ : ι → ℝ` a family such that `1` and the `θ i` are linearly
independent over `ℚ` (`KroneckerIndependent θ`, stated with integer coefficients; see
`kroneckerIndependent_iff_linearIndependent`). Kronecker's theorem says that the points
`(m θ i mod 1)ᵢ` of the torus `ι → UnitAddCircle` are dense, and in fact every nonempty open set
of the torus contains such a point for infinitely many natural numbers `m`, so the points with
`m ≥ N` are dense for every `N`.

## Main results

* `exists_nsmul_mem_of_isOpen`: the core statement, for a point `a` of the torus at which no
  nontrivial character `torusChar k` takes the value `1`: every nonempty open set contains
  `m • a` for some `m ≥ N`.
* `exists_ge_mem_of_isOpen`, `infinite_setOf_mem`, `dense_image_Ici`, `denseRange_nat`: the same
  for the point `(θ i mod 1)ᵢ` with `KroneckerIndependent θ`.
* `exists_approx`: for every target `t`, `ε > 0` and `N` there are `m ≥ N` and integers `p i`
  with `|m θ i - p i - t i| < ε`.
* `dense_image_Ici_circle`: the multiplicative form on `ι → Circle`.
* `exists_linearIndependent_of_injective`, `exists_linearIndependent_of_mk_le`: families
  `θ : α → ℝ` with `1, θ a` linearly independent over `ℚ`, for any `α` injecting into `ℝ`;
  `kroneckerIndependent_comp` and `kroneckerIndependent_finset` pass to finite subfamilies.

## Proof

We use averages along the orbit instead of Haar measure. For a continuous `f` on the torus `T`
and a point `a` with `torusChar k a ≠ 1` for `k ≠ 0`, consider the averages
`(1 / M) ∑_{m < M} f (m • a + t)`. The functions for which the averages started at any two points
`t, s` are asymptotically equal form a closed subspace of `C(T, ℂ)`. It contains each character:
for `k ≠ 0` the averages are `torusChar k t` times an average of powers of a complex number of
modulus one different from `1`, which tends to zero. The characters span a star subalgebra that
separates points, so by the Stone-Weierstrass theorem this subspace is everything.

Now suppose no `m • a` with `m ≥ N` lies in a nonempty open set `U`. Take a continuous bump
`φ ≥ 0` vanishing outside `U` and positive somewhere. Its averages along the orbit of `0` tend to
zero, hence so do its averages along every orbit. Finitely many translates of `φ` add up to a
function bounded below by a positive constant on the compact torus, and its averages along the
orbit of `0` are bounded below by that constant, a contradiction.

The families of the last part come from a basis of `ℝ` over `ℚ` containing `1`, which has
cardinality `𝔠`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Function AddCircle Cardinal

namespace TopologyByExample.OpenProblems.Solutions.MooreLSpace

variable {ι : Type*} [Fintype ι]

/-- The real numbers `1, θ i` are rationally independent, phrased with integer coefficients: the
only integer vector `k` for which `∑ i, k i * θ i` is an integer is `k = 0`. -/
def KroneckerIndependent (θ : ι → ℝ) : Prop :=
  ∀ k : ι → ℤ, (∃ n : ℤ, ∑ i, (k i : ℝ) * θ i = n) → k = 0

/-! ### Characters of the torus -/

/-- The map `AddCircle.toCircle` turns finite sums into products. -/
theorem toCircle_sum {T : ℝ} {κ : Type*} (s : Finset κ) (f : κ → AddCircle T) :
    toCircle (∑ i ∈ s, f i) = ∏ i ∈ s, toCircle (f i) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | insert j s hj ih => rw [Finset.sum_insert hj, Finset.prod_insert hj, toCircle_add, ih]

/-- The character `x ↦ exp (2 π i ∑ k i x i)` of the torus `ι → UnitAddCircle`. -/
def torusChar (k : ι → ℤ) : C(ι → UnitAddCircle, ℂ) where
  toFun x := (toCircle (∑ i, k i • x i) : ℂ)
  continuous_toFun := continuous_subtypeVal.comp <| continuous_toCircle.comp <|
    continuous_finsetSum _ fun i _ ↦ (continuous_zsmul (k i)).comp (continuous_apply i)

/-- Unfolding `torusChar`. -/
theorem torusChar_apply (k : ι → ℤ) (x : ι → UnitAddCircle) :
    torusChar k x = (toCircle (∑ i, k i • x i) : ℂ) := rfl

/-- A character is multiplicative. -/
theorem torusChar_add_apply (k : ι → ℤ) (x y : ι → UnitAddCircle) :
    torusChar k (x + y) = torusChar k x * torusChar k y := by
  simp only [torusChar_apply, Pi.add_apply, smul_add, Finset.sum_add_distrib, toCircle_add,
    Circle.coe_mul]

/-- A character turns multiples into powers. -/
theorem torusChar_nsmul_apply (k : ι → ℤ) (m : ℕ) (x : ι → UnitAddCircle) :
    torusChar k (m • x) = torusChar k x ^ m := by
  simp only [torusChar_apply, Pi.smul_apply, smul_comm (k _) m, ← Finset.smul_sum,
    toCircle_nsmul, Circle.coe_pow]

/-- Characters have modulus one. -/
theorem norm_torusChar_apply (k : ι → ℤ) (x : ι → UnitAddCircle) : ‖torusChar k x‖ = 1 :=
  Circle.norm_coe _

/-- The product of two characters is a character. -/
theorem torusChar_add (k l : ι → ℤ) : torusChar (k + l) = torusChar k * torusChar l := by
  ext x
  simp only [ContinuousMap.mul_apply, torusChar_apply, Pi.add_apply, add_smul,
    Finset.sum_add_distrib, toCircle_add, Circle.coe_mul]

/-- The trivial character. -/
theorem torusChar_zero : torusChar (0 : ι → ℤ) = 1 := by
  ext x
  simp [torusChar_apply]

/-- The conjugate of a character is a character. -/
theorem star_torusChar (k : ι → ℤ) : star (torusChar k) = torusChar (-k) := by
  ext x
  simp only [ContinuousMap.star_apply, torusChar_apply, Pi.neg_apply, neg_smul,
    Finset.sum_neg_distrib, toCircle_neg, Circle.coe_inv_eq_conj]
  rfl

/-- The character attached to a coordinate. -/
theorem torusChar_single [DecidableEq ι] (i : ι) (x : ι → UnitAddCircle) :
    torusChar (Pi.single i 1) x = (toCircle (x i) : ℂ) := by
  simp [torusChar_apply, Pi.single_apply]

/-- The star subalgebra of `C(ι → UnitAddCircle, ℂ)` generated by the characters. -/
def torusCharSubalgebra : StarSubalgebra ℂ C(ι → UnitAddCircle, ℂ) where
  toSubalgebra := Algebra.adjoin ℂ (range torusChar)
  star_mem' := by
    change Algebra.adjoin ℂ (range (torusChar (ι := ι))) ≤
      star (Algebra.adjoin ℂ (range (torusChar (ι := ι))))
    refine Algebra.adjoin_le ?_
    rintro - ⟨k, rfl⟩
    exact Algebra.subset_adjoin ⟨-k, (star_torusChar k).symm⟩

/-- The star subalgebra generated by the characters is their linear span. -/
theorem torusCharSubalgebra_coe :
    Subalgebra.toSubmodule (torusCharSubalgebra (ι := ι)).toSubalgebra =
      Submodule.span ℂ (range torusChar) := by
  apply Algebra.adjoin_eq_span_of_subset
  refine Subset.trans ?_ Submodule.subset_span
  intro x hx
  refine Submonoid.closure_induction (fun _ => id) ⟨0, torusChar_zero⟩ ?_ hx
  rintro - - - - ⟨k, rfl⟩ ⟨l, rfl⟩
  exact ⟨k + l, torusChar_add k l⟩

/-- The characters separate the points of the torus. -/
theorem torusCharSubalgebra_separatesPoints : (torusCharSubalgebra (ι := ι)).SeparatesPoints := by
  classical
  intro x y hxy
  obtain ⟨i, hi⟩ : ∃ i, x i ≠ y i := by
    by_contra! h
    exact hxy (funext h)
  refine ⟨_, ⟨torusChar (Pi.single i 1), Algebra.subset_adjoin ⟨_, rfl⟩, rfl⟩, ?_⟩
  dsimp only
  rw [torusChar_single, torusChar_single]
  exact fun h ↦ hi (injective_toCircle one_ne_zero (Circle.coe_inj.mp h))

/-- The linear span of the characters is dense in `C(ι → UnitAddCircle, ℂ)`. -/
theorem span_torusChar_closure_eq_top :
    (Submodule.span ℂ (range (torusChar (ι := ι)))).topologicalClosure = ⊤ := by
  rw [← torusCharSubalgebra_coe]
  exact congr_arg (Subalgebra.toSubmodule <| StarSubalgebra.toSubalgebra ·)
    (ContinuousMap.starSubalgebra_topologicalClosure_eq_top_of_separatesPoints _
      torusCharSubalgebra_separatesPoints)

/-! ### Averages along an orbit -/

/-- The average of `f` over the points `m • a + t`, `m < M`. -/
def orbitAvg (a : ι → UnitAddCircle) (f : C(ι → UnitAddCircle, ℂ)) (M : ℕ)
    (t : ι → UnitAddCircle) : ℂ :=
  (M : ℂ)⁻¹ * ∑ m ∈ Finset.range M, f (m • a + t)

omit [Fintype ι] in
/-- Orbit averages are additive in the function. -/
theorem orbitAvg_add (a : ι → UnitAddCircle) (f g : C(ι → UnitAddCircle, ℂ)) (M : ℕ)
    (t : ι → UnitAddCircle) : orbitAvg a (f + g) M t = orbitAvg a f M t + orbitAvg a g M t := by
  simp [orbitAvg, Finset.sum_add_distrib, mul_add]

omit [Fintype ι] in
/-- Orbit averages are homogeneous in the function. -/
theorem orbitAvg_smul (a : ι → UnitAddCircle) (c : ℂ) (f : C(ι → UnitAddCircle, ℂ)) (M : ℕ)
    (t : ι → UnitAddCircle) : orbitAvg a (c • f) M t = c * orbitAvg a f M t := by
  simp only [orbitAvg, ContinuousMap.smul_apply, smul_eq_mul, ← Finset.mul_sum]
  ring

omit [Fintype ι] in
/-- Orbit averages are `1`-Lipschitz in the function, for the sup norm. -/
theorem norm_orbitAvg_sub_le (a : ι → UnitAddCircle) (f g : C(ι → UnitAddCircle, ℂ)) (M : ℕ)
    (t : ι → UnitAddCircle) : ‖orbitAvg a f M t - orbitAvg a g M t‖ ≤ ‖f - g‖ := by
  rcases Nat.eq_zero_or_pos M with rfl | hM
  · simp [orbitAvg]
  rw [orbitAvg, orbitAvg, ← mul_sub, ← Finset.sum_sub_distrib, norm_mul, norm_inv,
    Complex.norm_natCast]
  have hsum : ‖∑ m ∈ Finset.range M, (f (m • a + t) - g (m • a + t))‖ ≤ M * ‖f - g‖ := by
    refine (norm_sum_le _ _).trans ?_
    calc ∑ m ∈ Finset.range M, ‖f (m • a + t) - g (m • a + t)‖
        ≤ ∑ _m ∈ Finset.range M, ‖f - g‖ := Finset.sum_le_sum fun m _ ↦ by
          rw [← ContinuousMap.sub_apply]; exact (f - g).norm_coe_le_norm _
      _ = M * ‖f - g‖ := by simp
  rw [inv_mul_le_iff₀ (by exact_mod_cast hM)]
  exact hsum

/-- The functions whose orbit averages along `a`, started at any two points, are asymptotically
equal. -/
def goodSubmodule (a : ι → UnitAddCircle) : Submodule ℂ C(ι → UnitAddCircle, ℂ) where
  carrier := {f | ∀ t s, Tendsto (fun M ↦ orbitAvg a f M t - orbitAvg a f M s) atTop (𝓝 0)}
  add_mem' {f g} hf hg t s := by
    simpa [orbitAvg_add, add_sub_add_comm] using (hf t s).add (hg t s)
  zero_mem' t s := by simp [orbitAvg]
  smul_mem' c f hf t s := by
    simpa [orbitAvg_smul, ← mul_sub] using (hf t s).const_mul c

omit [Fintype ι] in
/-- `goodSubmodule a` is closed. -/
theorem isClosed_goodSubmodule (a : ι → UnitAddCircle) :
    IsClosed (goodSubmodule a : Set C(ι → UnitAddCircle, ℂ)) := by
  refine isClosed_of_closure_subset fun f hf t s ↦ ?_
  rw [Metric.tendsto_atTop]
  intro ε hε
  obtain ⟨g, hg, hfg⟩ := Metric.mem_closure_iff.mp hf (ε / 3) (by positivity)
  obtain ⟨M₀, hM₀⟩ := Metric.tendsto_atTop.mp (hg t s) (ε / 3) (by positivity)
  refine ⟨M₀, fun M hM ↦ ?_⟩
  have h1 := norm_orbitAvg_sub_le a f g M t
  have h2 := norm_orbitAvg_sub_le a f g M s
  have h3 := hM₀ M hM
  rw [dist_eq_norm, sub_zero] at h3 ⊢
  rw [dist_eq_norm] at hfg
  have : orbitAvg a f M t - orbitAvg a f M s = (orbitAvg a f M t - orbitAvg a g M t) +
      (orbitAvg a g M t - orbitAvg a g M s) - (orbitAvg a f M s - orbitAvg a g M s) := by ring
  rw [this]
  refine (norm_sub_le _ _).trans_lt ?_
  linarith [norm_add_le (orbitAvg a f M t - orbitAvg a g M t)
    (orbitAvg a g M t - orbitAvg a g M s)]

omit [Fintype ι] in
/-- Averages of the powers of a complex number `w ≠ 1` of modulus one tend to zero. -/
theorem tendsto_geom_avg {w : ℂ} (hw : ‖w‖ = 1) (hw1 : w ≠ 1) :
    Tendsto (fun M : ℕ ↦ (M : ℂ)⁻¹ * ∑ m ∈ Finset.range M, w ^ m) atTop (𝓝 0) := by
  have hpos : 0 < ‖w - 1‖ := norm_pos_iff.mpr (sub_ne_zero.mpr hw1)
  refine squeeze_zero_norm (a := fun M : ℕ ↦ 2 / ‖w - 1‖ * (M : ℝ)⁻¹) (fun M ↦ ?_) ?_
  · rw [geom_sum_eq hw1, norm_mul, norm_div, norm_inv, Complex.norm_natCast]
    have : ‖w ^ M - 1‖ ≤ 2 := (norm_sub_le _ _).trans (by simp [hw]; norm_num)
    calc (M : ℝ)⁻¹ * (‖w ^ M - 1‖ / ‖w - 1‖) ≤ (M : ℝ)⁻¹ * (2 / ‖w - 1‖) := by gcongr
      _ = _ := mul_comm _ _
  · simpa using (tendsto_inv_atTop_nhds_zero_nat (𝕜 := ℝ)).const_mul (2 / ‖w - 1‖)

/-- Under the hypothesis of Kronecker's theorem every character lies in `goodSubmodule a`. -/
theorem torusChar_mem_goodSubmodule {a : ι → UnitAddCircle}
    (ha : ∀ k : ι → ℤ, torusChar k a = 1 → k = 0) (k : ι → ℤ) :
    torusChar k ∈ goodSubmodule a := by
  intro t s
  by_cases hk : k = 0
  · subst hk
    simp [orbitAvg, torusChar_zero]
  have hw1 : torusChar k a ≠ 1 := fun h ↦ hk (ha k h)
  have key : ∀ u M, orbitAvg a (torusChar k) M u =
      torusChar k u * ((M : ℂ)⁻¹ * ∑ m ∈ Finset.range M, torusChar k a ^ m) := by
    intro u M
    simp only [orbitAvg, torusChar_add_apply, torusChar_nsmul_apply, Finset.mul_sum]
    exact Finset.sum_congr rfl fun m _ ↦ by ring
  simp_rw [key, ← sub_mul]
  simpa using (tendsto_geom_avg (norm_torusChar_apply k a) hw1).const_mul
    (torusChar k t - torusChar k s)

/-- Under the hypothesis of Kronecker's theorem every continuous function lies in
`goodSubmodule a`. -/
theorem goodSubmodule_eq_top {a : ι → UnitAddCircle}
    (ha : ∀ k : ι → ℤ, torusChar k a = 1 → k = 0) : goodSubmodule a = ⊤ := by
  refine eq_top_iff.mpr ?_
  rw [← span_torusChar_closure_eq_top]
  refine Submodule.topologicalClosure_minimal _ ?_ (isClosed_goodSubmodule a)
  exact Submodule.span_le.mpr (by rintro - ⟨k, rfl⟩; exact torusChar_mem_goodSubmodule ha k)

/-! ### Kronecker's theorem for a point of the torus -/

/-- **Kronecker's theorem**, core form. If `a` is a point of the torus `ι → UnitAddCircle` on
which no nontrivial character is trivial, then every nonempty open set contains `m • a` for
some `m ≥ N`. -/
theorem exists_nsmul_mem_of_isOpen {a : ι → UnitAddCircle}
    (ha : ∀ k : ι → ℤ, torusChar k a = 1 → k = 0) {U : Set (ι → UnitAddCircle)}
    (hU : IsOpen U) (hne : U.Nonempty) (N : ℕ) : ∃ m ≥ N, m • a ∈ U := by
  by_contra! hcon
  obtain ⟨x₀, hx₀⟩ := hne
  obtain ⟨r, hr, hball⟩ := Metric.isOpen_iff.mp hU x₀ hx₀
  set φ : (ι → UnitAddCircle) → ℝ := fun x ↦ max 0 (r - dist x x₀) with hφ_def
  have hφc : Continuous φ :=
    continuous_const.max (continuous_const.sub (continuous_id.dist continuous_const))
  have hφ0 : ∀ x, 0 ≤ φ x := fun x ↦ le_max_left _ _
  have hφU : ∀ x, 0 < φ x → x ∈ U := by
    intro x hx
    apply hball
    rw [Metric.mem_ball]
    by_contra! h
    simp [φ, h] at hx
  let f : C(ι → UnitAddCircle, ℂ) := ⟨fun x ↦ (φ x : ℂ), Complex.continuous_ofReal.comp hφc⟩
  have hgood : f ∈ goodSubmodule a := (goodSubmodule_eq_top ha).symm ▸ Submodule.mem_top
  -- The averages of `f` along the orbit of `0` tend to zero.
  have h0 : Tendsto (fun M ↦ orbitAvg a f M 0) atTop (𝓝 0) := by
    have hconst : ∀ M ≥ N, orbitAvg a f M 0 = (M : ℂ)⁻¹ * ∑ m ∈ Finset.range N, f (m • a) := by
      intro M hM
      simp only [orbitAvg, add_zero]
      rw [← Finset.sum_range_add_sum_Ico _ hM, Finset.sum_eq_zero (s := Finset.Ico N M), add_zero]
      intro m hm
      have : φ (m • a) = 0 :=
        le_antisymm (not_lt.mp fun h ↦ hcon m (Finset.mem_Ico.mp hm).1 (hφU _ h)) (hφ0 _)
      simp [f, this]
    have := (tendsto_inv_atTop_nhds_zero_nat (𝕜 := ℂ)).mul_const
      (∑ m ∈ Finset.range N, f (m • a))
    rw [zero_mul] at this
    exact this.congr' ((eventually_ge_atTop N).mono fun M hM ↦ (hconst M hM).symm)
  -- Hence along every orbit.
  have ht : ∀ t, Tendsto (fun M ↦ orbitAvg a f M t) atTop (𝓝 0) := by
    intro t
    simpa using (hgood t 0).add h0
  -- Finitely many translates of the support of `φ` cover the torus.
  have hcover : Set.univ ⊆ ⋃ t, {y | 0 < φ (y + t)} := by
    intro y _
    refine mem_iUnion.mpr ⟨x₀ - y, ?_⟩
    simp [φ, hr]
  obtain ⟨F, hF⟩ := isCompact_univ.elim_finite_subcover (fun t ↦ {y | 0 < φ (y + t)})
    (fun t ↦ isOpen_lt continuous_const (hφc.comp (continuous_id.add continuous_const))) hcover
  set g : (ι → UnitAddCircle) → ℝ := fun y ↦ ∑ t ∈ F, φ (y + t) with hg_def
  have hgc : Continuous g :=
    continuous_finsetSum _ fun t _ ↦ hφc.comp (continuous_id.add continuous_const)
  have hgpos : ∀ y, 0 < g y := by
    intro y
    obtain ⟨t, htF, hty⟩ := mem_iUnion₂.mp (hF (Set.mem_univ y))
    exact Finset.sum_pos' (fun t _ ↦ hφ0 _) ⟨t, htF, hty⟩
  obtain ⟨y₀, -, hy₀⟩ := isCompact_univ.exists_isMinOn univ_nonempty hgc.continuousOn
  have hident : ∀ M : ℕ, ∑ t ∈ F, orbitAvg a f M t =
      (((M : ℝ)⁻¹ * ∑ m ∈ Finset.range M, g (m • a) : ℝ) : ℂ) := by
    intro M
    simp only [orbitAvg, ← Finset.mul_sum, g, f, ContinuousMap.coe_mk]
    push_cast
    congr 1
    exact Finset.sum_comm
  have hre : Tendsto (fun M : ℕ ↦ (M : ℝ)⁻¹ * ∑ m ∈ Finset.range M, g (m • a)) atTop (𝓝 0) := by
    have hs := tendsto_finsetSum F fun t _ ↦ ht t
    rw [Finset.sum_const_zero] at hs
    have := (Complex.continuous_re.tendsto 0).comp hs
    simpa only [Function.comp_def, hident, Complex.ofReal_re, Complex.zero_re] using this
  have hlow : ∀ M : ℕ, 1 ≤ M → g y₀ ≤ (M : ℝ)⁻¹ * ∑ m ∈ Finset.range M, g (m • a) := by
    intro M hM
    have hM' : (0 : ℝ) < M := by exact_mod_cast hM
    rw [le_inv_mul_iff₀ hM']
    calc (M : ℝ) * g y₀ = ∑ _m ∈ Finset.range M, g y₀ := by simp
      _ ≤ _ := Finset.sum_le_sum fun m _ ↦ hy₀ (Set.mem_univ _)
  have := ge_of_tendsto hre ((eventually_ge_atTop 1).mono hlow)
  linarith [hgpos y₀]

/-- **Kronecker's theorem**, core density form: for every `N`, the multiples `m • a`, `m ≥ N`,
are dense in the torus. -/
theorem dense_image_Ici_nsmul {a : ι → UnitAddCircle}
    (ha : ∀ k : ι → ℤ, torusChar k a = 1 → k = 0) (N : ℕ) :
    Dense ((fun m : ℕ ↦ m • a) '' Ici N) := by
  refine dense_iff_inter_open.mpr fun U hU hne ↦ ?_
  obtain ⟨m, hm, hmU⟩ := exists_nsmul_mem_of_isOpen ha hU hne N
  exact ⟨m • a, hmU, m, hm, rfl⟩

/-! ### Kronecker's theorem for real numbers -/

omit [Fintype ι] in
/-- The multiples of the point `(θ i mod 1)ᵢ` of the torus. -/
theorem nsmul_coe (θ : ι → ℝ) (m : ℕ) :
    m • (fun i ↦ (θ i : UnitAddCircle)) = fun i ↦ ((m * θ i : ℝ) : UnitAddCircle) := by
  funext i
  rw [Pi.smul_apply, ← AddCircle.coe_nsmul, nsmul_eq_mul]

/-- If `1, θ i` are rationally independent, no nontrivial character is trivial at the point
`(θ i mod 1)ᵢ` of the torus. -/
theorem torusChar_coe_eq_one {θ : ι → ℝ} (hθ : KroneckerIndependent θ) (k : ι → ℤ)
    (h : torusChar k (fun i ↦ (θ i : UnitAddCircle)) = 1) : k = 0 := by
  apply hθ k
  rw [torusChar_apply, ← Circle.coe_one, Circle.coe_inj, ← toCircle_zero] at h
  have h0 := injective_toCircle one_ne_zero h
  have hcoe : ∀ s : Finset ι, ((∑ i ∈ s, (k i : ℝ) * θ i : ℝ) : UnitAddCircle) =
      ∑ i ∈ s, k i • (θ i : UnitAddCircle) := by
    intro s
    classical
    induction s using Finset.induction_on with
    | empty => simp
    | insert j s hj ih =>
      rw [Finset.sum_insert hj, Finset.sum_insert hj, AddCircle.coe_add, ih, ← zsmul_eq_mul,
        AddCircle.coe_zsmul]
  have hsum : ((∑ i, (k i : ℝ) * θ i : ℝ) : UnitAddCircle) = 0 := by
    rw [hcoe, h0]
  obtain ⟨n, hn⟩ := (AddCircle.coe_eq_zero_iff (p := (1 : ℝ))).mp hsum
  exact ⟨n, by rw [← hn, zsmul_eq_mul, mul_one]⟩

/-- **Kronecker's theorem.** If `1, θ i` are rationally independent, then every nonempty open
subset of the torus `ι → UnitAddCircle` contains the point `(m θ i mod 1)ᵢ` for some `m ≥ N`. -/
theorem exists_ge_mem_of_isOpen {θ : ι → ℝ} (hθ : KroneckerIndependent θ)
    {U : Set (ι → UnitAddCircle)} (hU : IsOpen U) (hne : U.Nonempty) (N : ℕ) :
    ∃ m ≥ N, (fun i ↦ ((m * θ i : ℝ) : UnitAddCircle)) ∈ U := by
  obtain ⟨m, hm, hmU⟩ := exists_nsmul_mem_of_isOpen (torusChar_coe_eq_one hθ) hU hne N
  exact ⟨m, hm, nsmul_coe θ m ▸ hmU⟩

/-- **Kronecker's theorem**, infinitely-often form: every nonempty open subset of the torus
contains `(m θ i mod 1)ᵢ` for infinitely many natural numbers `m`. -/
theorem infinite_setOf_mem {θ : ι → ℝ} (hθ : KroneckerIndependent θ)
    {U : Set (ι → UnitAddCircle)} (hU : IsOpen U) (hne : U.Nonempty) :
    {m : ℕ | (fun i ↦ ((m * θ i : ℝ) : UnitAddCircle)) ∈ U}.Infinite :=
  Nat.frequently_atTop_iff_infinite.mp <| frequently_atTop.mpr fun N ↦
    exists_ge_mem_of_isOpen hθ hU hne N

/-- **Kronecker's theorem**, density form: for every `N`, the points `(m θ i mod 1)ᵢ` with
`m ≥ N` are dense in the torus. -/
theorem dense_image_Ici {θ : ι → ℝ} (hθ : KroneckerIndependent θ) (N : ℕ) :
    Dense ((fun m : ℕ ↦ fun i ↦ ((m * θ i : ℝ) : UnitAddCircle)) '' Ici N) := by
  refine dense_iff_inter_open.mpr fun U hU hne ↦ ?_
  obtain ⟨m, hm, hmU⟩ := exists_ge_mem_of_isOpen hθ hU hne N
  exact ⟨_, hmU, m, hm, rfl⟩

/-- **Kronecker's theorem**, density form: the points `(m θ i mod 1)ᵢ`, `m : ℕ`, are dense in
the torus. -/
theorem denseRange_nat {θ : ι → ℝ} (hθ : KroneckerIndependent θ) :
    DenseRange (fun m : ℕ ↦ fun i ↦ ((m * θ i : ℝ) : UnitAddCircle)) :=
  (dense_image_Ici hθ 0).mono (image_subset_range _ _)

/-- **Kronecker's theorem**, approximation form: for every target `t`, every `ε > 0` and every
`N` there are `m ≥ N` and integers `p i` with `|m θ i - p i - t i| < ε` for all `i`. -/
theorem exists_approx {θ : ι → ℝ} (hθ : KroneckerIndependent θ) (t : ι → ℝ) {ε : ℝ}
    (hε : 0 < ε) (N : ℕ) : ∃ m ≥ N, ∃ p : ι → ℤ, ∀ i, |m * θ i - p i - t i| < ε := by
  obtain ⟨m, hm, hmem⟩ := exists_ge_mem_of_isOpen hθ
    (Metric.isOpen_ball (x := fun i ↦ (t i : UnitAddCircle)) (ε := ε))
    (Metric.nonempty_ball.mpr hε) N
  refine ⟨m, hm, fun i ↦ round (m * θ i - t i), fun i ↦ ?_⟩
  have hi := (dist_pi_lt_iff hε).mp (Metric.mem_ball.mp hmem) i
  rw [dist_eq_norm, ← AddCircle.coe_sub, UnitAddCircle.norm_eq] at hi
  convert hi using 2
  ring

/-! ### Kronecker's theorem on the unit circle -/

/-- **Kronecker's theorem** on the unit circle: if no nontrivial monomial `∏ i, z i ^ k i`
equals `1`, then for every `N` the simultaneous powers `(z i ^ m)ᵢ`, `m ≥ N`, are dense in
`ι → Circle`. -/
theorem dense_image_Ici_circle {z : ι → Circle}
    (hz : ∀ k : ι → ℤ, ∏ i, z i ^ k i = 1 → k = 0) (N : ℕ) :
    Dense ((fun m : ℕ ↦ fun i ↦ z i ^ m) '' Ici N) := by
  let e : UnitAddCircle ≃ₜ Circle := homeomorphCircle one_ne_zero
  let a : ι → UnitAddCircle := fun i ↦ e.symm (z i)
  have hza : ∀ i, toCircle (a i) = z i := fun i ↦ by
    rw [← homeomorphCircle_apply one_ne_zero]
    exact e.apply_symm_apply (z i)
  have ha : ∀ k : ι → ℤ, torusChar k a = 1 → k = 0 := by
    intro k hk
    apply hz k
    rw [torusChar_apply, ← Circle.coe_one, Circle.coe_inj, toCircle_sum] at hk
    simpa only [toCircle_zsmul, hza] using hk
  let Φ : (ι → UnitAddCircle) ≃ₜ (ι → Circle) := Homeomorph.piCongrRight fun _ ↦ e
  have hΦ : ∀ m : ℕ, Φ (m • a) = fun i ↦ z i ^ m := fun m ↦ by
    funext i
    simp only [Φ, Homeomorph.piCongrRight_apply, Pi.smul_apply, e,
      homeomorphCircle_apply, toCircle_nsmul, hza]
  have hD := Φ.isDenseEmbedding.dense_image.mpr (dense_image_Ici_nsmul ha N)
  rw [image_image] at hD
  simpa only [hΦ] using hD

/-! ### Rational independence -/

/-- Linear independence of `1, θ i` over `ℚ` gives `KroneckerIndependent θ`. -/
theorem kroneckerIndependent_of_linearIndependent {θ : ι → ℝ}
    (h : LinearIndependent ℚ (Option.elim' (1 : ℝ) θ)) : KroneckerIndependent θ := by
  rintro k ⟨n, hn⟩
  rw [Fintype.linearIndependent_iff] at h
  have hk := h (Option.elim' (-(n : ℚ)) fun i ↦ (k i : ℚ)) (by
    rw [Fintype.sum_option]
    simp [Rat.smul_def, hn])
  funext i
  simpa using hk (some i)

/-- Conversely, `KroneckerIndependent θ` gives linear independence of `1, θ i` over `ℚ`. -/
theorem linearIndependent_of_kroneckerIndependent {θ : ι → ℝ} (h : KroneckerIndependent θ) :
    LinearIndependent ℚ (Option.elim' (1 : ℝ) θ) := by
  rw [Fintype.linearIndependent_iff]
  intro g hg
  rw [Fintype.sum_option] at hg
  simp only [Option.elim'_none, Option.elim'_some, Rat.smul_def, mul_one] at hg
  set D : ℕ := ∏ o, (g o).den with hD_def
  have hD0 : (D : ℚ) ≠ 0 := by
    rw [hD_def, Nat.cast_prod]
    exact Finset.prod_ne_zero_iff.mpr fun o _ ↦ by exact_mod_cast (g o).den_nz
  have hDint : ∀ o, ∃ z : ℤ, (D : ℚ) * g o = z := by
    intro o
    obtain ⟨c, hc⟩ := Finset.dvd_prod_of_mem (fun o ↦ (g o).den) (Finset.mem_univ o)
    refine ⟨c * (g o).num, ?_⟩
    rw [hD_def, hc, Nat.cast_mul, mul_comm ((g o).den : ℚ), mul_assoc, Rat.den_mul_eq_num]
    push_cast
    ring
  choose z hz using hDint
  have hzR : ∀ o, (D : ℝ) * (g o : ℝ) = z o := fun o ↦ by exact_mod_cast hz o
  have hk := h (fun i ↦ z (some i)) ⟨-z none, by
    have : ∑ i, (z (some i) : ℝ) * θ i = D * ∑ i, (g (some i) : ℝ) * θ i := by
      rw [Finset.mul_sum]
      exact Finset.sum_congr rfl fun i _ ↦ by rw [← hzR, mul_assoc]
    rw [this, eq_neg_of_add_eq_zero_right hg]
    push_cast
    rw [← hzR]
    ring⟩
  have hsome : ∀ i, g (some i) = 0 := fun i ↦ by
    have := hz (some i)
    rw [show z (some i) = 0 from congrFun hk i, Int.cast_zero] at this
    exact (mul_eq_zero.mp this).resolve_left hD0
  intro o
  cases o with
  | some i => exact hsome i
  | none =>
    simp only [hsome, Rat.cast_zero, zero_mul, Finset.sum_const_zero, add_zero] at hg
    exact_mod_cast hg

/-- Rational independence of `1, θ i`, two equivalent formulations. -/
theorem kroneckerIndependent_iff_linearIndependent {θ : ι → ℝ} :
    KroneckerIndependent θ ↔ LinearIndependent ℚ (Option.elim' (1 : ℝ) θ) :=
  ⟨linearIndependent_of_kroneckerIndependent, kroneckerIndependent_of_linearIndependent⟩

/-- A ℚ-linearly independent family `1, θ a` (indexed by an arbitrary type) yields
`KroneckerIndependent` for each finite injectively indexed subfamily. -/
theorem kroneckerIndependent_comp {α : Type*} {θ : α → ℝ}
    (h : LinearIndependent ℚ (Option.elim' (1 : ℝ) θ)) (e : ι → α) (he : Injective e) :
    KroneckerIndependent (θ ∘ e) := by
  apply kroneckerIndependent_of_linearIndependent
  convert h.comp (Option.map e) (Option.map_injective he) using 1
  funext o
  cases o <;> rfl

omit [Fintype ι] in
/-- A ℚ-linearly independent family `1, θ a` yields `KroneckerIndependent` for the subfamily
indexed by any finite set. -/
theorem kroneckerIndependent_finset {α : Type*} {θ : α → ℝ}
    (h : LinearIndependent ℚ (Option.elim' (1 : ℝ) θ)) (s : Finset α) :
    KroneckerIndependent (fun i : s ↦ θ i) :=
  kroneckerIndependent_comp h _ Subtype.val_injective

/-! ### Large independent families -/

/-- For any type `α` injecting into `ℝ` there is a family `θ : α → ℝ` such that `1` together
with the `θ a` is linearly independent over `ℚ`. -/
theorem exists_linearIndependent_of_injective {α : Type*} (f : α → ℝ) (hf : Injective f) :
    ∃ θ : α → ℝ, LinearIndependent ℚ (Option.elim' (1 : ℝ) θ) := by
  obtain ⟨b, -, h1b, hspan, hli⟩ := exists_linearIndepOn_id_extension (K := ℚ)
    (LinearIndepOn.singleton (v := id) (one_ne_zero (α := ℝ))) (subset_univ _)
  have hli' : LinearIndependent ℚ ((↑) : b → ℝ) := hli
  have hb : #b = 𝔠 := by
    rw [← Real.rank_rat_real]
    refine (Module.Basis.mk hli' ?_).mk_eq_rank''
    intro x _
    simpa using hspan (mem_univ x)
  have one_mem : (1 : ℝ) ∈ b := h1b rfl
  have : Infinite b := Cardinal.infinite_iff.mpr (hb ▸ aleph0_le_continuum)
  let c : Set b := {⟨1, one_mem⟩}ᶜ
  have h1 : #({⟨1, one_mem⟩} : Set b) < #b := by
    rw [mk_singleton, hb]
    exact one_lt_aleph0.trans_le aleph0_le_continuum
  have hc : #c = #ℝ := by rw [mk_real, mk_compl_of_infinite _ h1, hb]
  let g : ℝ ≃ c := (Cardinal.eq.mp hc.symm).some
  let θ : α → ℝ := fun x ↦ ((g (f x) : b) : ℝ)
  refine ⟨θ, ?_⟩
  let φ : Option α → b := fun o ↦ Option.elim' ⟨1, one_mem⟩ (fun x ↦ (g (f x) : b)) o
  have hφ : Injective φ := by
    have hne : ∀ x, (g (f x) : b) ≠ ⟨1, one_mem⟩ := fun x ↦ (g (f x)).property
    rintro (_ | x) (_ | y) hxy
    · rfl
    · exact absurd hxy.symm (hne y)
    · exact absurd hxy (hne x)
    · exact congrArg some (hf (g.injective (Subtype.val_injective hxy)))
  convert hli'.comp φ hφ using 1
  funext o
  cases o <;> rfl

/-- For any type `α` of cardinality at most the continuum there is a family `θ : α → ℝ` such
that `1` together with the `θ a` is linearly independent over `ℚ`. -/
theorem exists_linearIndependent_of_mk_le {α : Type} (hα : #α ≤ 𝔠) :
    ∃ θ : α → ℝ, LinearIndependent ℚ (Option.elim' (1 : ℝ) θ) := by
  rw [← mk_real] at hα
  obtain ⟨f⟩ := hα
  exact exists_linearIndependent_of_injective f f.injective

end TopologyByExample.OpenProblems.Solutions.MooreLSpace
