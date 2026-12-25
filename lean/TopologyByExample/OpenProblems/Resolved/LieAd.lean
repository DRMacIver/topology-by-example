/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.LieNorm
public import Mathlib.Algebra.Lie.OfAssociative
public import Mathlib.Analysis.Normed.Operator.Mul
import Mathlib.Analysis.SpecialFunctions.Exponential
import Mathlib.Analysis.Calculus.Deriv.Slope

/-!
# The Lie algebra of a locally compact group without small subgroups

Every continuous homomorphism from the group to the multiplicative monoid of a Banach algebra has a
differential, a linear map on the space of one-parameter subgroups. The differential of the action
by conjugation is the Lie bracket, and all differentials respect the bracket.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Function Filter Topology NormedSpace
open TopologyByExample.OpenProblems.Solutions.TbeOp0322

namespace TopologyByExample.OpenProblems.Resolved.LieGroups

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [T2Space G]
  {L : EscapeLength G} {D : Flat.Control L}

namespace Lie

/-- Conjugation of a one-parameter subgroup. -/
def conj (g : G) (X : Lie D) : Lie D :=
  ⟨fun s ↦ g * X s * g⁻¹, (continuous_const.mul X.continuous).mul continuous_const, fun s t ↦ by
    rw [OneParam.map_add X]
    group⟩

omit [T2Space G] in
theorem conj_apply (g : G) (X : Lie D) (s : ℝ) : conj g X s = g * X s * g⁻¹ := rfl

theorem conj_add (g : G) (X Y : Lie D) : conj g (X + Y) = conj g X + conj g Y :=
  near_ext (((add_near X Y).conj g).trans ((Near.of_eq fun s _ ↦ by
    rw [conj_apply, conj_apply]
    group).trans (add_near (conj g X) (conj g Y)).symm))

/-- The action by conjugation. -/
noncomputable def Ad (D : Flat.Control L) : G →* (Lie D →L[ℝ] Lie D) where
  toFun g := LinearMap.toContinuousLinearMap
    { toFun := conj g, map_add' := conj_add g, map_smul' := fun _ _ ↦ rfl }
  map_one' := ContinuousLinearMap.ext fun X ↦ OneParam.ext' fun s ↦ by
    change 1 * X s * 1⁻¹ = X s
    group
  map_mul' g h := ContinuousLinearMap.ext fun X ↦ OneParam.ext' fun s ↦ by
    change g * h * X s * (g * h)⁻¹ = g * (h * X s * h⁻¹) * g⁻¹
    group

theorem Ad_apply (g : G) (X : Lie D) (s : ℝ) : Ad D g X s = g * X s * g⁻¹ := rfl

variable (D) in
theorem Ad_lipschitz : ∃ c : ℝ, 0 < c ∧ ∀ g, L g ≤ D.r → ‖Ad D g - 1‖ ≤ c * L g := by
  obtain ⟨δ, B, hδ, hB, h⟩ := exists_lipschitz D
  have hK := D.kpos
  have hC := D.cpos
  have hr := D.rpos
  refine ⟨B * D.C, by positivity, fun g hg ↦ ?_⟩
  refine ContinuousLinearMap.opNorm_le_of_ball (ε := min (min δ (δ / D.K)) D.r) (by positivity)
    (mul_nonneg (by positivity) (L.nonneg _)) fun X hX ↦ ?_
  rw [mem_ball_zero_iff] at hX
  have h1 : ‖X‖ ≤ δ := hX.le.trans ((min_le_left _ _).trans (min_le_left _ _))
  have h2 : ‖X‖ ≤ δ / D.K := hX.le.trans ((min_le_left _ _).trans (min_le_right _ _))
  have h3 : ‖Ad D g X‖ ≤ δ := by
    refine (norm_le (mul_nonneg hK.le (norm_nonneg X)) fun s ↦ ?_).trans
      ((mul_le_mul_of_nonneg_left h2 hK.le).trans_eq (mul_div_cancel₀ _ hK.ne'))
    rw [Ad_apply]
    refine (D.conj _ _ hg).trans ?_
    rw [mul_assoc]
    exact mul_le_mul_of_nonneg_left (X.length_le s) hK.le
  have h4 : L (X 1) ≤ ‖X‖ := by simpa using X.length_le 1
  have h5 := h (Ad D g X) X h3 h1
  rw [Ad_apply] at h5
  change ‖Ad D g X - X‖ ≤ _
  refine h5.trans ?_
  have h6 := D.comm g (X 1) hg (h4.trans (hX.le.trans (min_le_right _ _)))
  calc _ ≤ B * (D.C * L g * L (X 1)) := by gcongr
    _ ≤ B * (D.C * L g * ‖X‖) := by
        have := L.nonneg g
        gcongr
    _ = _ := by ring

theorem continuous_Ad : Continuous (Ad D) := by
  obtain ⟨c, hc, h⟩ := Ad_lipschitz D
  refine continuous_iff_continuousAt.2 fun g ↦ ?_
  have h1 : Tendsto (fun x ↦ L (g⁻¹ * x)) (𝓝 g) (𝓝 0) := by
    have h2 : Continuous fun x ↦ L (g⁻¹ * x) :=
      L.continuous.comp (continuous_const.mul continuous_id)
    simpa [L.one] using h2.tendsto g
  have h2 : Tendsto (fun x ↦ Ad D (g⁻¹ * x) - 1) (𝓝 g) (𝓝 0) := by
    refine squeeze_zero_norm' ?_ (by simpa using h1.const_mul c)
    filter_upwards [h1.eventually (gt_mem_nhds D.rpos)] with x hx using h _ hx.le
  have h3 := (h2.add_const 1).const_mul (Ad D g)
  rw [zero_add, mul_one] at h3
  refine h3.congr fun x ↦ ?_
  rw [sub_add_cancel, ← map_mul, mul_inv_cancel_left]

section Rep

variable {A : Type} [NormedRing A] {ρ : G →* A}

variable [NormedAlgebra ℝ A]

omit [IsTopologicalGroup G] [T2Space G] in
theorem rep_lipschitz (hρ : Continuous ρ) :
    ∃ c r : ℝ, 0 < c ∧ 0 < r ∧ ∀ g, L g ≤ r → ‖ρ g - 1‖ ≤ c * L g := by
  have h1 : ∀ᶠ x in 𝓝 (1 : G), ‖ρ x - 1‖ < 1 / 2 := by
    have h2 : Continuous fun x ↦ ‖ρ x - 1‖ := (hρ.sub continuous_const).norm
    exact h2.continuousAt.eventually (gt_mem_nhds (by simp))
  obtain ⟨r, hr, h1⟩ := L.small _ h1
  refine ⟨4 / r, r / 2, by positivity, by positivity, fun g hg ↦ ?_⟩
  by_cases hg1 : g = 1
  · simp [hg1, L.one]
  have h2 := L.pos g hg1
  set q := r / 2 / L g with hq
  have h3 : 1 ≤ q := (one_le_div h2).2 hg
  have h4 := Nat.floor_le (show 0 ≤ q by linarith)
  have h5 := Nat.lt_floor_add_one q
  have h6 : (1 : ℝ) ≤ ⌊q⌋₊ := by exact_mod_cast (Nat.one_le_floor_iff _).2 h3
  have h7 (j : ℕ) (hj : j ≤ ⌊q⌋₊) : ‖ρ g ^ j - 1‖ ≤ 1 / 2 := by
    rw [← map_pow]
    refine (h1 _ ((length_pow L.one L.mul g j).trans_lt ?_)).le
    have h8 : (j : ℝ) ≤ q := (Nat.cast_le.2 hj).trans h4
    have h9 : j * L g ≤ r / 2 := (le_div_iff₀ h2).1 h8
    linarith
  have h8 : (⌊q⌋₊ : ℝ) * ‖ρ g - 1‖ ≤ 1 := by
    have h9 : (⌊q⌋₊ : ℝ) • (ρ g - 1) = (ρ g ^ ⌊q⌋₊ - 1) -
        ∑ j ∈ Finset.range ⌊q⌋₊, (ρ g ^ j - 1) * (ρ g - 1) := by
      rw [← Finset.sum_mul, Finset.sum_sub_distrib, sub_mul, geom_sum_mul]
      simp only [Finset.sum_const, Finset.card_range, nsmul_eq_mul, mul_one, sub_sub_cancel]
      rw [Algebra.smul_def, map_natCast]
    have h10 : ‖∑ j ∈ Finset.range ⌊q⌋₊, (ρ g ^ j - 1) * (ρ g - 1)‖ ≤
        ⌊q⌋₊ * (1 / 2 * ‖ρ g - 1‖) := by
      refine (norm_sum_le _ _).trans ((Finset.sum_le_sum fun j hj ↦ (norm_mul_le _ _).trans
        (mul_le_mul_of_nonneg_right (h7 j (Finset.mem_range.1 hj).le) (norm_nonneg _))).trans_eq ?_)
      simp
    have h11 := norm_sub_le (ρ g ^ ⌊q⌋₊ - 1)
      (∑ j ∈ Finset.range ⌊q⌋₊, (ρ g ^ j - 1) * (ρ g - 1))
    rw [← h9, norm_smul, Real.norm_of_nonneg (by linarith)] at h11
    linarith [h7 _ le_rfl]
  have h9 : q / 2 * ‖ρ g - 1‖ ≤ 1 :=
    (mul_le_mul_of_nonneg_right (by linarith) (norm_nonneg _)).trans h8
  have h10 : q / 2 * (4 / r * L g) = 1 := by
    rw [hq]
    field_simp
    norm_num
  exact le_of_mul_le_mul_left (h9.trans h10.ge) (by linarith)

variable [CompleteSpace A]

omit [IsTopologicalGroup G] [T2Space G] in
theorem exists_diff (hρ : Continuous ρ) (X : Lie D) : ∃ B : A, ∀ t : ℝ, ρ (X t) = exp (t • B) :=
  one_parameter_exp (fun t ↦ ρ (X t)) (hρ.comp X.continuous)
    (by rw [OneParam.map_zero X, map_one]) fun s t ↦ by rw [OneParam.map_add X, map_mul]

/-- The differential of a representation. -/
noncomputable def diff (hρ : Continuous ρ) (X : Lie D) : A := (exists_diff hρ X).choose

omit [IsTopologicalGroup G] [T2Space G] in
theorem rep_eq (hρ : Continuous ρ) (X : Lie D) (t : ℝ) : ρ (X t) = exp (t • diff hρ X) :=
  (exists_diff hρ X).choose_spec t

omit [IsTopologicalGroup G] [T2Space G] in
theorem hasDerivAt_rep (hρ : Continuous ρ) (X : Lie D) :
    HasDerivAt (fun t ↦ ρ (X t)) (diff hρ X) 0 := by
  have h := hasDerivAt_exp_smul_const (𝕂 := ℝ) (diff hρ X) (0 : ℝ)
  rw [zero_smul, exp_zero, one_mul] at h
  exact h.congr_of_eventuallyEq (Eventually.of_forall fun t ↦ rep_eq hρ X t)

omit [IsTopologicalGroup G] [T2Space G] in
theorem diff_eq (hρ : Continuous ρ) {X : Lie D} {B : A}
    (h : HasDerivAt (fun t ↦ ρ (X t)) B 0) : diff hρ X = B := (hasDerivAt_rep hρ X).unique h

theorem diff_add (hρ : Continuous ρ) (X Y : Lie D) :
    diff hρ (X + Y) = diff hρ X + diff hρ Y := by
  obtain ⟨c, r, hc, hr, h⟩ := rep_lipschitz (L := L) hρ
  have h1 := (hasDerivAt_rep hρ X).mul (hasDerivAt_rep hρ Y)
  rw [OneParam.map_zero X, OneParam.map_zero Y, map_one, mul_one, one_mul] at h1
  have h2 := ((hasDerivAt_rep hρ (X + Y)).sub h1).hasDerivWithinAt (s := Ioi 0)
  have h3 : HasDerivWithinAt ((fun t ↦ ρ ((X + Y) t)) -
      ((fun t ↦ ρ (X t)) * fun t ↦ ρ (Y t))) 0 (Ioi 0) 0 := by
    rw [hasDerivWithinAt_iff_tendsto_slope' self_notMem_Ioi]
    have hb : ∀ᶠ s in 𝓝[>] (0 : ℝ), ‖ρ (X s * Y s)‖ < ‖(1 : A)‖ + 1 := by
      have h4 : Continuous fun s ↦ ‖ρ (X s * Y s)‖ :=
        (hρ.comp (X.continuous.mul Y.continuous)).norm
      refine nhdsWithin_le_nhds (h4.continuousAt.eventually (gt_mem_nhds ?_))
      dsimp only
      rw [OneParam.map_zero X, OneParam.map_zero Y, mul_one, map_one]
      linarith
    set M := ‖(1 : A)‖ + 1
    have hM : 0 < M := by positivity
    rw [Metric.tendsto_nhds]
    intro ε hε
    filter_upwards [hb, add_near X Y (ε / 2 / (c * M)) (by positivity), eventually_pos,
      add_near X Y 1 one_pos, eventually_small 1 hr] with s hs h5 h6 h7 h8
    have h9 := h _ (h7.trans h8)
    have h0 : ρ ((X + Y) s) = ρ ((X + Y) s * (X s * Y s)⁻¹) * ρ (X s * Y s) := by
      rw [← map_mul, inv_mul_cancel_right]
    have he : ρ ((X + Y) s) - ρ (X s) * ρ (Y s) =
        (ρ ((X + Y) s * (X s * Y s)⁻¹) - 1) * ρ (X s * Y s) := by
      rw [sub_mul, one_mul, ← h0, map_mul ρ (X s)]
    have h10 : ‖ρ ((X + Y) s) - ρ (X s) * ρ (Y s)‖ ≤ ε / 2 * s := by
      rw [he]
      refine (norm_mul_le _ _).trans ?_
      calc _ ≤ c * (ε / 2 / (c * M) * s) * M :=
            mul_le_mul (h9.trans (by gcongr)) hs.le (norm_nonneg _) (by positivity)
        _ = _ := by field_simp
    have h11 : (X + Y) 0 = 1 := OneParam.map_zero _
    have h12 : X 0 = 1 := OneParam.map_zero _
    have h13 : Y 0 = 1 := OneParam.map_zero _
    rw [dist_zero_right, slope_def_module]
    simp only [Pi.sub_apply, Pi.mul_apply, h11, h12, h13, map_one, mul_one, sub_self, sub_zero]
    rw [norm_smul, norm_inv, Real.norm_of_nonneg h6.le, inv_mul_lt_iff₀ h6]
    nlinarith
  exact sub_eq_zero.1 ((uniqueDiffWithinAt_Ioi (0 : ℝ)).eq_deriv _ h2 h3)

omit [IsTopologicalGroup G] [T2Space G] in
theorem diff_smul (hρ : Continuous ρ) (c : ℝ) (X : Lie D) :
    diff hρ (c • X) = c • diff hρ X := by
  refine diff_eq hρ ?_
  have h1 : HasDerivAt (fun t : ℝ ↦ c * t) c 0 := by simpa using (hasDerivAt_id (0 : ℝ)).const_mul c
  have h2 : HasDerivAt (fun t ↦ ρ (X t)) (diff hρ X) (c * 0) := by
    rw [mul_zero]
    exact hasDerivAt_rep hρ X
  exact h2.scomp 0 h1

/-- The differential as a continuous linear map. -/
noncomputable def diffL (hρ : Continuous ρ) : Lie D →L[ℝ] A := LinearMap.toContinuousLinearMap
  { toFun := diff hρ, map_add' := diff_add hρ, map_smul' := diff_smul hρ }

theorem diffL_apply (hρ : Continuous ρ) (X : Lie D) : diffL hρ X = diff hρ X := rfl

theorem diff_Ad (hρ : Continuous ρ) (g : G) (X : Lie D) :
    diff hρ (Ad D g X) = ρ g * diff hρ X * ρ g⁻¹ := by
  refine diff_eq hρ ?_
  have h := ((hasDerivAt_rep hρ X).const_mul (ρ g)).mul_const (ρ g⁻¹)
  refine h.congr_of_eventuallyEq (Eventually.of_forall fun t ↦ ?_)
  change ρ (g * X t * g⁻¹) = ρ g * ρ (X t) * ρ g⁻¹
  rw [map_mul, map_mul]

end Rep

noncomputable instance : Bracket (Lie D) (Lie D) := ⟨fun X Y ↦ diff continuous_Ad X Y⟩

theorem bracket_eq (X Y : Lie D) : ⁅X, Y⁆ = diff continuous_Ad X Y := rfl

theorem hasDerivAt_Ad (X Y : Lie D) : HasDerivAt (fun t ↦ Ad D (X t) Y) ⁅X, Y⁆ 0 :=
  (ContinuousLinearMap.apply ℝ (Lie D) Y).hasFDerivAt.comp_hasDerivAt 0
    (hasDerivAt_rep continuous_Ad X)

/-- The differential of a representation respects the bracket. -/
theorem diff_bracket {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A] {ρ : G →* A}
    (hρ : Continuous ρ) (X Y : Lie D) :
    diff hρ ⁅X, Y⁆ = diff hρ X * diff hρ Y - diff hρ Y * diff hρ X := by
  have h1 := (diffL hρ).hasFDerivAt.comp_hasDerivAt 0 (hasDerivAt_Ad X Y)
  have h2 : HasDerivAt (fun t : ℝ ↦ ρ (X (-t))) (-diff hρ X) 0 := by
    have h3 : HasDerivAt (fun t ↦ ρ (X t)) (diff hρ X) (-0) := by
      rw [neg_zero]
      exact hasDerivAt_rep hρ X
    have h5 := h3.scomp 0 (hasDerivAt_neg (0 : ℝ))
    rw [neg_smul, one_smul] at h5
    exact h5
  have h4 := ((hasDerivAt_rep hρ X).mul_const (diff hρ Y)).mul h2
  rw [neg_zero, OneParam.map_zero X, map_one, one_mul, mul_one] at h4
  have h5 := h4.congr_of_eventuallyEq (f₁ := fun t ↦ diffL hρ (Ad D (X t) Y))
    (Eventually.of_forall fun t ↦ by
      change diff hρ (Ad D (X t) Y) = ρ (X t) * diff hρ Y * ρ (X (-t))
      rw [diff_Ad, OneParam.map_neg X])
  have h6 := h1.unique h5
  change diff hρ ⁅X, Y⁆ = _ at h6
  rw [h6, mul_neg, sub_eq_add_neg]

noncomputable instance : LieRing (Lie D) where
  add_lie X Y Z := by
    rw [bracket_eq, diff_add]
    rfl
  lie_add X Y Z := by
    rw [bracket_eq, map_add]
    rfl
  lie_self X := by
    have h1 := hasDerivAt_Ad X X
    have h2 : (fun t ↦ Ad D (X t) X) = fun _ ↦ X := funext fun t ↦ OneParam.ext' fun s ↦ by
      change X t * X s * (X t)⁻¹ = X s
      rw [← OneParam.map_add X, add_comm, OneParam.map_add X, mul_inv_cancel_right]
    rw [h2] at h1
    exact h1.unique (hasDerivAt_const 0 X)
  leibniz_lie X Y Z := by
    have h := congrArg (fun B : Lie D →L[ℝ] Lie D ↦ B Z) (diff_bracket continuous_Ad X Y)
    change ⁅⁅X, Y⁆, Z⁆ = ⁅X, ⁅Y, Z⁆⁆ - ⁅Y, ⁅X, Z⁆⁆ at h
    rw [h, sub_add_cancel]

noncomputable instance : LieAlgebra ℝ (Lie D) where
  lie_smul c X Y := by
    rw [bracket_eq, map_smul]
    rfl

section Map

variable {G' : Type} [Group G'] [TopologicalSpace G'] [IsTopologicalGroup G'] [T2Space G']
  {L' : EscapeLength G'} {D' : Flat.Control L'} {f : G →* G'}

omit [IsTopologicalGroup G] [T2Space G] [IsTopologicalGroup G'] [T2Space G'] in
theorem hom_lipschitz (D' : Flat.Control L') (hf : Continuous f) :
    ∃ c r : ℝ, 0 < c ∧ 0 < r ∧ ∀ g, L g ≤ r → L' (f g) ≤ c * L g := by
  have h1 : ∀ᶠ x in 𝓝 (1 : G), L' (f x) < D'.r := by
    refine (L'.continuous.comp hf).continuousAt.eventually (gt_mem_nhds ?_)
    simp only [comp_apply, map_one, L'.one]
    exact D'.rpos
  obtain ⟨r, hr, h1⟩ := L.small _ h1
  refine ⟨4 / r, r / 2, by positivity, by positivity, fun g hg ↦ ?_⟩
  by_cases hg1 : g = 1
  · simp [hg1, L.one, L'.one]
  have h2 := L.pos g hg1
  set q := r / 2 / L g with hq
  have h3 : 1 ≤ q := (one_le_div h2).2 hg
  have h4 := Nat.floor_le (show 0 ≤ q by linarith)
  have h5 := Nat.lt_floor_add_one q
  have h6 : (1 : ℝ) ≤ ⌊q⌋₊ := by exact_mod_cast (Nat.one_le_floor_iff _).2 h3
  have h8 : (⌊q⌋₊ : ℝ) * L' (f g) ≤ 1 := by
    refine D'.escape _ _ fun j hj ↦ ?_
    rw [← map_pow]
    refine (h1 _ ((length_pow L.one L.mul g j).trans_lt ?_)).le
    have h8 : (j : ℝ) ≤ q := (Nat.cast_le.2 hj).trans h4
    have h9 : j * L g ≤ r / 2 := (le_div_iff₀ h2).1 h8
    linarith
  have h9 : q / 2 * L' (f g) ≤ 1 :=
    (mul_le_mul_of_nonneg_right (by linarith) (L'.nonneg _)).trans h8
  have h10 : q / 2 * (4 / r * L g) = 1 := by
    rw [hq]
    field_simp
    norm_num
  exact le_of_mul_le_mul_left (h9.trans h10.ge) (by linarith)

/-- The image of a one-parameter subgroup under a homomorphism. -/
def mapFun (D' : Flat.Control L') (hf : Continuous f) (X : Lie D) : Lie D' :=
  ⟨fun s ↦ f (X s), hf.comp X.continuous, fun s t ↦ by rw [OneParam.map_add X, map_mul]⟩

theorem mapFun_add (hf : Continuous f) (X Y : Lie D) :
    mapFun D' hf (X + Y) = mapFun D' hf X + mapFun D' hf Y := by
  obtain ⟨c, r, hc, hr, h⟩ := hom_lipschitz (L := L) D' hf
  refine near_ext (Near.trans ?_ (add_near _ _).symm)
  intro ε hε
  filter_upwards [add_near X Y (ε / c) (by positivity), add_near X Y 1 one_pos,
    eventually_small 1 hr] with s h1 h2 h3
  have h4 := h _ (h2.trans h3)
  rw [map_mul, map_inv, map_mul] at h4
  refine h4.trans ((mul_le_mul_of_nonneg_left h1 hc.le).trans_eq ?_)
  field_simp

/-- The homomorphism of Lie algebras of a homomorphism of groups. -/
noncomputable def map (D : Flat.Control L) (D' : Flat.Control L') (hf : Continuous f) :
    Lie D →ₗ⁅ℝ⁆ Lie D' where
  toFun := mapFun D' hf
  map_add' := mapFun_add hf
  map_smul' _ _ := rfl
  map_lie' {X Y} := by
    let F : Lie D →L[ℝ] Lie D' := LinearMap.toContinuousLinearMap
      { toFun := mapFun D' hf, map_add' := mapFun_add hf, map_smul' := fun _ _ ↦ rfl }
    have h1 := F.hasFDerivAt.comp_hasDerivAt 0 (hasDerivAt_Ad X Y)
    have h2 := (hasDerivAt_Ad (mapFun D' hf X) (mapFun D' hf Y)).congr_of_eventuallyEq
      (f₁ := fun t ↦ F (Ad D (X t) Y)) (Eventually.of_forall fun t ↦ OneParam.ext' fun s ↦ by
        change f (X t * Y s * (X t)⁻¹) = f (X t) * f (Y s) * (f (X t))⁻¹
        rw [map_mul, map_mul, map_inv])
    exact h1.unique h2

theorem map_apply (hf : Continuous f) (X : Lie D) (s : ℝ) : map D D' hf X s = f (X s) := rfl

end Map

end Lie

end TopologyByExample.OpenProblems.Resolved.LieGroups
