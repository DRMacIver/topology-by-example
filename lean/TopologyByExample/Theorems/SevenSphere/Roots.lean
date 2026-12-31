/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Algebra.Lie.Weights.RootSystem
public import Mathlib.Basic.Complex.Basic
import Mathlib.Algebra.Lie.CartanExists
import Mathlib.Algebra.Lie.BaseChange
import Mathlib.Algebra.Lie.TraceForm
import Mathlib.LinearAlgebra.BilinearForm.TensorProduct
import Mathlib.LinearAlgebra.Matrix.BilinearForm
import Mathlib.LinearAlgebra.TensorProduct.Tower
import Mathlib.Analysis.Complex.Polynomial.Basic

/-!
# There is no Lie algebra of dimension seven with nondegenerate Killing form

Let `L` be a complex Lie algebra with nondegenerate Killing form, let `r` be its rank and let `n`
be the number of its roots. The dimension of `L` is `r + n`, the number `n` is even, the roots span
a space of dimension `r`, so that `n ≥ 2 * r`, and `n = 2` if `r = 1`. It follows that the dimension
is not `7`. By extension of scalars the same holds for real Lie algebras.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster. Codex (OpenAI's AI model) adapted it under the direction of David R. MacIver.
-/

public section

open Module LieAlgebra LieAlgebra.IsKilling LieModule TensorProduct

namespace TopologyByExample.SevenSphere

section Finset

variable {V : Type*} [AddCommGroup V] [Module ℂ V] {S : Finset V}

theorem ne_neg {x : V} (hx : x ≠ 0) : x ≠ -x := fun h ↦ hx (by
  have h1 : (2 : ℂ) • x = 0 := by rw [two_smul]; nth_rewrite 2 [h]; exact add_neg_cancel x
  exact (smul_eq_zero.1 h1).resolve_left two_ne_zero)

theorem even_card (hn : ∀ x ∈ S, -x ∈ S) (h0 : (0 : V) ∉ S) : Even S.card := by
  classical
  have h : ∑ _x ∈ S, (1 : ZMod 2) = 0 :=
    Finset.sum_involution (fun x _ ↦ -x) (fun _ _ ↦ by decide)
      (fun x hx _ h ↦ ne_neg (fun h1 ↦ h0 (h1 ▸ hx)) h.symm) hn fun x _ ↦ neg_neg x
  rw [Finset.sum_const, nsmul_eq_mul, mul_one, ZMod.natCast_eq_zero_iff] at h
  exact even_iff_two_dvd.2 h

theorem two_mul_le_card (hn : ∀ x ∈ S, -x ∈ S)
    (hs : Submodule.span ℂ (S : Set V) = ⊤) : 2 * finrank ℂ V ≤ S.card := by
  classical
  obtain ⟨B, hB, hsp, hli⟩ := exists_linearIndependent ℂ (S : Set V)
  have hfin : B.Finite := S.finite_toSet.subset hB
  let T := hfin.toFinset
  have hT : (T : Set V) = B := hfin.coe_toFinset
  have hcard : T.card = finrank ℂ V := by
    have h1 : finrank ℂ (Submodule.span ℂ (T : Set V)) = T.card :=
      finrank_span_finset_eq_card (by rw [hT]; exact hli)
    rw [← h1, hT, hsp, hs, finrank_top]
  have hdisj : Disjoint T (T.image fun x ↦ -x) := by
    refine Finset.disjoint_left.2 fun x hx hx' ↦ ?_
    obtain ⟨y, hy, rfl⟩ := Finset.mem_image.1 hx'
    have hx1 : -y ∈ B := hT ▸ hx
    have hy1 : y ∈ B := hT ▸ hy
    have hy0 : y ≠ 0 := hli.ne_zero ⟨y, hy1⟩
    have h2 : LinearIndependent ℂ ![y, -y] := by
      have h3 := hli.comp ![⟨y, hy1⟩, ⟨-y, hx1⟩] (by
        intro i j hij
        fin_cases i <;> fin_cases j
        · rfl
        · exact absurd (congrArg Subtype.val hij) (ne_neg hy0)
        · exact absurd (congrArg Subtype.val hij).symm (ne_neg hy0)
        · rfl)
      convert h3 using 1
      ext i
      fin_cases i <;> rfl
    have h4 := (LinearIndependent.pair_iff.1 h2 1 1 (by simp)).1
    exact one_ne_zero h4
  have hsub : T ∪ T.image (fun x ↦ -x) ⊆ S := by
    refine Finset.union_subset (fun x hx ↦ hB (hT ▸ hx)) fun x hx ↦ ?_
    obtain ⟨y, hy, rfl⟩ := Finset.mem_image.1 hx
    exact hn y (hB (hT ▸ hy))
  have h := Finset.card_le_card hsub
  rw [Finset.card_union_of_disjoint hdisj, Finset.card_image_of_injective _ neg_injective,
    hcard] at h
  omega

end Finset

section Complex

variable {L : Type*} [LieRing L] [LieAlgebra ℂ L] [FiniteDimensional ℂ L] [IsKilling ℂ L]
  (H : LieSubalgebra ℂ L) [H.IsCartanSubalgebra]

theorem finrank_eq : finrank ℂ L = finrank ℂ H + H.root.card := by
  classical
  have h1 : DirectSum.IsInternal fun χ : Weight ℂ H L ↦ (genWeightSpace L χ).toSubmodule := by
    rw [DirectSum.isInternal_submodule_iff_iSupIndep_and_iSup_eq_top]
    refine ⟨LieSubmodule.iSupIndep_toSubmodule.2 (iSupIndep_genWeightSpace' ℂ H L), ?_⟩
    rw [← LieSubmodule.iSup_toSubmodule, iSup_genWeightSpace_eq_top' ℂ H L]
    rfl
  have h2 := (LinearEquiv.ofBijective (DirectSum.coeLinearMap _) h1).finrank_eq
  rw [finrank_directSum] at h2
  have h0 : finrank ℂ (genWeightSpace L (0 : H → ℂ)).toSubmodule = finrank ℂ H := by
    have h3 := rootSpace_zero_eq ℂ L H
    change finrank ℂ (rootSpace H (0 : H → ℂ)).toSubmodule = _
    rw [h3]
    rfl
  have hz : ∑ χ : Weight ℂ H L with ¬ χ.IsNonZero,
      finrank ℂ (genWeightSpace L χ).toSubmodule = finrank ℂ H := by
    by_cases h : ∃ χ : Weight ℂ H L, χ.IsZero
    · obtain ⟨χ, hχ⟩ := h
      have h4 : (Finset.univ.filter fun χ : Weight ℂ H L ↦ ¬ χ.IsNonZero) = {χ} := by
        ext ψ
        simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_singleton,
          Weight.IsNonZero, not_not]
        refine ⟨fun hψ ↦ DFunLike.coe_injective (hψ.trans hχ.symm), fun hψ ↦ hψ ▸ hχ⟩
      rw [h4, Finset.sum_singleton, ← h0]
      have h5 : (χ : H → ℂ) = 0 := hχ
      rw [h5]
    · push Not at h
      rw [Finset.sum_eq_zero fun χ hχ ↦ absurd (h χ) (Finset.mem_filter.1 hχ).2, ← h0]
      by_contra hne
      have h6 : genWeightSpace L (0 : H → ℂ) ≠ ⊥ := fun hb ↦ hne (by rw [hb]; simp)
      exact h ⟨0, h6⟩ rfl
  have hr : ∑ χ : Weight ℂ H L with χ.IsNonZero,
      finrank ℂ (genWeightSpace L χ).toSubmodule = H.root.card := by
    rw [Finset.card_eq_sum_ones]
    exact Finset.sum_congr rfl fun χ hχ ↦
      finrank_rootSpace_eq_one χ (Finset.mem_filter.1 hχ).2
  rw [← h2, ← Finset.sum_filter_add_sum_filter_not Finset.univ
    (fun χ : Weight ℂ H L ↦ χ.IsNonZero), hz, hr, add_comm]

/-- A complex Lie algebra with nondegenerate Killing form does not have dimension seven. -/
theorem finrank_ne_seven_complex : finrank ℂ L ≠ 7 := by
  classical
  intro h7
  obtain ⟨H, hH⟩ : ∃ H : LieSubalgebra ℂ L, H.IsCartanSubalgebra := by
    obtain ⟨x, hx⟩ := LieAlgebra.exists_isCartanSubalgebra_engel ℂ L
    exact ⟨_, hx⟩
  have hinj : Function.Injective (Weight.toLinear ℂ H L) := fun α β h ↦
    DFunLike.coe_injective (congrArg (fun f : Dual ℂ H ↦ (f : H → ℂ)) h)
  let S : Finset (Dual ℂ H) := H.root.image (Weight.toLinear ℂ H L)
  have hcard : S.card = H.root.card := Finset.card_image_of_injective _ hinj
  have hspan : Submodule.span ℂ (S : Set (Dual ℂ H)) = ⊤ := by
    rw [← span_weight_isNonZero_eq_top ℂ L H]
    congr 1
    ext x
    simp [S]
  have hneg : ∀ x ∈ S, -x ∈ S := by
    intro x hx
    obtain ⟨α, hα, rfl⟩ := Finset.mem_image.1 hx
    refine Finset.mem_image.2 ⟨-α, ?_, Weight.toLinear_neg⟩
    exact Finset.mem_filter.2 ⟨Finset.mem_univ _, (Finset.mem_filter.1 hα).2.neg⟩
  have h0 : (0 : Dual ℂ H) ∉ S := by
    intro hx
    obtain ⟨α, hα, h⟩ := Finset.mem_image.1 hx
    exact (Finset.mem_filter.1 hα).2 (congrArg (fun f : Dual ℂ H ↦ (f : H → ℂ)) h)
  have h1 := finrank_eq H
  obtain ⟨k, hk⟩ := even_card hneg h0
  have h2 := two_mul_le_card hneg hspan
  rw [Subspace.dual_finrank_eq] at h2
  have hr : finrank ℂ H = 1 := by omega
  have hc : 2 < S.card := by omega
  have hd : finrank ℂ (Dual ℂ H) = 1 := by rw [Subspace.dual_finrank_eq, hr]
  obtain ⟨x, hx⟩ : S.Nonempty := Finset.card_pos.1 (by omega)
  obtain ⟨α, hα, rfl⟩ := Finset.mem_image.1 hx
  have hsub : S ⊆ {-Weight.toLinear ℂ H L α, Weight.toLinear ℂ H L α} := by
    intro y hy
    obtain ⟨β, hβ, rfl⟩ := Finset.mem_image.1 hy
    obtain ⟨c, hc⟩ := (finrank_eq_one_iff_of_ne_zero' _ fun h ↦ h0 (h ▸ hx)).1 hd
      (Weight.toLinear ℂ H L β)
    have h3 : (β : H → ℂ) = c • (α : H → ℂ) :=
      (congrArg (fun f : Dual ℂ H ↦ (f : H → ℂ)) hc).symm
    rcases eq_neg_or_eq_of_eq_smul α β (Finset.mem_filter.1 hβ).2 c h3 with h | h
    · rw [h, Weight.toLinear_neg]
      exact Finset.mem_insert_self _ _
    · rw [h]
      exact Finset.mem_insert_of_mem (Finset.mem_singleton_self _)
  have h4 := (Finset.card_le_card hsub).trans Finset.card_le_two
  omega

end Complex

/-- A real Lie algebra with nondegenerate Killing form does not have dimension seven. -/
theorem finrank_ne_seven {L : Type*} [LieRing L] [LieAlgebra ℝ L] [FiniteDimensional ℝ L]
    (h : (killingForm ℝ L).Nondegenerate) : finrank ℝ L ≠ 7 := by
  classical
  have hk : IsKilling ℂ (ℂ ⊗[ℝ] L) := by
    let b := finBasis ℝ L
    let c := b.baseChange ℂ
    have h1 : LinearMap.BilinForm.toMatrix c (killingForm ℂ (ℂ ⊗[ℝ] L)) =
        (LinearMap.BilinForm.toMatrix b (killingForm ℝ L)).map (algebraMap ℝ ℂ) := by
      ext i j
      rw [LinearMap.BilinForm.toMatrix_apply, Matrix.map_apply,
        LinearMap.BilinForm.toMatrix_apply, Basis.baseChange_apply, Basis.baseChange_apply]
      have h2 : killingForm ℂ (ℂ ⊗[ℝ] L) = (killingForm ℝ L).baseChange ℂ :=
        LieModule.traceForm_baseChange ℝ L L ℂ
      rw [h2]
      simp [Algebra.algebraMap_eq_smul_one]
    have h3 : (killingForm ℂ (ℂ ⊗[ℝ] L)).Nondegenerate := by
      rw [LinearMap.BilinForm.nondegenerate_iff_det_ne_zero c, h1]
      have h4 := (LinearMap.BilinForm.nondegenerate_iff_det_ne_zero b).1 h
      rw [← RingHom.mapMatrix_apply, ← RingHom.map_det]
      exact (map_ne_zero _).2 h4
    refine ⟨?_⟩
    refine (LieSubmodule.eq_bot_iff _).2 fun x hx ↦ h3.1 x fun y ↦ ?_
    rw [LieModule.traceForm_comm]
    exact (LieIdeal.mem_killingCompl ℂ (ℂ ⊗[ℝ] L) ⊤).1 hx y trivial
  rw [← finrank_baseChange (R := ℂ) (S := ℝ) (M' := L)]
  exact finrank_ne_seven_complex

end TopologyByExample.SevenSphere
