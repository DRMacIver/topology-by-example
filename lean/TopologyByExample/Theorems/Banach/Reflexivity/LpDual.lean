/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Reflexivity.LpBound
public import Mathlib.Analysis.Normed.Module.DoubleDual

/-!
# Duality of real ℓᵖ sums

For a family of real normed spaces and 1 ≤ p < ∞, the continuous dual of their ℓᵖ
sum is linearly isometric to the ℓᑫ sum of their duals, where 1/p + 1/q = 1.
This includes q = ∞ when p = 1. The inverse is restriction to each summand.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open ContinuousLinearMap NormedSpace
open scoped ENNReal

namespace TopologyByExample.Banach

variable {ι : Type*} (E : ι → Type*) [∀ i, NormedAddCommGroup (E i)] [∀ i, NormedSpace ℝ (E i)]
  (p q : ℝ≥0∞) [Fact (1 ≤ p)] [Fact (1 ≤ q)] [p.HolderConjugate q]

/-- The real duality pairing induced by evaluation in each summand. -/
noncomputable def lpDualPairing :
    lp (fun i ↦ StrongDual ℝ (E i)) q →L[ℝ] StrongDual ℝ (lp E p) :=
  lp.dualPairing q p (fun i ↦ ContinuousLinearMap.id ℝ (StrongDual ℝ (E i)))
    (K := 1) (fun _ ↦ norm_id_le)

/-- The pairing sums the values of a family of functionals on a family of vectors. -/
theorem lpDualPairing_apply (u : lp (fun i ↦ StrongDual ℝ (E i)) q) (x : lp E p) :
    lpDualPairing E p q u x = ∑' i, u i (x i) :=
  rfl

/-- Restricting the canonical pairing to a summand recovers the corresponding functional. -/
@[simp]
theorem lpDualPairing_comp_single [DecidableEq ι] (u : lp (fun i ↦ StrongDual ℝ (E i)) q) (i : ι) :
    (lpDualPairing E p q u).comp (lp.singleContinuousLinearMap ℝ E p i) = u i := by
  refine ContinuousLinearMap.ext fun x ↦ ?_
  rw [comp_apply, lp.singleContinuousLinearMap_apply, lpDualPairing_apply, tsum_eq_single i]
  · rw [lp.single_apply_self]
  · intro j hji
    rw [lp.single_apply_ne p i x hji, map_zero]

variable {E p}

private theorem exists_lpDual [DecidableEq ι] (hp : p ≠ ∞) (f : StrongDual ℝ (lp E p)) :
    ∃ u : lp (fun i ↦ StrongDual ℝ (E i)) q,
      (∀ i, f.comp (lp.singleContinuousLinearMap ℝ E p i) = u i) ∧ ‖u‖ ≤ ‖f‖ := by
  let L (i : ι) := f.comp (lp.singleContinuousLinearMap ℝ E p i)
  by_cases hq : q = ∞
  · subst q
    have hL (i : ι) : ‖L i‖ ≤ ‖f‖ := by
      refine opNorm_le_bound _ (norm_nonneg _) fun x ↦ ?_
      change ‖f (lp.single p i x)‖ ≤ ‖f‖ * ‖x‖
      simpa only [lp.norm_single (zero_lt_one.trans_le Fact.out)] using
        f.le_opNorm (lp.single (E := E) p i x)
    have hm : Memℓp L ∞ := memℓp_infty ⟨‖f‖, Set.forall_mem_range.mpr hL⟩
    exact ⟨⟨L, hm⟩, fun _ ↦ rfl, lp.norm_le_of_forall_le (norm_nonneg _) hL⟩
  · have hpq := ENNReal.HolderConjugate.toReal_of_ne_top hp hq
    have hL := lp_sum_norm_comp_single_le f hpq
    have hm : Memℓp L q := memℓp_gen' hL
    exact ⟨⟨L, hm⟩, fun _ ↦ rfl,
      lp.norm_le_of_forall_sum_le hpq.symm.pos (norm_nonneg _) hL⟩

/-- Every continuous linear functional on an ℓᵖ sum with p finite arises by pairing. -/
theorem lpDualPairing_surjective (hp : p ≠ ∞) : Function.Surjective (lpDualPairing E p q) := by
  classical
  intro f
  obtain ⟨u, hu, _⟩ := exists_lpDual q hp f
  refine ⟨u, lp.ext_continuousLinearMap hp fun i ↦ ?_⟩
  rw [lpDualPairing_comp_single, hu]

/-- The pairing preserves the norm of the family of functionals. -/
theorem norm_lpDualPairing (hp : p ≠ ∞) (u : lp (fun i ↦ StrongDual ℝ (E i)) q) :
    ‖lpDualPairing E p q u‖ = ‖u‖ := by
  classical
  apply le_antisymm
  · have h : ‖lpDualPairing E p q‖ ≤ 1 :=
      lp.norm_dualPairing (p := q) (q := p)
        (fun i ↦ ContinuousLinearMap.id ℝ (StrongDual ℝ (E i))) (K := 1) (fun _ ↦ norm_id_le)
    simpa only [one_mul] using (lpDualPairing E p q).le_of_opNorm_le h u
  · obtain ⟨v, hv, h⟩ := exists_lpDual q hp (lpDualPairing E p q u)
    have he : u = v := lp.ext <| funext fun i ↦
      (lpDualPairing_comp_single E p q u i).symm.trans (hv i)
    exact he.symm ▸ h

/-- Isometric duality for real ℓᵖ sums, including ℓ¹. -/
noncomputable def lpDualEquiv (hp : p ≠ ∞) :
    lp (fun i ↦ StrongDual ℝ (E i)) q ≃ₗᵢ[ℝ] StrongDual ℝ (lp E p) :=
  LinearIsometryEquiv.ofSurjective
    { (lpDualPairing E p q).toLinearMap with norm_map' := norm_lpDualPairing q hp }
    (lpDualPairing_surjective q hp)

/-- Evaluation of the duality isometry. -/
theorem lpDualEquiv_apply (hp : p ≠ ∞) (u : lp (fun i ↦ StrongDual ℝ (E i)) q) (x : lp E p) :
    lpDualEquiv q hp u x = ∑' i, u i (x i) :=
  rfl

/-- Evaluation of the inverse isometry at one index. -/
theorem lpDualEquiv_symm_apply [DecidableEq ι] (hp : p ≠ ∞) (f : StrongDual ℝ (lp E p)) (i : ι) :
    (lpDualEquiv q hp).symm f i = f.comp (lp.singleContinuousLinearMap ℝ E p i) := by
  obtain ⟨u, rfl⟩ := (lpDualEquiv (E := E) q hp).surjective f
  rw [LinearIsometryEquiv.symm_apply_apply]
  exact (lpDualPairing_comp_single E p q u i).symm

end TopologyByExample.Banach
