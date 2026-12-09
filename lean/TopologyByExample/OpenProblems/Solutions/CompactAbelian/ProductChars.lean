/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.Algebra.ContinuousMonoidHom
public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
public import Mathlib.Topology.Homotopy.Lifting
public import Mathlib.Analysis.Convex.Contractible
public import Mathlib.Topology.Instances.RealVectorSpace
public import Mathlib.Topology.Algebra.Module.LocallyConvex
public import Mathlib.Topology.Algebra.Group.Basic

/-!
# Continuous characters of the circle and of products

* `exists_zpow_of_circle_char`: every continuous homomorphism `Circle → Circle` is `z ↦ z ^ n`
  for an integer `n`. The composite with `Circle.exp` is lifted along the covering map
  `Circle.exp : ℝ → Circle`; the lift is additive by uniqueness of lifts, hence linear, and the
  slope is an integer because `Circle.exp (2 * π) = 1`.
* `circleRoots p`: the subgroup of `p`-th roots of unity in the circle; every homomorphism from
  it to the circle is again a power map (`exists_zpow_of_circleRoots_hom`).
* `exists_finset_char_pi`: a continuous character of a product `A → H` depends on finitely many
  coordinates: it is the product of its restrictions to finitely many coordinate copies of `H`.
  Indeed, continuity at `1` gives a finite set `F` of coordinates such that the subgroup of
  points equal to `1` on `F` maps into the open arc of half-width `π / 2` around `1`, hence to
  `1` (`Circle.eq_one_of_forall_pow_mem_centeredArc_pi_div_two`).
* `exists_finset_zpow_char_pi`: if every continuous character of `H` is a power of a fixed one
  `ι`, then every continuous character of `A → H` has the form `x ↦ ∏ a ∈ F, ι (x a) ^ n a`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.CompactAbelian

open Real Set

/-! ### Characters of the circle -/

/-- A continuous homomorphism `ℝ → Circle`, viewed through `Circle.exp`, has a continuous
additive lift: it is `t ↦ Circle.exp (c * t)` for a real number `c`. -/
theorem exists_mul_of_continuous_hom_exp (φ : ℝ → Circle) (hφ : Continuous φ)
    (hadd : ∀ s t, φ (s + t) = φ s * φ t) :
    ∃ c : ℝ, ∀ t, φ t = Circle.exp (c * t) := by
  have h0 : φ 0 = 1 := by
    have := hadd 0 0
    rw [add_zero] at this
    exact left_eq_mul.mp this |>.symm ▸ rfl
  obtain ⟨L, ⟨hL0, hL⟩, huniq⟩ := Circle.isCoveringMap_exp.existsUnique_continuousMap_lifts
    ⟨φ, hφ⟩ 0 0 (by simp [h0])
  have hLt : ∀ t, Circle.exp (L t) = φ t := fun t => congrFun hL t
  have hLadd : ∀ s t, L (s + t) = L s + L t := by
    intro s t
    let L' : C(ℝ, ℝ) := ⟨fun t => L (s + t) - L s, by fun_prop⟩
    have hL' : L' = L := huniq L' ⟨by simp [L'], by
      funext t
      simp only [Function.comp_apply, ContinuousMap.coe_mk, L', Circle.exp_sub, hLt, hadd]
      simp⟩
    have := congrArg (fun F : C(ℝ, ℝ) => F t) hL'
    simp only [ContinuousMap.coe_mk, L'] at this
    linarith
  let Lh : ℝ →+ ℝ := ⟨⟨L, hL0⟩, hLadd⟩
  refine ⟨L 1, fun t => ?_⟩
  have : L t = t * L 1 := by
    have := map_real_smul Lh L.continuous t 1
    simpa [Lh] using this
  rw [← hLt, this, mul_comm]

/-- Every continuous homomorphism from the circle to itself is a power map. -/
theorem exists_zpow_of_circle_char (ψ : ContinuousMonoidHom Circle Circle) :
    ∃ n : ℤ, ∀ z, ψ z = z ^ n := by
  obtain ⟨c, hc⟩ := exists_mul_of_continuous_hom_exp (fun t => ψ (Circle.exp t))
    (by fun_prop) (fun s t => by simp [Circle.exp_add])
  have h2π : Circle.exp (c * (2 * π)) = 1 := by
    rw [← hc]
    simp
  obtain ⟨n, hn⟩ := Circle.exp_eq_one.mp h2π
  have hcn : c = n := by
    have hπ : (2 * π) ≠ 0 := by positivity
    exact mul_right_cancel₀ hπ hn
  refine ⟨n, fun z => ?_⟩
  obtain ⟨t, rfl⟩ := Circle.exp_surjective z
  rw [hc, hcn, ← Circle.exp_zsmul, zsmul_eq_mul]

/-! ### Roots of unity in the circle -/

/-- The subgroup of `p`-th roots of unity in the circle. -/
noncomputable def circleRoots (p : ℕ) : Subgroup Circle :=
  (powMonoidHom p : Circle →* Circle).ker

/-- Membership in `circleRoots p`. -/
theorem mem_circleRoots {p : ℕ} {z : Circle} : z ∈ circleRoots p ↔ z ^ p = 1 :=
  Iff.rfl

/-- The `p`-th roots of unity form a closed subset of the circle. -/
theorem isClosed_circleRoots (p : ℕ) : IsClosed (circleRoots p : Set Circle) :=
  isClosed_eq (continuous_pow p) continuous_const

/-- The `p`-th roots of unity form a compact group. -/
instance (p : ℕ) : CompactSpace (circleRoots p) :=
  isCompact_iff_compactSpace.mp (isClosed_circleRoots p).isCompact

/-- The standard generator `Circle.exp (2 * π / p)` of the `p`-th roots of unity. -/
noncomputable def circleRootGen (p : ℕ) : Circle :=
  Circle.exp (2 * π / p)

/-- `circleRootGen p` is a `p`-th root of unity. -/
theorem circleRootGen_mem {p : ℕ} (hp : p ≠ 0) : circleRootGen p ∈ circleRoots p := by
  rw [mem_circleRoots, circleRootGen, ← Circle.exp_nsmul, nsmul_eq_mul]
  rw [mul_div_cancel₀ _ (by exact_mod_cast hp)]
  exact Circle.exp_two_pi

/-- Every `p`-th root of unity in the circle is a power of `circleRootGen p`. -/
theorem exists_eq_circleRootGen_zpow {p : ℕ} (hp : p ≠ 0) {z : Circle} (hz : z ^ p = 1) :
    ∃ m : ℤ, z = circleRootGen p ^ m := by
  obtain ⟨t, rfl⟩ := Circle.exp_surjective z
  rw [← Circle.exp_nsmul, nsmul_eq_mul] at hz
  obtain ⟨m, hm⟩ := Circle.exp_eq_one.mp hz
  refine ⟨m, ?_⟩
  rw [circleRootGen, ← Circle.exp_zsmul, zsmul_eq_mul]
  congr 1
  have hp' : (p : ℝ) ≠ 0 := by exact_mod_cast hp
  field_simp
  linarith

/-- Every homomorphism from the `p`-th roots of unity to the circle is a power map. -/
theorem exists_zpow_of_circleRoots_hom {p : ℕ} (hp : p ≠ 0) (ψ : circleRoots p →* Circle) :
    ∃ n : ℤ, ∀ z, ψ z = (z : Circle) ^ n := by
  let ζ : circleRoots p := ⟨circleRootGen p, circleRootGen_mem hp⟩
  have hζ : ψ ζ ^ p = 1 := by
    rw [← map_pow]
    have : ζ ^ p = 1 := Subtype.ext (circleRootGen_mem hp)
    rw [this, map_one]
  obtain ⟨k, hk⟩ := exists_eq_circleRootGen_zpow hp hζ
  refine ⟨k, fun z => ?_⟩
  obtain ⟨m, hm⟩ := exists_eq_circleRootGen_zpow hp (mem_circleRoots.mp z.property)
  have hz : z = ζ ^ m := Subtype.ext (by simpa [ζ] using hm)
  rw [hz, map_zpow, hk, Subgroup.coe_zpow, ← zpow_mul, ← zpow_mul, mul_comm]

/-! ### Characters of products -/

/-- The arc of half-width `π / 2` around `1` contains `1`. -/
theorem one_mem_centeredArc_half : (1 : Circle) ∈ Circle.centeredArc (π / 2) :=
  ⟨0, by simp [pi_pos], Circle.exp_zero⟩

/-- A continuous character of a product `A → H` is the product of its restrictions to finitely
many coordinates. -/
theorem exists_finset_char_pi {A H : Type*} [DecidableEq A] [CommGroup H] [TopologicalSpace H]
    (ψ : ContinuousMonoidHom (A → H) Circle) :
    ∃ F : Finset A, ∀ x : A → H, ψ x = ∏ a ∈ F, ψ (Pi.mulSingle a (x a)) := by
  have hopen : IsOpen (ψ ⁻¹' Circle.centeredArc (π / 2)) :=
    (Circle.isOpen_centeredArc (π / 2)).preimage ψ.continuous
  obtain ⟨F, u, hu, hsub⟩ := isOpen_pi_iff.mp hopen 1 (by simpa using one_mem_centeredArc_half)
  have hker : ∀ y : A → H, (∀ a ∈ F, y a = 1) → ψ y = 1 := by
    intro y hy
    apply Circle.eq_one_of_forall_pow_mem_centeredArc_pi_div_two
    intro k _
    rw [← map_pow]
    apply hsub
    intro a ha
    simp only [Pi.pow_apply, hy a ha, one_pow]
    exact (hu a ha).2
  refine ⟨F, fun x => ?_⟩
  set P := ∏ a ∈ F, Pi.mulSingle a (x a) with hP
  have hy : ∀ a ∈ F, (P⁻¹ * x) a = 1 := by
    intro a ha
    simp [hP, Finset.prod_apply, Pi.mulSingle_apply, ha]
  have : x = P * (P⁻¹ * x) := by group
  rw [this, map_mul, hker _ hy, mul_one, hP, map_prod]
  refine Finset.prod_congr rfl fun a ha => ?_
  congr 2
  simp [Finset.prod_apply, Pi.mulSingle_apply, ha]

/-- If every continuous character of `H` is a power of a fixed character `ι`, then every
continuous character of `A → H` is `x ↦ ∏ a ∈ F, ι (x a) ^ n a` for a finite set `F` of
coordinates and integers `n a`. -/
theorem exists_finset_zpow_char_pi {A H : Type*} [CommGroup H] [TopologicalSpace H]
    (ι : ContinuousMonoidHom H Circle)
    (hpow : ∀ φ : ContinuousMonoidHom H Circle, ∃ n : ℤ, ∀ h, φ h = ι h ^ n)
    (ψ : ContinuousMonoidHom (A → H) Circle) :
    ∃ (F : Finset A) (n : A → ℤ), ∀ x : A → H, ψ x = ∏ a ∈ F, ι (x a) ^ n a := by
  classical
  obtain ⟨F, hF⟩ := exists_finset_char_pi ψ
  have hφ : ∀ a, ∃ n : ℤ, ∀ h, ψ (Pi.mulSingle a h) = ι h ^ n := fun a =>
    hpow (ψ.comp ⟨MonoidHom.mulSingle (fun _ => H) a,
      continuous_mulSingle (A := fun _ : A => H) a⟩)
  choose n hn using hφ
  exact ⟨F, n, fun x => by rw [hF x]; exact Finset.prod_congr rfl fun a _ => hn a (x a)⟩

end TopologyByExample.OpenProblems.Solutions.CompactAbelian
