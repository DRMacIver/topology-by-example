/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.RigidOperatorsBlocks
public import Mathlib.Analysis.Normed.Operator.Fredholm.Open
import Mathlib.Analysis.LocallyConvex.HahnBanach

/-!
# Parity of the index on two columns

A version of Koszmider's obstruction (Studia Math. 212, 2012, Lemma 6.1)
using stability of the index in an operator norm neighborhood.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Filter Topology Module
open scoped BoundedContinuousFunction ZeroAtInfty

namespace TopologyByExample.OpenProblems.Resolved.Koszmider

private theorem double_even (M : Type) [AddCommGroup M] [Module ℝ M]
    [FiniteDimensional ℝ (M × M)] : Even (finrank ℝ (M × M)) := by
  have : FiniteDimensional ℝ M := FiniteDimensional.of_injective (LinearMap.inl ℝ M M)
    (fun _ _ h ↦ congrArg Prod.fst h)
  rw [finrank_prod]
  exact ⟨_, rfl⟩

private theorem index_double (A : Z →L[ℝ] Z) (h : (A.prodMap A).IsFredholm) :
    Even (A.prodMap A).index := by
  let a := A.toLinearMap
  let V := LinearMap.range a
  change Even (a.prodMap a).index
  have hk : FiniteDimensional ℝ (LinearMap.ker (a.prodMap a)) := h.finite_ker
  have hc : FiniteDimensional ℝ (Pair ⧸ LinearMap.range (a.prodMap a)) := by
    have := h.finite_coker
    exact inferInstanceAs (FiniteDimensional ℝ (Pair ⧸ (A.prodMap A).range))
  rw [LinearMap.ker_prodMap] at hk
  rw [LinearMap.range_prodMap] at hc
  let q := V.mkQ.prodMap V.mkQ
  have he : LinearMap.ker q = V.prod V := by simp [q, LinearMap.ker_prodMap]
  have hs : Function.Surjective q := by
    rintro ⟨x, y⟩
    obtain ⟨u, rfl⟩ := V.mkQ_surjective x
    obtain ⟨v, rfl⟩ := V.mkQ_surjective y
    exact ⟨(u, v), rfl⟩
  have e : (Pair ⧸ V.prod V) ≃ₗ[ℝ] (Z ⧸ V) × (Z ⧸ V) := by
    rw [← he]
    exact q.quotKerEquivOfSurjective hs
  let d := (LinearMap.ker a).prodEquiv (LinearMap.ker a)
  have := Module.Finite.equiv d
  have := Module.Finite.equiv e
  rw [LinearMap.index_eq_finrank_sub, LinearMap.ker_prodMap, LinearMap.range_prodMap,
    d.finrank_eq, e.finrank_eq]
  obtain ⟨k, hk'⟩ := double_even (LinearMap.ker a)
  obtain ⟨l, hl'⟩ := double_even (Z ⧸ V)
  exact ⟨(k : ℤ) - l, by omega⟩

/-- Remove the same prefix from both columns. -/
def trim (N : ℕ) : Pair →L[ℝ] Pair := (cut N).prodMap (cut N)

private theorem trim_idem (N : ℕ) (x : Pair) : trim N (trim N x) = trim N x := by
  ext n <;> by_cases h : N ≤ n <;> simp [trim, h]

private theorem trim_fred (N : ℕ) : (trim N).IsFredholm ∧ (trim N).index = 0 := by
  have hi : IsIdempotentElem (trim N) := ContinuousLinearMap.ext (trim_idem N)
  let u : (trim N).ker →ₗ[ℝ] (Fin N → ℝ × ℝ) :=
    { toFun := fun x i ↦ (x.val.1 i.val, x.val.2 i.val)
      map_add' := fun _ _ ↦ rfl
      map_smul' := fun _ _ ↦ rfl }
  have hu : Function.Injective u := by
    refine (injective_iff_map_eq_zero _).mpr fun x hx ↦ Subtype.ext ?_
    have hh : trim N x.val = 0 := x.property
    have h1 (n : ℕ) : (x.val.1 n, x.val.2 n) = (0, 0) := by
      by_cases h : n < N
      · exact congrFun hx ⟨n, h⟩
      simpa [trim, le_of_not_gt h] using
        congrArg (fun y : Pair ↦ (y.1 n, y.2 n)) hh
    exact Prod.ext (ZeroAtInftyContinuousMap.ext fun n ↦ congrArg Prod.fst (h1 n))
      (ZeroAtInftyContinuousMap.ext fun n ↦ congrArg Prod.snd (h1 n))
  have hf := (ContinuousLinearMap.IsIdempotentElem.isFredholm_iff hi).mpr
    (FiniteDimensional.of_injective u hu)
  have h := hf.index_comp hf
  rw [show trim N ∘L trim N = trim N from ContinuousLinearMap.ext (trim_idem N)] at h
  exact ⟨hf, by omega⟩

/-- Bounded extension to all bounded sequences with values still null. -/
def Extends (f : Z →L[ℝ] Z) : Prop :=
  ∃ H : (ℕ →ᵇ ℝ) →L[ℝ] Z, ∀ x : Z, H x.toBCF = f x

/-- The two off-diagonal entries and the discrepancy on the diagonal admit extensions. -/
theorem index_even (U : Pair →L[ℝ] Pair) (hf : U.IsFredholm)
    (hb : Extends ((ContinuousLinearMap.fst ℝ Z Z) ∘L U ∘L ContinuousLinearMap.inr ℝ Z Z))
    (hc : Extends ((ContinuousLinearMap.snd ℝ Z Z) ∘L U ∘L ContinuousLinearMap.inl ℝ Z Z))
    (hd : Extends ((ContinuousLinearMap.fst ℝ Z Z - ContinuousLinearMap.snd ℝ Z Z) ∘L
      U ∘L (ContinuousLinearMap.id ℝ Z).prod (ContinuousLinearMap.id ℝ Z))) :
    Even U.index := by
  let A := ContinuousLinearMap.fst ℝ Z Z ∘L U ∘L ContinuousLinearMap.inl ℝ Z Z
  let B := ContinuousLinearMap.fst ℝ Z Z ∘L U ∘L ContinuousLinearMap.inr ℝ Z Z
  let C := ContinuousLinearMap.snd ℝ Z Z ∘L U ∘L ContinuousLinearMap.inl ℝ Z Z
  let D := ContinuousLinearMap.snd ℝ Z Z ∘L U ∘L ContinuousLinearMap.inr ℝ Z Z
  have he : Extends (D - A) := by
    obtain ⟨b, h1⟩ := hb
    obtain ⟨c, h2⟩ := hc
    obtain ⟨d, h3⟩ := hd
    refine ⟨b - c - d, fun x ↦ ?_⟩
    simp only [sub_apply, h1, h2, h3]
    change (U (0, x)).1 - (U (x, 0)).2 - ((U (x, x)).1 - (U (x, x)).2) =
      (U (0, x)).2 - (U (x, 0)).1
    rw [show U (x, x) = U (x, 0) + U (0, x) by rw [← map_add]; simp]
    simp only [Prod.fst_add, Prod.snd_add]
    abel
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.mp
    (hf.eventually_nhds.and hf.eventually_nhds_index_eq)
  have δ : 0 < ε / 3 := by positivity
  obtain ⟨b, h1⟩ := hb
  obtain ⟨c, h2⟩ := hc
  obtain ⟨d, h3⟩ := he
  obtain ⟨N, hB, hC, hD⟩ := ((small_square B b h1 δ).and
    ((small_square C c h2 δ).and (small_square (D - A) d h3 δ))).exists
  let P := trim N
  let R := P ∘L (U - A.prodMap A) ∘L P
  have hR : ‖R‖ ≤ ε / 3 + ε / 3 := by
    refine ContinuousLinearMap.opNorm_le_bound _ (by positivity) fun x ↦ ?_
    rw [add_mul]
    have aux (F : Z →L[ℝ] Z) (h : ‖cut N ∘L F ∘L cut N‖ ≤ ε / 3) (y : Z)
        (hy : ‖y‖ ≤ ‖x‖) : ‖cut N (F (cut N y))‖ ≤ ε / 3 * ‖x‖ :=
      ((cut N ∘L F ∘L cut N).le_opNorm y).trans (mul_le_mul h hy (norm_nonneg _) δ.le)
    have eq : R x = (cut N (B (cut N x.2)),
        cut N (C (cut N x.1)) + cut N ((D - A) (cut N x.2))) := by
      let y := cut N x.1
      let z := cut N x.2
      change (cut N ((U (y, z)).1 - (U (y, 0)).1), cut N ((U (y, z)).2 - (U (z, 0)).1)) =
        (cut N (U (0, z)).1, cut N (U (y, 0)).2 + cut N ((U (0, z)).2 - (U (z, 0)).1))
      rw [show U (y, z) = U (y, 0) + U (0, z) by rw [← map_add]; simp]
      simp [add_sub_assoc]
    rw [eq, Prod.norm_def]
    exact max_le ((aux B hB x.2 (norm_snd_le x)).trans (le_add_of_nonneg_right
      (by positivity))) ((norm_add_le _ _).trans (add_le_add
        (aux C hC x.1 (norm_fst_le x)) (aux (D - A) hD x.2 (norm_snd_le x))))
  obtain ⟨hF, hidx⟩ := hball (show U - R ∈ Metric.ball U ε by
    rw [Metric.mem_ball, dist_eq_norm, sub_right_comm, sub_self, zero_sub, norm_neg]
    linarith)
  obtain ⟨hp, hi⟩ := trim_fred N
  have heq : P ∘L (U - R) ∘L P = (cut N ∘L A ∘L cut N).prodMap (cut N ∘L A ∘L cut N) := by
    have hh (x : Pair) : P (P x) = P x := trim_idem N x
    apply ContinuousLinearMap.ext
    intro x
    change P (U (P x) - P (U (P (P x)) - A.prodMap A (P (P x)))) = _
    rw [hh, map_sub, hh, map_sub, sub_sub_cancel]
    rfl
  have h := hp.index_comp (hF.comp hp)
  have h' := hp.comp (hF.comp hp)
  change (P ∘L (U - R) ∘L P).index = _ at h
  rw [heq, hF.index_comp hp, hi, hidx, add_zero, zero_add] at h
  rw [← h]
  exact index_double _ (heq ▸ h' : ((cut N ∘L A ∘L cut N).prodMap
    (cut N ∘L A ∘L cut N)).IsFredholm)

end TopologyByExample.OpenProblems.Resolved.Koszmider
