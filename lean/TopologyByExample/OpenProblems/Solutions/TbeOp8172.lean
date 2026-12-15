/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.Theorems.ArcConnectedness

/-!
# An arc connected homogeneous space that is not locally path connected (TBE-OP-8172)

The witness is the image of the real line in the product `∏ₙ ℝ/ℤ` under
`t ↦ (t / 2 ^ n)ₙ`, the path component of the identity in the dyadic solenoid. It is a subgroup,
hence homogeneous, and the parametrization is a continuous injection, so segments of the line give
arcs. Near the identity, the principal value of the first coordinate is a continuous real
parameter `s`; along a path, each coordinate minus `s / 2 ^ n` takes values in a countable set and
so is constant. The points `φ (2 ^ k)` converge to the identity, but are not joined to it by a path
on which the first coordinate avoids `1/2`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8172

/-- The dyadic solenoid parametrization `t ↦ (t / 2 ^ n)ₙ` of the real line. -/
noncomputable def solenoidParam : ℝ →+ (ℕ → AddCircle (1 : ℝ)) where
  toFun t := fun n ↦ ((t / 2 ^ n : ℝ) : AddCircle (1 : ℝ))
  map_zero' := by ext n; simp
  map_add' a b := by ext n; simp [add_div]

/-- The path component of the identity of the dyadic solenoid, as a subgroup of the product. -/
abbrev SolenoidLine : Type := solenoidParam.range

/-- The coordinates of the solenoid parametrization. -/
lemma solenoidParam_apply (t : ℝ) (n : ℕ) :
    solenoidParam t n = ((t / 2 ^ n : ℝ) : AddCircle (1 : ℝ)) := rfl

/-- The solenoid parametrization is continuous. -/
lemma continuous_solenoidParam : Continuous solenoidParam :=
  continuous_pi fun _ ↦ (AddCircle.continuous_mk' 1).comp (continuous_id.div_const _)

/-- The solenoid parametrization is injective. -/
lemma injective_solenoidParam : Function.Injective solenoidParam := by
  rw [injective_iff_map_eq_zero]
  intro t ht
  obtain ⟨n, hn⟩ := pow_unbounded_of_one_lt |t| (by norm_num : (1 : ℝ) < 2)
  have h := congrFun ht n
  rw [solenoidParam_apply, Pi.zero_apply, AddCircle.coe_eq_zero_iff] at h
  obtain ⟨z, hz⟩ := h
  have h2 : (0 : ℝ) < 2 ^ n := by positivity
  have ht' : t = z * 2 ^ n := by
    rw [zsmul_eq_mul, mul_one] at hz
    field_simp at hz
    linarith
  have hz1 : |(z : ℝ)| < 1 := by
    rw [ht', abs_mul, abs_of_pos h2] at hn
    nlinarith [abs_nonneg (z : ℝ)]
  have hz0 : z = 0 := by
    have : |z| < 1 := by exact_mod_cast hz1
    obtain ⟨h1, h2⟩ := abs_lt.1 this
    omega
  simp [ht', hz0]

/-- The point of the solenoid line with parameter `t`. -/
noncomputable def pt (t : ℝ) : SolenoidLine := ⟨solenoidParam t, t, rfl⟩

/-- The parametrization of the solenoid line is continuous. -/
lemma continuous_pt : Continuous pt := continuous_solenoidParam.subtype_mk _

/-- The parameter `0` gives the identity. -/
lemma pt_zero : pt 0 = 0 := Subtype.ext (map_zero solenoidParam)

/-- The points with parameter `2 ^ k` converge to the identity. -/
lemma tendsto_pt_two_pow : Tendsto (fun k : ℕ ↦ pt (2 ^ k)) atTop (𝓝 0) := by
  rw [tendsto_subtype_rng, tendsto_pi_nhds]
  intro n
  refine tendsto_const_nhds.congr' ?_
  filter_upwards [eventually_ge_atTop n] with k hk
  change (0 : AddCircle (1 : ℝ)) = solenoidParam (2 ^ k) n
  have hpow : (2 : ℝ) ^ k / 2 ^ n = 2 ^ (k - n) := by
    rw [pow_sub₀ _ two_ne_zero hk, div_eq_mul_inv]
  rw [solenoidParam_apply, hpow]
  have : ((2 : ℝ) ^ (k - n)) = ((2 ^ (k - n) : ℕ) : ℝ) := by push_cast; rfl
  rw [this, ← nsmul_one, AddCircle.coe_nsmul, AddCircle.coe_period, smul_zero]

/-- Distinct points of the solenoid line are joined by injective paths: segments of the line. -/
theorem injectivelyPathConnectedSpace : InjectivelyPathConnectedSpace SolenoidLine := by
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨a, ha⟩ := x.property
  obtain ⟨b, hb⟩ := y.property
  have hab : a ≠ b := by
    rintro rfl
    exact hxy (Subtype.ext (ha.symm.trans hb))
  let γ : Path x y :=
    { toFun := fun τ ↦ pt (a + (τ : ℝ) * (b - a))
      continuous_toFun := continuous_pt.comp (continuous_const.add
        (continuous_subtypeVal.mul continuous_const))
      source' := Subtype.ext (by simp [pt, ha])
      target' := Subtype.ext (by simp [pt, hb]) }
  refine ⟨γ, fun s t hst ↦ ?_⟩
  have h1 : a + (s : ℝ) * (b - a) = a + (t : ℝ) * (b - a) :=
    injective_solenoidParam (congrArg Subtype.val hst)
  have h2 : (b - a) ≠ 0 := sub_ne_zero.2 hab.symm
  exact Subtype.ext (mul_right_cancel₀ h2 (add_left_cancel h1))

/-- The solenoid line is arc connected: it is Hausdorff, so its injective paths are arcs. -/
theorem arcConnectedSpace : ArcConnectedSpace SolenoidLine :=
  haveI := injectivelyPathConnectedSpace
  .of_injectivelyPathConnectedSpace

/-- The solenoid line is homogeneous, being a topological group. -/
theorem homogeneousSpace : HomogeneousSpace SolenoidLine :=
  ⟨fun x y ↦ ⟨Homeomorph.addLeft (y - x), by simp⟩⟩

/-- A real number of the form `j / 2 ^ m - r`, with `j` and `r` integers, is not `±1 / 2 ^ (m+1)`.
-/
lemma abs_ne_of_int (m : ℕ) (j r : ℤ) :
    |(j : ℝ) / 2 ^ m - r| ≠ 1 / 2 ^ (m + 1) := by
  intro h
  have h2 : (0 : ℝ) < 2 ^ m := by positivity
  have hx : (j : ℝ) / 2 ^ m - r = ((j - r * 2 ^ m : ℤ) : ℝ) / 2 ^ m := by
    push_cast; field_simp
  rw [hx, abs_div, abs_of_pos h2, pow_succ] at h
  have h3 : |((j - r * 2 ^ m : ℤ) : ℝ)| * 2 = 1 := by
    field_simp at h; linarith
  have h4 : |(j - r * 2 ^ m : ℤ)| * 2 = 1 := by exact_mod_cast h3
  omega

/-- The solenoid line is not locally path connected. -/
theorem not_locPathConnectedSpace : ¬ LocallyPathConnectedSpace SolenoidLine := by
  intro hlpc
  let c0 : SolenoidLine → AddCircle (1 : ℝ) := fun x ↦ (x : ℕ → AddCircle (1 : ℝ)) 0
  have hc0 : Continuous c0 := (continuous_apply 0).comp continuous_subtypeVal
  let a : AddCircle (1 : ℝ) := ((-1 / 2 : ℝ) : AddCircle (1 : ℝ))
  let U : Set SolenoidLine := {x | c0 x ≠ a}
  have hU : IsOpen U := isOpen_ne_fun hc0 continuous_const
  have ha0 : (0 : AddCircle (1 : ℝ)) ≠ a := by
    intro h
    have := AddCircle.injOn_coe_Ico (p := (1 : ℝ)) (-1 / 2)
      (show (0 : ℝ) ∈ Ico (-1 / 2) (-1 / 2 + 1) by norm_num)
      (show (-1 / 2 : ℝ) ∈ Ico (-1 / 2) (-1 / 2 + 1) by norm_num) (by simpa [a] using h)
    norm_num at this
  have h0U : (0 : SolenoidLine) ∈ U := ha0
  obtain ⟨V, ⟨hV, hVpc⟩, hVU⟩ :=
    (path_connected_basis (0 : SolenoidLine)).mem_iff.1 (hU.mem_nhds h0U)
  obtain ⟨k, hk⟩ := (tendsto_pt_two_pow.eventually (mem_of_superset hV subset_rfl)).exists
  have hJ := hVpc.joinedIn 0 (mem_of_mem_nhds hV) _ hk
  let γ := hJ.somePath
  have hγU : ∀ τ, γ τ ∈ U := fun τ ↦ hVU (hJ.somePath_mem τ)
  -- the continuous principal parameter along `γ`
  let L : AddCircle (1 : ℝ) → ℝ := fun z ↦ (AddCircle.equivIco 1 (-1 / 2) z : ℝ)
  have hL : ∀ z, z ≠ a → ContinuousAt L z := fun z hz ↦
    continuous_subtypeVal.continuousAt.comp
      (AddCircle.continuousAt_equivIco (p := (1 : ℝ)) (-1 / 2) hz)
  have hLcoe : ∀ z, ((L z : ℝ) : AddCircle (1 : ℝ)) = z := fun z ↦ AddCircle.coe_equivIco
  have hL0 : L 0 = 0 := by
    have h := AddCircle.equivIco_coe_eq (p := (1 : ℝ)) (a := -1 / 2) (x := 0)
      ⟨by norm_num, by norm_num⟩
    rw [AddCircle.coe_zero] at h
    simp only [L, h]
  let s : unitInterval → ℝ := fun τ ↦ L (c0 (γ τ))
  have hs : Continuous s := continuous_iff_continuousAt.2 fun τ ↦
    (hL _ (hγU τ)).comp (f := fun τ ↦ c0 (γ τ)) (hc0.comp γ.continuous).continuousAt
  let m : ℕ := k + 1
  let d : unitInterval → AddCircle (1 : ℝ) := fun τ ↦
    (γ τ : ℕ → AddCircle (1 : ℝ)) m - ((s τ / 2 ^ m : ℝ) : AddCircle (1 : ℝ))
  have hd : Continuous d :=
    ((continuous_apply m).comp (continuous_subtypeVal.comp γ.continuous)).sub
      ((AddCircle.continuous_mk' 1).comp (hs.div_const _))
  -- `d` takes values `↑(j / 2 ^ m)` with `j` an integer
  have hdval : ∀ τ, ∃ j : ℤ, d τ = (((j : ℝ) / 2 ^ m : ℝ) : AddCircle (1 : ℝ)) := by
    intro τ
    obtain ⟨t, ht⟩ := (γ τ).property
    have hc : c0 (γ τ) = ((t : ℝ) : AddCircle (1 : ℝ)) := by
      simp [c0, ← ht, solenoidParam_apply]
    have hst : ((t - s τ : ℝ) : AddCircle (1 : ℝ)) = 0 := by
      rw [AddCircle.coe_sub, ← hc]
      simp only [s]
      rw [hLcoe, sub_self]
    obtain ⟨j, hj⟩ := (AddCircle.coe_eq_zero_iff (1 : ℝ)).1 hst
    refine ⟨j, ?_⟩
    simp only [d, ← ht, solenoidParam_apply]
    rw [← AddCircle.coe_sub, ← sub_div]
    congr 2
    rw [zsmul_eq_mul, mul_one] at hj
    rw [hj]
  have hd0 : d 0 = 0 := by
    have hs0 : s 0 = 0 := by
      simp only [s, Path.source]
      simp only [c0, ZeroMemClass.coe_zero, Pi.zero_apply]
      exact hL0
    simp [d, hs0, Path.source]
  have hd1 : d 1 = (((1 : ℝ) / 2 : ℝ) : AddCircle (1 : ℝ)) := by
    have hc1 : c0 (pt (2 ^ k)) = 0 := by
      simp only [c0, pt, solenoidParam_apply, pow_zero, div_one]
      have : ((2 : ℝ) ^ k) = ((2 ^ k : ℕ) : ℝ) := by push_cast; rfl
      rw [this, ← nsmul_one, AddCircle.coe_nsmul, AddCircle.coe_period, smul_zero]
    have hs1 : s 1 = 0 := by
      simp only [s, Path.target]
      rw [hc1]
      exact hL0
    simp only [d, Path.target, hs1, zero_div, AddCircle.coe_zero, sub_zero]
    simp only [pt, solenoidParam_apply, m]
    congr 1
    rw [pow_succ]
    field_simp
  -- the norm of `d` is continuous, starts at `0` and ends at `1 / 2`
  let e : unitInterval → ℝ := fun τ ↦ ‖d τ‖
  have he : Continuous e := continuous_norm.comp hd
  have he0 : e 0 = 0 := by simp [e, hd0]
  have he1 : e 1 = 1 / 2 := by
    simp only [e, hd1]
    rw [AddCircle.norm_coe_eq_abs_iff (p := (1 : ℝ)) one_ne_zero |>.2]
    · norm_num
    · rw [abs_of_pos (by norm_num : (0 : ℝ) < 1 / 2), abs_one]
  obtain ⟨τ, hτ⟩ := intermediate_value_univ 0 1 he
    (show (1 : ℝ) / 2 ^ (m + 1) ∈ Icc (e 0) (e 1) by
      rw [he0, he1]
      refine ⟨by positivity, ?_⟩
      rw [div_le_div_iff_of_pos_left one_pos (by positivity) (by norm_num)]
      calc (2 : ℝ) = 2 ^ 1 := (pow_one 2).symm
        _ ≤ 2 ^ (m + 1) := pow_le_pow_right₀ (by norm_num) (by omega))
  obtain ⟨j, hj⟩ := hdval τ
  simp only [e, hj, AddCircle.norm_eq, inv_one, one_mul, mul_one] at hτ
  exact abs_ne_of_int m j (round ((j : ℝ) / 2 ^ m)) hτ

/-- TBE-OP-8172: the path component of the identity in the dyadic solenoid is arc connected and
homogeneous, but not locally path connected. -/
theorem curated100Frontier8172 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8172 :=
  ⟨SolenoidLine, inferInstance, arcConnectedSpace, homogeneousSpace,
    not_locPathConnectedSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp8172
