/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.SphKilling
import TopologyByExample.OpenProblems.Resolved.WeylRelation
public import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
public import Mathlib.Topology.Connected.LocallyPathConnected
import Mathlib.Analysis.Complex.CoveringMap
import Mathlib.Topology.Homotopy.Lifting
import Mathlib.Analysis.Matrix.Spectrum
import Mathlib.LinearAlgebra.Determinant

/-!
# The centre of the Lie algebra of a compact group without characters

A continuous homomorphism from a compact simply connected group to the multiplicative group of the
complex numbers lifts through the exponential function and is therefore trivial.

Let `K` be a compact connected group without nontrivial homomorphisms of this kind, and let `σ` be
a faithful unitary representation. If the centre of the Lie algebra contained `X ≠ 0`, then the
differential `B` along `X` would commute with the image of `σ`. It is skew-adjoint, so it has an
eigenvalue `μ ≠ 0`. The eigenspace is invariant, and the determinant of the action on it is a
homomorphism that takes the value `exp (k * t * μ)` at `X t`, where `k` is the dimension of the
eigenspace.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Function Filter Topology Module
open TopologyByExample.OpenProblems.Solutions.TbeOp0322
open TopologyByExample.OpenProblems.Resolved.LieGroups
open scoped Matrix.Norms.L2Operator Matrix

namespace TopologyByExample.OpenProblems.Resolved.SevenSphere

/-- A compact simply connected group has no nontrivial characters. -/
theorem character_trivial {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
    [CompactSpace G] [SimplyConnectedSpace G] [LocallyPathConnectedSpace G] {χ : G →* ℂ}
    (hχ : Continuous χ) (g : G) : χ g = 1 := by
  have hne (g : G) : χ g ≠ 0 := fun h ↦ by
    have h1 : χ (g * g⁻¹) = 1 := by rw [mul_inv_cancel, map_one]
    rw [map_mul, h, zero_mul] at h1
    exact zero_ne_one h1
  let f : C(G, {z : ℂ // z ≠ 0}) := ⟨fun g ↦ ⟨χ g, hne g⟩, hχ.subtype_mk _⟩
  obtain ⟨F, ⟨hF1, hF⟩, -⟩ := Complex.isCoveringMap_exp.existsUnique_continuousMap_lifts f 1 0
    (Subtype.ext (by simp [f]))
  have hFe (g : G) : Complex.exp (F g) = χ g := congrArg Subtype.val (congrFun hF g)
  have hadd : (fun p : G × G ↦ F (p.1 * p.2)) = fun p ↦ F p.1 + F p.2 := by
    refine Complex.isCoveringMap_exp.eq_of_comp_eq (F.continuous.comp continuous_mul)
      ((F.continuous.comp continuous_fst).add (F.continuous.comp continuous_snd))
      (funext fun p ↦ Subtype.ext ?_) (1, 1) ?_
    · change Complex.exp (F (p.1 * p.2)) = Complex.exp (F p.1 + F p.2)
      rw [Complex.exp_add, hFe, hFe, hFe, map_mul]
    · simp [hF1]
  have hpow (n : ℕ) : F (g ^ n) = n * F g := by
    induction n with
    | zero => simp [hF1]
    | succ n ih =>
      have h := congrFun hadd (g ^ n, g)
      rw [pow_succ, h, ih]
      push_cast
      ring
  obtain ⟨C, hC⟩ := isCompact_univ.exists_bound_of_continuousOn F.continuous.continuousOn
  have h0 : F g = 0 := by
    by_contra hne
    have hpos : 0 < ‖F g‖ := norm_pos_iff.2 hne
    obtain ⟨n, hn⟩ := exists_nat_gt (C / ‖F g‖)
    have h1 := hC (g ^ n) (mem_univ _)
    rw [hpow, norm_mul, Complex.norm_natCast] at h1
    exact absurd ((div_lt_iff₀ hpos).1 hn) (not_lt.2 h1)
  rw [← hFe, h0, Complex.exp_zero]

section Matrix

variable {ι : Type} [Fintype ι] [DecidableEq ι]

/-- The exponential of a matrix acts on eigenvectors by the exponential of the eigenvalue. -/
theorem exp_mulVec {B : Matrix ι ι ℂ} {w : ι → ℂ} {μ : ℂ} (h : B *ᵥ w = μ • w) :
    NormedSpace.exp B *ᵥ w = Complex.exp μ • w := by
  let T : Matrix ι ι ℂ →L[ℂ] (ι → ℂ) := LinearMap.toContinuousLinearMap
    { toFun := fun M ↦ M *ᵥ w
      map_add' := fun M N ↦ Matrix.add_mulVec M N w
      map_smul' := fun c M ↦ Matrix.smul_mulVec c M w }
  have hp (n : ℕ) : B ^ n *ᵥ w = μ ^ n • w := by
    induction n with
    | zero => simp
    | succ n ih =>
      rw [pow_succ, ← Matrix.mulVec_mulVec, h, Matrix.mulVec_smul, ih, smul_smul, pow_succ']
  have h1 := (NormedSpace.exp_series_hasSum_exp' (𝕂 := ℂ) B).mapL T
  have h2 := (NormedSpace.exp_series_hasSum_exp' (𝕂 := ℂ) μ).smul_const w
  have h3 : (fun n : ℕ ↦ T ((n.factorial⁻¹ : ℂ) • B ^ n)) =
      fun n : ℕ ↦ ((n.factorial⁻¹ : ℂ) • μ ^ n) • w := funext fun n ↦ by
    rw [map_smul]
    change _ • (B ^ n *ᵥ w) = _
    rw [hp, smul_smul, smul_eq_mul]
  rw [h3] at h1
  rw [Complex.exp_eq_exp_ℂ]
  exact h1.unique h2

omit [DecidableEq ι] in
/-- A nonzero skew-adjoint matrix has a nonzero imaginary eigenvalue. -/
theorem exists_eigenvalue {B : Matrix ι ι ℂ} (hB : star B = -B) (h0 : B ≠ 0) :
    ∃ (r : ℝ) (w : ι → ℂ), r ≠ 0 ∧ w ≠ 0 ∧ B *ᵥ w = (r * Complex.I) • w := by
  classical
  have hC : (Complex.I • B).IsHermitian := by
    change star (Complex.I • B) = _
    rw [star_smul, hB, Complex.star_def, Complex.conj_I, neg_smul, smul_neg, neg_neg]
  by_contra! hcon
  have hz (i : ι) : hC.eigenvalues i = 0 := by
    by_contra hne
    have h1 := hC.mulVec_eigenvectorBasis i
    refine hcon (-hC.eigenvalues i) (hC.eigenvectorBasis i) (neg_ne_zero.2 hne) (fun h ↦ ?_) ?_
    · exact hC.eigenvectorBasis.orthonormal.ne_zero i (WithLp.ofLp_injective 2 h)
    · rw [Matrix.smul_mulVec] at h1
      have h2 := congrArg (fun v : ι → ℂ ↦ (-Complex.I) • v) h1
      simp only [smul_smul, neg_mul, Complex.I_mul_I, neg_neg, one_smul] at h2
      rw [h2]
      funext j
      simp only [Pi.smul_apply, smul_eq_mul, Complex.real_smul, Complex.ofReal_neg]
      ring
  have h3 : Complex.I • B = 0 := hC.eigenvalues_eq_zero_iff.1 (funext hz)
  exact h0 ((smul_eq_zero.1 h3).resolve_left Complex.I_ne_zero)

variable {K : Type} [Group K] [TopologicalSpace K]

/-- The determinant of the action on an invariant subspace. -/
theorem exists_det {σ : K →* Matrix ι ι ℂ} (hσ : Continuous σ) (W : Submodule ℂ (ι → ℂ))
    (hW : ∀ g, ∀ w ∈ W, σ g *ᵥ w ∈ W) : ∃ χ : K →* ℂ, Continuous χ ∧
      ∀ g c, (∀ w ∈ W, σ g *ᵥ w = c • w) → χ g = c ^ finrank ℂ W := by
  classical
  let b := finBasis ℂ W
  let R : K →* End ℂ W :=
    { toFun := fun g ↦ (Matrix.mulVecLin (σ g)).restrict fun w hw ↦ by
        rw [Matrix.mulVecLin_apply]
        exact hW g w hw
      map_one' := LinearMap.ext fun w ↦ Subtype.ext (by
        rw [LinearMap.coe_restrict_apply, map_one, Matrix.mulVecLin_one]
        rfl)
      map_mul' := fun g h ↦ LinearMap.ext fun w ↦ Subtype.ext (by
        rw [LinearMap.coe_restrict_apply, map_mul, Matrix.mulVecLin_mul]
        rfl) }
  obtain ⟨P, hP⟩ := W.subtype.exists_leftInverse_of_injective W.ker_subtype
  refine ⟨LinearMap.det.comp R, ?_, fun g c h ↦ ?_⟩
  · have h1 (g : K) : LinearMap.det (R g) = Matrix.det (LinearMap.toMatrix b b (R g)) :=
      (LinearMap.det_toMatrix b _).symm
    change Continuous fun g ↦ LinearMap.det (R g)
    simp only [h1]
    refine Continuous.matrix_det (continuous_matrix fun i j ↦ ?_)
    have h2 (g : K) : LinearMap.toMatrix b b (R g) i j = b.repr (P (σ g *ᵥ (b j : ι → ℂ))) i := by
      rw [LinearMap.toMatrix_apply]
      congr 2
      exact (LinearMap.congr_fun hP (R g (b j))).symm
    simp only [h2]
    let Q : (ι → ℂ) →ₗ[ℂ] ℂ := (b.coord i).comp P
    have h3 : Continuous Q := Q.continuous_of_finiteDimensional
    exact h3.comp (hσ.matrix_mulVec continuous_const)
  · have h1 : R g = c • (1 : End ℂ W) := LinearMap.ext fun w ↦ Subtype.ext (h w w.property)
    change LinearMap.det (R g) = _
    rw [h1, LinearMap.det_smul, map_one, mul_one]

end Matrix

variable {K : Type} [Group K] [TopologicalSpace K] [IsTopologicalGroup K] [T2Space K]
  [CompactSpace K] [ConnectedSpace K] {L : EscapeLength K} {D : Flat.Control L}
  {ι : Type} [Fintype ι] [DecidableEq ι] {σ : K →* Matrix ι ι ℂ}

/-- Central elements of the Lie algebra are fixed by the adjoint action. -/
theorem Ad_eq_of_central (hσ : Continuous σ) (hi : Injective σ) {X : Lie D}
    (hX : ∀ Y : Lie D, ⁅Y, X⁆ = 0) (g : K) : Lie.Ad D g X = X := by
  have : FiniteDimensional ℝ (Matrix ι ι ℂ) := FiniteDimensional.trans ℝ ℂ _
  let S : Subgroup K :=
    { carrier := {g | Lie.Ad D g X = X}
      one_mem' := by
        change Lie.Ad D 1 X = X
        rw [map_one]
        rfl
      mul_mem' := fun {a b} ha hb ↦ by
        change Lie.Ad D (a * b) X = X
        rw [map_mul]
        change Lie.Ad D a (Lie.Ad D b X) = X
        rw [show Lie.Ad D b X = X from hb]
        exact ha
      inv_mem' := fun {a} ha ↦ by
        change Lie.Ad D a⁻¹ X = X
        have h : Lie.Ad D a⁻¹ (Lie.Ad D a X) = X := by
          change (Lie.Ad D a⁻¹ * Lie.Ad D a) X = X
          rw [← map_mul, inv_mul_cancel, map_one]
          rfl
        rwa [show Lie.Ad D a X = X from ha] at h }
  obtain ⟨U, hU, -, f, -, hf⟩ := exists_chart D hσ hi
  have hUS : U ⊆ S := fun u hu ↦ by
    change Lie.Ad D u X = X
    have h := Lie.Ad_exp (X := f ⟨u, hu⟩) (v := X) (v₁ := 0) (v₂ := 0) (hX _)
      (by rw [lie_zero, smul_zero]) (lie_zero _) 1
    rw [hf] at h
    simpa using h
  have h1 : IsOpen (S : Set K) := S.isOpen_of_mem_nhds (mem_of_superset hU hUS)
  have h2 : (S : Set K) = univ := IsClopen.eq_univ ⟨S.isClosed_of_isOpen h1, h1⟩ ⟨1, S.one_mem⟩
  exact (h2 ▸ mem_univ g : g ∈ (S : Set K))

/-- The centre of the Lie algebra is trivial. -/
theorem central_eq_zero (hσ : Continuous σ) (hi : Injective σ) (hu : ∀ x, star (σ x) = σ x⁻¹)
    (hχ : ∀ χ : K →* ℂ, Continuous χ → ∀ g, χ g = 1) (X : Lie D)
    (hX : ∀ Y : Lie D, ⁅Y, X⁆ = 0) : X = 0 := by
  by_contra hne
  set B := Lie.diff hσ X with hB
  have hB0 : B ≠ 0 := fun h ↦ hne (diff_injective hσ hi (by
    rw [← hB, h]
    exact ((Lie.diffL (D := D) hσ).map_zero).symm))
  have hcomm (g : K) : σ g * B = B * σ g := by
    have h := Lie.diff_Ad hσ g X
    rw [Ad_eq_of_central hσ hi hX g, ← hB] at h
    nth_rewrite 2 [h]
    rw [mul_assoc, ← map_mul, inv_mul_cancel, map_one, mul_one]
  obtain ⟨r, w, hr, hw, hwr⟩ := exists_eigenvalue (star_diff hσ hu X) hB0
  let W : Submodule ℂ (ι → ℂ) :=
    { carrier := {v | B *ᵥ v = (r * Complex.I) • v}
      add_mem' := fun {u v} hu hv ↦ by
        change B *ᵥ (u + v) = _
        rw [Matrix.mulVec_add, show B *ᵥ u = _ from hu, show B *ᵥ v = _ from hv, smul_add]
      zero_mem' := by
        change B *ᵥ 0 = _
        rw [Matrix.mulVec_zero, smul_zero]
      smul_mem' := fun c v hv ↦ by
        change B *ᵥ (c • v) = _
        rw [Matrix.mulVec_smul, show B *ᵥ v = _ from hv, smul_comm] }
  have hW (g : K) (v : ι → ℂ) (hv : v ∈ W) : σ g *ᵥ v ∈ W := by
    change B *ᵥ (σ g *ᵥ v) = _
    rw [Matrix.mulVec_mulVec, ← hcomm, ← Matrix.mulVec_mulVec, show B *ᵥ v = _ from hv,
      Matrix.mulVec_smul]
  obtain ⟨χ, hχc, hχv⟩ := exists_det hσ W hW
  have hk : 0 < finrank ℂ W := by
    have : Nontrivial W := ⟨⟨⟨w, hwr⟩, 0, fun h ↦ hw (congrArg Subtype.val h)⟩⟩
    exact finrank_pos
  set k := finrank ℂ W
  have hk' : (k : ℝ) ≠ 0 := by exact_mod_cast hk.ne'
  have h1 := hχv (X (Real.pi / (k * r))) (Complex.exp ((Real.pi / (k * r) : ℝ) * (r * Complex.I)))
    fun v hv ↦ by
      rw [Lie.rep_eq hσ X]
      refine exp_mulVec ?_
      rw [Matrix.smul_mulVec, ← hB, show B *ᵥ v = _ from hv, ← Complex.coe_smul, smul_smul]
  rw [hχ χ hχc, ← Complex.exp_natCast_mul] at h1
  have h2 : (k : ℂ) * ((Real.pi / (k * r) : ℝ) * (r * Complex.I)) = Real.pi * Complex.I := by
    have h3 : (k : ℂ) ≠ 0 := by exact_mod_cast hk'
    have h4 : (r : ℂ) ≠ 0 := by exact_mod_cast hr
    push_cast
    field_simp
  rw [h2, Complex.exp_pi_mul_I] at h1
  norm_num at h1

end TopologyByExample.OpenProblems.Resolved.SevenSphere
