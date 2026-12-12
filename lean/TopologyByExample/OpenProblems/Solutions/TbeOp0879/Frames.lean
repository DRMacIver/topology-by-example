/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.IsometryGroups.UnitarySOT
public import Mathlib.Analysis.InnerProductSpace.l2Space

/-!
# Finite frames in a complex Hilbert space

Finite-dimensional unitary groups are compact and second countable in the strong topology.
Any two isometric copies of a finite-dimensional space in a Hilbert space can be matched
by a unitary. In particular we may prescribe on a finite-dimensional subspace the values
of an operator given by a normalized diagonal in finitely many orthogonal blocks.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.PestovUnitary

open TopologyByExample.OpenProblems.Solutions.IsometryGroups
open UnitarySOT

variable {H V : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
  [NormedAddCommGroup V] [InnerProductSpace ℂ V] [FiniteDimensional ℂ V]

private def unitaryOfEmb (f : V →ₗᵢ[ℂ] V) : UnitarySOT V :=
  LinearIsometryEquiv.ofSurjective f (LinearMap.injective_iff_surjective
    (f := f.toLinearMap) |>.mp f.injective)

/-- The unitary group in finite dimension is compact in the strong topology. -/
theorem compact_unitary (V : Type) [NormedAddCommGroup V] [InnerProductSpace ℂ V]
    [FiniteDimensional ℂ V] : CompactSpace (UnitarySOT V) := by
  let := FiniteDimensional.proper ℂ V
  let F : UnitarySOT V → V → V := fun g => g
  have hi : IsInducing F := ⟨rfl⟩
  let M : Set (V → V) := {f | ∀ x : V, f x ∈ Metric.sphere (0 : V) ‖x‖}
  let A : Set (V → V) := {f | ∀ x y, f (x + y) = f x + f y}
  let B : Set (V → V) := {f | ∀ (c : ℂ) x, f (c • x) = c • f x}
  have hm : IsCompact M := isCompact_pi_infinite fun _ => isCompact_sphere _ _
  have ha : IsClosed A := by
    simp only [A, ofPred_forall]
    exact isClosed_iInter fun x => isClosed_iInter fun y =>
      isClosed_eq (continuous_apply _) (by fun_prop)
  have hb : IsClosed B := by
    simp only [B, ofPred_forall]
    exact isClosed_iInter fun _ => isClosed_iInter fun _ =>
      isClosed_eq (continuous_apply _) (continuous_const.smul (continuous_apply _))
  have h : range F = M ∩ (A ∩ B) := by
    ext f
    constructor
    · rintro ⟨g, rfl⟩
      refine ⟨fun x => ?_, fun x y => map_add (toLIE g) x y, fun c x => map_smul (toLIE g) c x⟩
      simp [F, norm_apply]
    · rintro ⟨hM, hA, hB⟩
      let e : V →ₗᵢ[ℂ] V :=
        { toFun := f
          map_add' := hA
          map_smul' := hB
          norm_map' := fun x => by simpa [Metric.mem_sphere] using hM x }
      exact ⟨unitaryOfEmb e, rfl⟩
  rw [← isCompact_univ_iff, hi.isCompact_iff, image_univ, h]
  exact hm.inter_right (ha.inter hb)

/-- The strong topology in finite dimension is already induced by evaluation on a basis. -/
theorem secondCountable_unitary (V : Type) [NormedAddCommGroup V] [InnerProductSpace ℂ V]
    [FiniteDimensional ℂ V] : SecondCountableTopology (UnitarySOT V) := by
  let := compact_unitary V
  let := FiniteDimensional.proper ℂ V
  let b := (stdOrthonormalBasis ℂ V).toBasis
  let F := fun (g : UnitarySOT V) i => g (b i)
  have hc : Continuous F := continuous_pi fun _ => continuous_eval_const _
  have hi : Function.Injective F := by
    intro u v h
    have he : (toLIE u).toLinearEquiv.toLinearMap = (toLIE v).toLinearEquiv.toLinearMap :=
      b.ext fun i => congrFun h i
    exact DFunLike.ext _ _ fun x => LinearMap.congr_fun he x
  exact (hc.isClosedEmbedding hi).isEmbedding.secondCountableTopology

/-- Extend a unitary of a closed subspace by the identity on its orthogonal complement. -/
theorem extend_unitary (E : Submodule ℂ H) [E.HasOrthogonalProjection] (u : UnitarySOT E) :
    ∃ g : UnitarySOT H, (∀ x : E, g x = (u x : H)) ∧ ∀ x ∈ Eᗮ, g x = x := by
  let f : H →ₗ[ℂ] H :=
    E.subtype.comp ((toLIE u).toLinearEquiv.toLinearMap.comp
      E.orthogonalProjectionOnto.toLinearMap) +
      Eᗮ.subtype.comp Eᗮ.orthogonalProjectionOnto.toLinearMap
  have fe (x : H) : f x =
      (u (E.orthogonalProjectionOnto x) : H) + (Eᗮ.orthogonalProjectionOnto x : H) :=
    rfl
  have fE (x : E) : f x = (u x : H) := by
    rw [fe, Submodule.orthogonalProjectionOnto_mem_subspace_eq_self,
      Submodule.orthogonalProjectionOnto_orthogonal]
    simp [Submodule.starProjection_eq_self_iff.mpr x.property]
  have fO (x : H) (hx : x ∈ Eᗮ) : f x = x := by
    rw [fe, Submodule.orthogonalProjectionOnto_apply_of_mem_orthogonal hx,
      Submodule.orthogonalProjectionOnto_orthogonal]
    simp [show u 0 = 0 from map_zero (toLIE u), Submodule.starProjection_apply,
      Submodule.orthogonalProjectionOnto_apply_of_mem_orthogonal hx]
  have fn (x : H) : ‖f x‖ = ‖x‖ := by
    have h := norm_add_sq_eq_norm_sq_add_norm_sq_of_inner_eq_zero
      (u (E.orthogonalProjectionOnto x) : H) (Eᗮ.orthogonalProjectionOnto x : H)
      ((Eᗮ.orthogonalProjectionOnto x).property _ (u _).property)
    rw [← fe, ← sq, ← sq, ← sq] at h
    change ‖f x‖ ^ 2 = ‖u (E.orthogonalProjectionOnto x)‖ ^ 2 +
      ‖Eᗮ.orthogonalProjectionOnto x‖ ^ 2 at h
    rw [norm_apply, ← Submodule.norm_sq_eq_add_norm_sq_projection] at h
    exact (sq_eq_sq₀ (norm_nonneg _) (norm_nonneg _)).mp h
  have fs : Function.Surjective f := by
    intro y
    refine ⟨((u⁻¹ (E.orthogonalProjectionOnto y) : E) : H) + (y - E.starProjection y), ?_⟩
    rw [map_add, fE, apply_inv_self, fO _ (Submodule.sub_starProjection_mem_orthogonal y),
      Submodule.starProjection_apply, add_sub_cancel]
  let e : H →ₗᵢ[ℂ] H := ⟨f, fn⟩
  exact ⟨LinearIsometryEquiv.ofSurjective e fs, fE, fO⟩

/-- Match two frames by a unitary in a finite-dimensional ambient space. -/
theorem match_finite {W : Type} [NormedAddCommGroup W] [InnerProductSpace ℂ W]
    (f g : W →ₗᵢ[ℂ] V) : ∃ u : UnitarySOT V, ∀ x, u (f x) = g x := by
  let e := g.comp f.equivRange.symm.toLinearIsometry
  refine ⟨unitaryOfEmb e.extend, fun x => ?_⟩
  change e.extend (f.equivRange x) = g x
  rw [LinearIsometry.extend_apply]
  simp [e]

/-- Match two finite-dimensional frames in an arbitrary ambient space. -/
theorem match_frames (f g : V →ₗᵢ[ℂ] H) : ∃ u : UnitarySOT H, ∀ x, u (f x) = g x := by
  let E := LinearMap.range f.toLinearMap ⊔ LinearMap.range g.toLinearMap
  let F : V →ₗᵢ[ℂ] E :=
    ⟨f.toLinearMap.codRestrict E fun x =>
      (show LinearMap.range f.toLinearMap ≤ E from le_sup_left) (LinearMap.mem_range_self _ x),
      f.norm_map⟩
  let G : V →ₗᵢ[ℂ] E :=
    ⟨g.toLinearMap.codRestrict E fun x =>
      (show LinearMap.range g.toLinearMap ≤ E from le_sup_right) (LinearMap.mem_range_self _ x),
      g.norm_map⟩
  obtain ⟨u, hu⟩ := match_finite F G
  obtain ⟨v, hv, _⟩ := extend_unitary E u
  exact ⟨v, fun x => (hv (F x)).trans (congrArg Subtype.val (hu x))⟩

/-- An infinite orthonormal sequence supplies isometric copies of each finite-dimensional
complex inner product space. -/
theorem embed_finite {b : ℕ → H} (hb : Orthonormal ℂ b) (V : Type)
    [NormedAddCommGroup V] [InnerProductSpace ℂ V] [FiniteDimensional ℂ V] :
    Nonempty (V →ₗᵢ[ℂ] H) := by
  let a := (stdOrthonormalBasis ℂ V).toBasis
  let F := a.constr ℂ (fun i => b i.val)
  have ha : Orthonormal ℂ a := by
    simp [a]
  have hf : Orthonormal ℂ (F ∘ a) := by
    rw [show F ∘ a = b ∘ Fin.val by funext i; exact a.constr_basis _ _ i]
    exact hb.comp _ Fin.val_injective
  exact ⟨F.isometryOfOrthonormal ha hf⟩

variable {n : ℕ}

omit [FiniteDimensional ℂ V] in
private theorem scaled_norm (n : ℕ) (x : V) :
    ‖((Real.sqrt n : ℂ)⁻¹) • x‖ ^ 2 = ‖x‖ ^ 2 / n := by
  rw [norm_smul, mul_pow, norm_inv, Complex.norm_real, Real.norm_eq_abs, inv_pow,
    sq_abs, Real.sq_sqrt (by positivity), div_eq_inv_mul]

private def frames (hn : 0 < n) (z : Fin n → UnitarySOT V) :
    V →ₗᵢ[ℂ] PiLp 2 (fun _ : Fin n => V) where
  toFun v := WithLp.toLp 2 fun i => ((Real.sqrt n : ℂ)⁻¹) • ((z i)⁻¹ v)
  map_add' x y := by
    ext i
    change (Real.sqrt n : ℂ)⁻¹ • (toLIE (z i)⁻¹ (x + y)) = _ + _
    rw [map_add, smul_add]
    rfl
  map_smul' a x := by
    ext i
    change (Real.sqrt n : ℂ)⁻¹ • (toLIE (z i)⁻¹ (a • x)) = a • _
    rw [map_smul, smul_comm]
    rfl
  norm_map' x := by
    apply (sq_eq_sq₀ (norm_nonneg _) (norm_nonneg _)).mp
    rw [PiLp.norm_sq_eq_of_L2]
    change (∑ i, ‖(Real.sqrt n : ℂ)⁻¹ • ((z i)⁻¹ x)‖ ^ 2) = _
    simp only [scaled_norm n, norm_apply]
    simp [mul_div_cancel₀ _ (show (n : ℝ) ≠ 0 by positivity)]

omit [FiniteDimensional ℂ V] in
private theorem frames_dist (hn : 0 < n) (z w : Fin n → UnitarySOT V) (x : V) :
    dist (frames hn z x) (frames hn w x) ^ 2 =
      (∑ i, dist ((z i)⁻¹ x) ((w i)⁻¹ x) ^ 2) / n := by
  rw [dist_eq_norm, PiLp.norm_sq_eq_of_L2, Finset.sum_div]
  refine Finset.sum_congr rfl fun i _ => ?_
  change ‖(Real.sqrt n : ℂ)⁻¹ • ((z i)⁻¹ x) - (Real.sqrt n : ℂ)⁻¹ • ((w i)⁻¹ x)‖ ^ 2 = _
  rw [← smul_sub, scaled_norm n, dist_eq_norm]

omit [FiniteDimensional ℂ V] in
private theorem frames_shift (hn : 0 < n) (z : Fin n → UnitarySOT V)
    (a : UnitarySOT V) (x : V) :
    frames hn ((fun _ => a) * z) x = frames hn z (a⁻¹ x) := by
  ext i
  simp [frames, UnitarySOT.mul_apply]

omit [FiniteDimensional ℂ V] in
private theorem frames_cost (hn : 0 < n) (x : V) (z : Fin n → UnitarySOT V) (i : Fin n)
    (v w : Fin n → UnitarySOT V) (hvw : ∀ j, j ≠ i → v j = w j) :
    dist (frames hn v x) (frames hn z x) ^ 2 ≤
      dist (frames hn w x) (frames hn z x) ^ 2 + (2 * ‖x‖) ^ 2 / n := by
  rw [frames_dist, frames_dist, ← add_div]
  apply div_le_div_of_nonneg_right _ (by positivity)
  rw [← sub_le_iff_le_add', ← Finset.sum_sub_distrib,
    Finset.sum_eq_single_of_mem i (Finset.mem_univ i)]
  · have h := dist_le_norm_add_norm ((v i)⁻¹ x) ((z i)⁻¹ x)
    rw [norm_apply, norm_apply, ← two_mul] at h
    exact (sub_le_self _ (sq_nonneg _)).trans (pow_le_pow_left₀ dist_nonneg h _)
  · intro j _ hji
    simp [hvw _ hji]

/-- A compact group product supplies a family of unitaries whose inverse evaluation on a
finite-dimensional subspace is a normalized diagonal frame. We retain the squared-distance
estimates and the effect of diagonal left translation. -/
theorem block_family {b : ℕ → H} (hb : Orthonormal ℂ b) (E : Submodule ℂ H)
    [FiniteDimensional ℂ E] (hn : 0 < n) :
    ∃ k : (Fin n → UnitarySOT E) → UnitarySOT H,
      (∀ (z : Fin n → UnitarySOT E) (a : UnitarySOT E) (x : E),
        (k ((fun _ => a) * z))⁻¹ x = (k z)⁻¹ (a⁻¹ x)) ∧
      (∀ (x : E) z, Continuous fun w => dist ((k w)⁻¹ x) ((k z)⁻¹ x) ^ 2) ∧
      ∀ (x : E) z (i : Fin n) v w, (∀ j, j ≠ i → v j = w j) →
        dist ((k v)⁻¹ x) ((k z)⁻¹ x) ^ 2 ≤
          dist ((k w)⁻¹ x) ((k z)⁻¹ x) ^ 2 + (2 * ‖x‖) ^ 2 / n := by
  obtain ⟨e⟩ := embed_finite hb (PiLp 2 (fun _ : Fin n => E))
  choose g hg using fun z => match_frames E.subtypeₗᵢ (e.comp (frames hn z))
  change ∀ z (x : E), g z x = e (frames hn z x) at hg
  refine ⟨fun z => (g z)⁻¹, ?_, ?_, ?_⟩
  · intro z a x
    simp only [inv_inv, hg, frames_shift]
  · intro x z
    simp only [inv_inv, hg, LinearIsometry.dist_map, frames_dist]
    refine (continuous_finsetSum _ fun i _ => ?_).div_const _
    exact (((continuous_eval_const x).comp (continuous_apply i).inv).dist continuous_const).pow _
  · intro x z i v w h
    simpa only [inv_inv, hg, LinearIsometry.dist_map] using frames_cost hn x z i v w h

end TopologyByExample.OpenProblems.Solutions.PestovUnitary
