/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWHopfCompatibility
public import TopologyByExample.Theorems.CWHopfUnit

/-!
# Primitivity in the first nonvanishing positive degree

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes.Hopf

-- The coefficient field varies between applications, so there is no global instance.
set_option linter.concreteInstances false

variable [Coefficients]

universe u

open Convexity

namespace Split
variable {X : Type u} [TopologicalSpace X] [HSpace X] (s : Split X)

/-- Representative of the unit in degree zero. -/
def U : V (SX X) := s.P one

theorem U_mem : s.U ∈ G (sing X).g 0 := s.retraction.R.g one_mem

theorem mul_U_left (x : V (SX X)) (h : s.P x = x) : s.mul.app (tens s.U x) = x := by
  have hz : (tensor (sing X) (sing X)).d (tens one x) = 0 := by
    rw [d_tens, d_one, s.cycle h]
    simp
  have ht : s.mul.app (tens one x) =
      s.mul.app ((tmap s.retraction.R s.retraction.R).app (tens one x)) :=
    through (μ X) (s.retraction.tensor s.retraction) s.retraction hz
  rw [tmap_tens] at ht
  change s.mul.app (tens one x) = s.mul.app (tens s.U (s.P x)) at ht
  rw [h] at ht
  exact ht.symm.trans (unit_left s x h)

theorem mul_U_right (x : V (SX X)) (h : s.P x = x) : s.mul.app (tens x s.U) = x := by
  have hz : (tensor (sing X) (sing X)).d (tens x one) = 0 := by
    rw [d_tens, s.cycle h, d_one]
    simp
  have ht : s.mul.app (tens x one) =
      s.mul.app ((tmap s.retraction.R s.retraction.R).app (tens x one)) :=
    through (μ X) (s.retraction.tensor s.retraction) s.retraction hz
  rw [tmap_tens] at ht
  change s.mul.app (tens x one) = s.mul.app (tens (s.P x) s.U) at ht
  rw [h] at ht
  exact ht.symm.trans (unit_right s x h)

variable [PathConnectedSpace X]

theorem vertex_eq (i : SX X) (hi : (sing X).g i = 0) : s.P (e i) = s.U := by
  obtain ⟨n, t⟩ := i
  change n = 0 at hi
  subst n
  obtain ⟨γ⟩ := PathConnectedSpace.joined (HSpace.e : X) (t (.single 0))
  have h0 : (pathToSimplex γ).comp (stdFaceMap (0 : Fin 2)) = t := by
    ext x
    have hx : x = .single 0 := Subsingleton.elim x _
    subst x
    simp [stdFaceMap, pathToSimplex, StdSimplex.map_single]
  have h1 : (pathToSimplex γ).comp (stdFaceMap (1 : Fin 2)) = constSimplex 0 HSpace.e := by
    ext x
    have hx : x = .single 0 := Subsingleton.elim x _
    subst x
    simp [stdFaceMap, pathToSimplex, constSimplex, StdSimplex.map_single]
  have hp := s.kills (incl X 1 (Finsupp.single (pathToSimplex γ) 1))
  rw [d_incl, concreteBoundary_single, Fin.sum_univ_two] at hp
  simp only [h0, h1, Fin.val_zero, pow_zero, one_smul, Fin.val_one, pow_one,
    neg_smul, ← sub_eq_add_neg, map_sub, sub_eq_zero] at hp
  change s.P (incl X 0 (e t)) = s.P (incl X 0 (e (constSimplex 0 HSpace.e))) at hp
  rw [incl_e, incl_e] at hp
  exact hp

omit [HSpace X] [PathConnectedSpace X] in
theorem PP_tens (x y) : s.PP.app (tens x y) = tens (s.P x) (s.P y) :=
  tmap_tens _ _ _ _

omit [HSpace X] [PathConnectedSpace X] in
theorem P_mem {n x} (h : x ∈ G (sing X).g n) : s.P x ∈ G (sing X).g n :=
  s.retraction.R.g h

/-- Only the two end bidegrees can contribute to the diagonal in least positive degree. -/
theorem primitive {m : ℕ} (hm : 0 < m)
    (hl : ∀ n, 0 < n → n < m → ∀ x ∈ G (sing X).g n, s.P x = 0)
    {z} (hz : z ∈ G (sing X).g m) (hp : s.P z = z) :
    s.com.app z = tens z s.U + tens s.U z := by
  let a := aug (sing X).g
  have hsplit (w) (hw : w ∈ G (tensor (sing X) (sing X)).g m) :
      s.PP.app w = tens (capR a (s.PP.app w)) s.U + tens s.U (cap a (s.PP.app w)) := by
    refine glin hw (by simp) (fun _ _ ha hb ↦ ?_) (fun r x hx ↦ ?_) (fun p h ↦ ?_)
    · simp only [map_add, LinearMap.add_apply]
      rw [add_add_add_comm]
      exact congrArg₂ (· + ·) ha hb
    · rw [map_smul, map_smul, map_smul, map_smul, map_smul, LinearMap.smul_apply, ← smul_add]
      exact congrArg (r • ·) hx
    obtain ⟨i, j⟩ := p
    change (sing X).g i + (sing X).g j = m at h
    rw [← tens_e, PP_tens, capR_tens, cap_tens]
    dsimp only [a]
    rw [s.aug_P, s.aug_P, aug_e, aug_e]
    by_cases hi : (sing X).g i = 0
    · have hj : (sing X).g j ≠ 0 := by omega
      rw [ite_eq_right hj, ite_eq_left hi, s.vertex_eq i hi]
      simp
    by_cases hj : (sing X).g j = 0
    · rw [ite_eq_right hi, ite_eq_left hj, s.vertex_eq j hj]
      simp
    rw [ite_eq_right hi, ite_eq_right hj,
      hl ((sing X).g i) (by omega) (by omega) _ (e_mem (sing X).g i)]
    simp
  have hs := hsplit _ ((δ X).g hz)
  change s.com.app z = tens (capR a (s.com.app z)) s.U + tens s.U (cap a (s.com.app z)) at hs
  rw [s.first_com hp, s.second_com hp] at hs
  exact hs

end Split

end TopologyByExample.CWComplexes.Hopf
