/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompleteErdosClopen
public import TopologyByExample.Spaces.CompleteErdosInfinity
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.SigmaCompactZeroDimensional

/-!
# `TopologyByExample.Spaces.CompleteErdosInfinityProperties`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.CompleteErdosProperties
section _Consolidated_001

/-!
# Chart properties of the dyadic Erdős space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
namespace TopologyByExample.CompleteErdosSpace

/-- The dyadic Erdős space is not sigma-compact. -/
theorem not_sigmaCompactSpace : ¬SigmaCompactSpace CompleteErdosSpace := by
  intro h
  exact not_zeroDimensionalSpace SigmaCompactSeparation.zeroDimensionalSpace_of_sigmaCompactSpace

end TopologyByExample.CompleteErdosSpace

end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.CompleteErdosInfinityProperties
section _Consolidated_002

/-!
# Compactness and symmetry properties of the complete Erdős dispersion-point space

This file was written by Codex (OpenAI's AI model) and Antigravity (Google's AI model)
working under the direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Filter Topology TopologicalSpace
open scoped lp ENNReal
namespace TopologyByExample.CompleteErdosInfinity

/-- Every original point is recovered from a point of the punctured extension. -/
theorem punctureRecover_surjective : Function.Surjective punctureRecover := by
  intro x
  refine ⟨⟨ofErdos x, ofErdos_ne_point x⟩, ?_⟩
  apply Subtype.ext
  exact NormInfinity.recover_embed x.val

/-- Sigma-compactness would pass to the punctured space and then to Erdős space. -/
theorem not_sigmaCompactSpace : ¬ SigmaCompactSpace CompleteErdosInfinity := by
  intro h
  let := h
  let D (n : ℕ) : Set CompleteErdosInfinity := {z | (1 / (n + 1 : ℝ)) ≤ dist z point}
  have hc (n : ℕ) : IsClosed (D n) :=
    isClosed_le continuous_const (continuous_id.dist continuous_const)
  have he : ({point}ᶜ : Set CompleteErdosInfinity) = ⋃ n, D n := by
    ext z
    constructor
    · intro hz
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt (dist_pos.mpr hz)
      exact mem_iUnion.mpr ⟨n, hn.le⟩
    · intro hz
      obtain ⟨n, hn⟩ := mem_iUnion.mp hz
      intro heq
      have hp : (0 : ℝ) < 1 / (n + 1 : ℝ) := by positivity
      change 1 / (n + 1 : ℝ) ≤ dist z point at hn
      rw [show z = point from heq, dist_self] at hn
      exact (not_lt_of_ge hn) hp
  have hsc : IsSigmaCompact ({point}ᶜ : Set CompleteErdosInfinity) := by
    rw [he]
    exact isSigmaCompact_iUnion D fun n ↦
      isSigmaCompact_univ.of_isClosed_subset (hc n) (subset_univ _)
  let : SigmaCompactSpace {z : CompleteErdosInfinity // z ≠ point} :=
    isSigmaCompact_iff_sigmaCompactSpace.mp hsc
  exact CompleteErdosSpace.not_sigmaCompactSpace
    (sigmaCompactSpace_of_surjective continuous_punctureRecover punctureRecover_surjective)

private noncomputable def permAmb (σ : Equiv.Perm ℕ) (x : ℓ²(ℕ, ℝ)) : ℓ²(ℕ, ℝ) :=
  ⟨fun n ↦ x (σ n), by
    have hp : (0 : ℝ) < (2 : ℝ≥0∞).toReal := by norm_num
    change Memℓp (fun n ↦ x (σ n)) 2
    rw [memℓp_gen_iff hp]
    exact (σ.summable_iff (f := fun n ↦ ‖x n‖ ^ (2 : ℝ≥0∞).toReal)).mpr
      ((memℓp_gen_iff hp).mp x.property)⟩

private theorem permAmb_apply (σ : Equiv.Perm ℕ) (x : ℓ²(ℕ, ℝ)) (n : ℕ) :
    permAmb σ x n = x (σ n) := rfl

private theorem norm_permAmb (σ : Equiv.Perm ℕ) (x : ℓ²(ℕ, ℝ)) :
    ‖permAmb σ x‖ = ‖x‖ := by
  have hp : (0 : ℝ) < (2 : ℝ≥0∞).toReal := by norm_num
  rw [lp.norm_eq_tsum_rpow hp (permAmb σ x), lp.norm_eq_tsum_rpow hp x]
  congr 1
  exact σ.tsum_eq (fun n ↦ ‖x n‖ ^ (2 : ℝ≥0∞).toReal)

private theorem isometry_permAmb (σ : Equiv.Perm ℕ) : Isometry (permAmb σ) := by
  rw [isometry_iff_dist_eq]
  intro x y
  rw [dist_eq_norm, dist_eq_norm]
  have hsub : permAmb σ x - permAmb σ y = permAmb σ (x - y) := by
    apply lp.ext
    funext n
    rfl
  rw [hsub, norm_permAmb]

private theorem permAmb_smul (σ : Equiv.Perm ℕ) (c : ℝ) (x : ℓ²(ℕ, ℝ)) :
    permAmb σ (c • x) = c • permAmb σ x := by
  apply lp.ext
  funext n
  rfl

private theorem permAmb_comp (σ τ : Equiv.Perm ℕ) (x : ℓ²(ℕ, ℝ)) :
    permAmb σ (permAmb τ x) = permAmb (σ.trans τ) x := by
  apply lp.ext
  funext n
  rfl

private theorem permAmb_symm_left (σ : Equiv.Perm ℕ) (x : ℓ²(ℕ, ℝ)) :
    permAmb σ.symm (permAmb σ x) = x := by
  apply lp.ext
  funext n
  exact congrArg x (σ.apply_symm_apply n)

private theorem permAmb_symm_right (σ : Equiv.Perm ℕ) (x : ℓ²(ℕ, ℝ)) :
    permAmb σ (permAmb σ.symm x) = x := by
  apply lp.ext
  funext n
  exact congrArg x (σ.symm_apply_apply n)

private noncomputable def permHomeo (σ : Equiv.Perm ℕ) :
    CompleteErdosInfinity ≃ₜ CompleteErdosInfinity :=
  let F (τ : Equiv.Perm ℕ) : ℓ²(ℕ, ℝ) × ℝ → ℓ²(ℕ, ℝ) × ℝ := fun z ↦ (permAmb τ z.1, z.2)
  have hF_mem (τ : Equiv.Perm ℕ) (z : CompleteErdosInfinity) :
      F τ z.val ∈ NormInfinity.extension {x | ∀ n, x n ∈ dyadicValues} := by
    rcases z.property with hz0 | ⟨x, hx, hxz⟩
    · left
      rw [hz0]
      refine Prod.ext ?_ rfl
      apply lp.ext
      funext n
      rfl
    · right
      refine ⟨permAmb τ x, fun n ↦ hx (τ n), ?_⟩
      rw [← hxz]
      have hh : NormInfinity.height (permAmb τ x) = NormInfinity.height x := by
        simp [NormInfinity.height, norm_permAmb]
      apply Prod.ext
      · change NormInfinity.height (permAmb τ x) ^ 2 • permAmb τ x =
          permAmb τ (NormInfinity.height x ^ 2 • x)
        rw [hh, permAmb_smul]
      · exact hh
  { toFun := fun z ↦ ⟨F σ z.val, hF_mem σ z⟩
    invFun := fun z ↦ ⟨F σ.symm z.val, hF_mem σ.symm z⟩
    left_inv := fun z ↦ Subtype.ext (Prod.ext (permAmb_symm_left σ z.val.1) rfl)
    right_inv := fun z ↦ Subtype.ext (Prod.ext (permAmb_symm_right σ z.val.1) rfl)
    continuous_toFun :=
      ((((isometry_permAmb σ).continuous.comp continuous_fst).prodMk continuous_snd).comp
        continuous_subtypeVal).subtype_mk _
    continuous_invFun :=
      ((((isometry_permAmb σ.symm).continuous.comp continuous_fst).prodMk continuous_snd).comp
        continuous_subtypeVal).subtype_mk _ }

private noncomputable def basisPoint (k : ℕ) : CompleteErdosSpace :=
  ⟨lp.single 2 k 1, fun n ↦ by
    rw [lp.coeFn_single]
    by_cases hn : n = k
    · subst hn
      simp only [Pi.single_eq_same]
      exact Or.inr ⟨0, by norm_num⟩
    · simp only [Pi.single_eq_of_ne hn]
      exact Or.inl rfl⟩

private theorem permHomeo_basis_coord (σ : Equiv.Perm ℕ) (k n : ℕ) :
    (permHomeo σ (ofErdos (basisPoint k))).val.1 n =
      if σ n = k then NormInfinity.height (basisPoint k).val ^ 2 else 0 := by
  change (permAmb σ (NormInfinity.height (basisPoint k).val ^ 2 • (basisPoint k).val)) n = _
  rw [permAmb_apply]
  change NormInfinity.height (basisPoint k).val ^ 2 *
      (lp.single (E := fun _ : ℕ ↦ ℝ) 2 k 1) (σ n) = _
  rw [lp.coeFn_single]
  by_cases h : σ n = k
  · simp [h]
  · simp [h]

private theorem permHomeo_injective : Function.Injective permHomeo := by
  intro σ τ h
  ext n
  have hpt := congrArg (fun e : CompleteErdosInfinity ≃ₜ CompleteErdosInfinity ↦
    (e (ofErdos (basisPoint (τ n)))).val.1 n) h
  rw [permHomeo_basis_coord, permHomeo_basis_coord] at hpt
  simp only [↓reduceIte] at hpt
  by_contra hne
  simp only [hne, ↓reduceIte] at hpt
  exact (sq_pos_of_pos (NormInfinity.height_pos (basisPoint (τ n)).val)).ne' hpt.symm

private def boolPairSwapFun (f : ℕ → Bool) (n : ℕ) : ℕ :=
  if f (n / 2) then if n % 2 = 0 then n + 1 else n - 1 else n

private theorem boolPairSwapFun_involutive (f : ℕ → Bool) :
    Function.Involutive (boolPairSwapFun f) := by
  intro n
  unfold boolPairSwapFun
  by_cases hf : f (n / 2) = true
  · simp only [hf, ↓reduceIte]
    by_cases he : n % 2 = 0
    · have hdiv : (n + 1) / 2 = n / 2 := by omega
      have hmod : (n + 1) % 2 ≠ 0 := by omega
      simp [he, hdiv, hf, hmod]
    · have hdiv : (n - 1) / 2 = n / 2 := by omega
      have hmod : (n - 1) % 2 = 0 := by omega
      simp [he, hdiv, hf, hmod]
      omega
  · simp [hf]

private def boolPairSwap (f : ℕ → Bool) : Equiv.Perm ℕ :=
  (boolPairSwapFun_involutive f).toPerm (boolPairSwapFun f)

private theorem boolPairSwap_injective : Function.Injective boolPairSwap := by
  intro f g h
  funext k
  have hk := congrArg (fun σ : Equiv.Perm ℕ ↦ σ (2 * k)) h
  change boolPairSwapFun f (2 * k) = boolPairSwapFun g (2 * k) at hk
  unfold boolPairSwapFun at hk
  have hdiv : (2 * k) / 2 = k := by omega
  have hmod : (2 * k) % 2 = 0 := by omega
  simp only [hdiv, hmod, ↓reduceIte] at hk
  cases hfk : f k <;> cases hgk : g k <;> simp [hfk, hgk] at hk ⊢

/-- The complete Erdős dispersion-point space has uncountably many autohomeomorphisms. -/
theorem not_countableHomeomorphismGroup :
    ¬ CountableHomeomorphismGroup CompleteErdosInfinity := by
  intro h
  have : Countable (CompleteErdosInfinity ≃ₜ CompleteErdosInfinity) := h.out
  have : Countable (ℕ → Bool) :=
    Function.Injective.countable (permHomeo_injective.comp boolPairSwap_injective)
  have hcard : Cardinal.mk (ℕ → Bool) ≤ Cardinal.aleph0 := Cardinal.mk_le_aleph0
  rw [Cardinal.mk_arrow, Cardinal.mk_bool, Cardinal.mk_nat] at hcard
  simp only [Cardinal.lift_id] at hcard
  exact not_le_of_gt (Cardinal.cantor Cardinal.aleph0) hcard

/-- The complete Erdős dispersion-point space has a non-abelian homeomorphism group. -/
theorem not_abelianHomeomorphismGroup :
    ¬ AbelianHomeomorphismGroup CompleteErdosInfinity := by
  intro h
  have hcomm := h.out (permHomeo (Equiv.swap 0 1)) (permHomeo (Equiv.swap 1 2))
  have hpt := congrArg (fun e : CompleteErdosInfinity ≃ₜ CompleteErdosInfinity ↦
    (e (ofErdos (basisPoint 0))).val.1 2) hcomm
  have hcomp (σ τ : Equiv.Perm ℕ) (z : CompleteErdosInfinity) :
      ((permHomeo σ).trans (permHomeo τ) z).val.1 =
        (permHomeo (τ.trans σ) z).val.1 := by
    change permAmb τ (permAmb σ z.val.1) = permAmb (τ.trans σ) z.val.1
    exact permAmb_comp τ σ z.val.1
  rw [hcomp, hcomp] at hpt
  rw [permHomeo_basis_coord, permHomeo_basis_coord] at hpt
  have h1 : ((Equiv.swap (1 : ℕ) 2).trans (Equiv.swap 0 1)) 2 = 0 := by decide
  have h2 : ((Equiv.swap (0 : ℕ) 1).trans (Equiv.swap 1 2)) 2 ≠ 0 := by decide
  simp only [h1, h2, ↓reduceIte] at hpt
  exact (sq_pos_of_pos (NormInfinity.height_pos (basisPoint 0).val)).ne' hpt

end TopologyByExample.CompleteErdosInfinity

end
end _Consolidated_002
