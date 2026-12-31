/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWHopfProducts
public import TopologyByExample.Theorems.CWHopfProjection
import TopologyByExample.Theorems.TinyBundle041

/-!
# Tensoring retractions onto homology

The homotopy first projects the left factor and then projects the right factor,
with the sign dictated by the degree in the left factor.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes.Hopf

-- The coefficient ring varies between applications, so there is no global instance.
set_option linter.concreteInstances false

variable [ChainCoefficients]

universe u

namespace Retraction

variable {A B : Chains.{u}} (p : Retraction A) (q : Retraction B)

/-- Tensor homotopy, with the left factor projected in the second term. -/
def tensorH : V (A.B × B.B) →ₗ[𝕜] V (A.B × B.B) :=
  extend fun z ↦ tens (p.h (e z.1)) (e z.2) +
    tens (sign A (p.R.app (e z.1))) (q.h (e z.2))

theorem tensorH_tens (x : V A.B) (y : V B.B) :
    tensorH p q (tens x y) = tens (p.h x) y + tens (sign A (p.R.app x)) (q.h y) := by
  induction x using lin with
  | zero => simp only [map_zero, LinearMap.zero_apply, add_zero]
  | add a b ha hb => simp only [map_add, LinearMap.add_apply, ha, hb, add_add_add_comm]
  | smul r a ha => simp only [map_smul, LinearMap.smul_apply, ha, smul_add]
  | basis i =>
    induction y using lin with
    | zero => simp only [map_zero, add_zero]
    | add a b ha hb => simp only [map_add, ha, hb, add_add_add_comm]
    | smul r a ha => simp only [map_smul, ha, smul_add]
    | basis j => simp only [tensorH, tens_e, extend_e]

theorem tensorH_mem {n : ℕ} {x : V (A.B × B.B)} (hx : x ∈ G (tensor A B).g n) :
    tensorH p q x ∈ G (tensor A B).g (n + 1) := by
  refine glin hx (by simp only [map_zero, zero_mem]) (fun a b ha hb ↦ ?_) (fun r a ha ↦ ?_) ?_
  · rw [map_add]
    exact Submodule.add_mem _ ha hb
  · rw [map_smul]
    exact Submodule.smul_mem _ r ha
  rintro ⟨i, j⟩ (h : A.g i + B.g j = n)
  subst n
  rw [← tens_e, tensorH_tens, sign_mem A (p.R.g (e_mem _ _))]
  refine Submodule.add_mem _ ?_ ?_
  · rw [show A.g i + B.g j + 1 = A.g i + 1 + B.g j by omega]
    exact tens_mem A B (p.hg (e_mem _ _)) (e_mem _ _)
  exact tens_mem A B (n := A.g i) (m := B.g j + 1)
    (Submodule.smul_mem _ _ (p.R.g (e_mem _ _))) (q.hg (e_mem _ _))

theorem tensorH_d (x : V (A.B × B.B)) : (tensor A B).d (tensorH p q x) +
    tensorH p q ((tensor A B).d x) = x - (tmap p.R q.R).app x := by
  induction x using lin with
  | zero => simp only [map_zero, add_zero, sub_self]
  | add _ _ ha hb =>
    simp only [map_add]
    rw [add_add_add_comm, ha, hb]
    abel
  | smul _ _ ha => simp only [map_smul, ← smul_add, ha, smul_sub]
  | basis z =>
    obtain ⟨i, j⟩ := z
    have hh : sign A (p.h (e i)) = -p.h (sign A (e i)) := by
      rw [sign_mem A (p.hg (e_mem _ _)), sign_e, map_smul, pow_succ]
      simp only [mul_neg, mul_one, neg_smul]
    have hs : sign A (sign A (p.R.app (e i))) = p.R.app (e i) := by
      rw [sign_mem A (p.R.g (e_mem _ _)), map_smul, sign_mem A (p.R.g (e_mem _ _)),
        smul_smul, ← mul_pow]
      simp only [mul_neg, mul_one, neg_neg, one_pow, one_smul]
    have hz : A.d (sign A (p.R.app (e i))) = 0 := by
      rw [sign_mem A (p.R.g (e_mem _ _)), map_smul, p.closed, smul_zero]
    rw [← tens_e, tensorH_tens, map_add, d_tens, d_tens, d_tens, map_add,
      tensorH_tens, tensorH_tens, tmap_tens, hs, hz, hh, ← p.R.d, p.closed,
      ← p.R.sign_app, hs, eq_sub_of_add_eq (p.dh _), eq_sub_of_add_eq (q.dh _)]
    simp only [map_zero, LinearMap.zero_apply, map_neg, LinearMap.neg_apply,
      map_sub, LinearMap.sub_apply]
    abel

/-- Retraction of the tensor complex onto the tensor product of representative cycles. -/
def tensor : Retraction (Hopf.tensor A B) where
  R := tmap p.R q.R
  closed := by
    intro x
    induction x using lin with
    | zero => simp only [map_zero]
    | add a b ha hb => simp only [map_add, ha, hb, add_zero]
    | smul r a ha => simp only [map_smul, ha, smul_zero]
    | basis z =>
      obtain ⟨i, j⟩ := z
      rw [← tens_e, tmap_tens, d_tens, p.closed, q.closed]
      simp only [map_zero, LinearMap.zero_apply, add_zero]
  h := tensorH p q
  hg := tensorH_mem p q
  dh := tensorH_d p q

theorem collapse (idemp : ∀ y, p.R.app (p.R.app y) = p.R.app y)
    (ha : A.Acyclic) (a : A.B) (ha0 : A.g a = 0) (x : V A.B) :
    p.R.app x = aug A.g x • p.R.app (e a) := by
  have vanish {n : ℕ} {z : V A.B} (hz : z ∈ G A.g n) (hc : A.Cycle z) :
      p.R.app z = 0 := by
    obtain ⟨y, _, hy⟩ := ha n z hz hc
    rw [← hy, ← p.R.d, p.closed]
  induction x using lin with
  | zero => simp only [map_zero, zero_smul]
  | add a b ha hb => simp only [map_add, ha, hb, add_smul]
  | smul r a ha => simp only [map_smul, ha, smul_eq_mul, mul_smul]
  | basis i =>
    by_cases hi : A.g i = 0
    · have h := vanish (Submodule.sub_mem (G A.g 0)
        (hi ▸ e_mem A.g i) (ha0 ▸ e_mem A.g a))
        ⟨by rw [map_sub, A.dz i hi, A.dz a ha0, sub_zero], by simp [hi, ha0]⟩
      rw [map_sub, sub_eq_zero] at h
      simp only [h, aug_e, hi, ↓reduceIte, one_smul]
    have h := vanish (p.R.g (e_mem _ i)) ⟨p.closed _, by rw [p.R.a]; simp [hi]⟩
    rw [idemp] at h
    simp only [h, aug_e, hi, ↓reduceIte, zero_smul]

end Retraction

variable {X : Type u} [TopologicalSpace X]

theorem Split.idempotent (s : Split X) (y : V (SX X)) : s.P (s.P y) = s.P y := by
  induction y using lin with
  | zero => simp only [map_zero]
  | add _ _ ha hb => simp only [map_add, ha, hb]
  | smul _ _ ha => simp only [map_smul, ha]
  | basis z =>
    obtain ⟨n, t⟩ := z
    rw [← incl_e, s.P_incl, s.P_incl, s.pi]

private theorem projective_contractible (X : Type u) [TopologicalSpace X] [ContractibleSpace X]
    (n : ℕ) : Module.Projective 𝕜 (SingularHomology 𝕜 X n) := by
  cases n with
  | zero => exact Module.Projective.of_equiv' (singularHomologyZeroEquivFinsupp 𝕜 X).symm
  | succ n =>
    have : Subsingleton (SingularHomology 𝕜 X (n + 1)) :=
      contractible_singularHomology_subsingleton 𝕜 (Nat.succ_pos n)
    infer_instance

/-- The tensor complex on two contractible spaces has trivial reduced homology. -/
theorem tensor_sing_acyclic (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y]
    [ContractibleSpace X] [ContractibleSpace Y] : (tensor (sing X) (sing Y)).Acyclic := by
  have := projective_contractible X
  have := projective_contractible Y
  obtain ⟨p⟩ := exists_split X
  obtain ⟨q⟩ := exists_split Y
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  obtain ⟨y⟩ := (inferInstance : Nonempty Y)
  let a : SX X := ⟨0, ContinuousMap.const _ x⟩
  let b : SX Y := ⟨0, ContinuousMap.const _ y⟩
  let r := p.retraction.tensor q.retraction
  have he (z : V (SX X × SX Y)) : r.R.app z =
      aug (tensor (sing X) (sing Y)).g z • tens (p.P (e a)) (q.P (e b)) := by
    induction z using lin with
    | zero => simp only [map_zero, zero_smul]
    | add _ _ ha hb => simp only [map_add, ha, hb, add_smul]
    | smul _ _ ha => simp only [map_smul, ha, smul_eq_mul, mul_smul]
    | basis z =>
      obtain ⟨i, j⟩ := z
      change (tmap p.retraction.R q.retraction.R).app _ = _
      rw [← tens_e, tmap_tens, aug_tens,
        p.retraction.collapse p.idempotent (sing_acyclic X) a rfl,
        q.retraction.collapse q.idempotent (sing_acyclic Y) b rfl,
        map_smul, map_smul, LinearMap.smul_apply, smul_comm, mul_smul]
      rfl
  intro n z hz hc
  refine ⟨r.h z, r.hg hz, ?_⟩
  have h := r.dh z
  rw [hc.1, map_zero, add_zero, he, hc.2, zero_smul, sub_zero] at h
  exact h

end TopologyByExample.CWComplexes.Hopf
