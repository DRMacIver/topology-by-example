/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.SingularHomologySubdivision
public import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic

/-!
# A relative cocycle on the standard four-simplex

Evaluation on a relative cycle is unchanged by subdivision. In particular a
relative cocycle of value one cannot have a relative primitive on small simplices.
We work with the affine chain homotopy directly.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.Gap

open Convexity

/-- Coefficients for the obstruction. -/
abbrev Bit := ZMod 2

/-- Standard four-simplex. -/
abbrev Domain := StdSimplex ℝ (Fin 5)

/-- An affine simplex of dimension n inside the standard four-simplex. -/
abbrev Plot (n : ℕ) := Fin (n + 1) → Domain

/-- The ordered vertices. -/
def corners : Plot 4 := StdSimplex.single

/-- The i-th face inclusion. -/
def facet (i : Fin 5) := affineSimplex (corners ∘ i.succAbove)

/-- A function of tuples vanishes on the boundary. -/
def Relative {n : ℕ} (c : Plot n → Bit) : Prop :=
  ∀ (i : Fin 5) (w : Fin (n + 1) → StdSimplex ℝ (Fin 4)), c (facet i ∘ w) = 0

/-- Coboundary of a cochain with coefficients modulo two. -/
def diff {n : ℕ} (c : Plot n → Bit) (w : Plot (n + 1)) : Bit :=
  ∑ i : Fin (n + 2), c (w ∘ i.succAbove)

private abbrev Chain := AffineChain Bit 4

private def eval {n : ℕ} (c : Plot n → Bit) : Chain n →ₗ[Bit] Bit :=
  Finsupp.lsum Bit fun w ↦ LinearMap.smulRight (LinearMap.id (R := Bit)) (c w)

private theorem eval_single {n : ℕ} (c : Plot n → Bit) (w : Plot n) (r : Bit) :
    eval c (Finsupp.single w r) = r * c w := by
  simp [eval]

private theorem eval_bd {n : ℕ} (c : Plot n → Bit) (z : Chain (n + 1)) :
    eval c (affineBoundary Bit 4 n z) = eval (diff c) z := by
  induction z using Finsupp.induction_linear with
  | zero => simp
  | add _ _ hx hy => simp only [map_add, hx, hy]
  | single w r =>
    have e : (-1 : Bit) = 1 := by decide
    simp only [affineBoundary_single, e, one_pow, one_smul, map_sum, eval_single, diff,
      Finset.mul_sum]

private theorem eval_face {n : ℕ} {c : Plot n → Bit} (hc : Relative c) (i : Fin 5)
    (z : AffineChain Bit 3 n) :
    eval c (pushAff Bit (corners ∘ i.succAbove) n z) = 0 := by
  induction z using Finsupp.induction_linear with
  | zero => simp
  | add _ _ hx hy => simp only [map_add, hx, hy, add_zero]
  | single w r =>
    rw [pushAff_single, eval_single]
    exact mul_eq_zero_of_right _ (hc i w)

private def stage (k : ℕ) : Chain 4 := (sdAff Bit 4 4 ^ k) (Finsupp.single corners 1)

private theorem stage_bd (k : ℕ) :
    ∃ z : AffineChain Bit 3 3, affineBoundary Bit 4 3 (stage k) =
      ∑ i : Fin 5, pushAff Bit (corners ∘ i.succAbove) 3 z := by
  induction k with
  | zero =>
    refine ⟨Finsupp.single StdSimplex.single 1, ?_⟩
    have e : (-1 : Bit) = 1 := by decide
    simp only [stage, pow_zero, one_apply_eq_self, affineBoundary_single, e, one_pow, one_smul,
      pushAff_single, affineSimplex_single]
  | succ k ih =>
    obtain ⟨z, hz⟩ := ih
    have hs : stage (k + 1) = sdAff Bit 4 4 (stage k) := by
      rw [stage, pow_succ']
      rfl
    refine ⟨sdAff Bit 3 3 z, ?_⟩
    rw [hs, ← LinearMap.comp_apply, affineBoundary_comp_sdAff, LinearMap.comp_apply, hz, map_sum]
    exact Finset.sum_congr rfl fun i _ ↦
      (LinearMap.congr_fun (pushAff_comp_sdAff Bit (corners ∘ i.succAbove) 3) z).symm

private theorem stage_value {c : Plot 4 → Bit} (hc : Relative c) (hd : ∀ w, diff c w = 0)
    (k : ℕ) : eval c (stage k) = c corners := by
  induction k with
  | zero => simp [stage, eval_single]
  | succ k ih =>
    have hs : stage (k + 1) = sdAff Bit 4 4 (stage k) := by
      rw [stage, pow_succ']
      rfl
    have h := LinearMap.congr_fun (homotopyAff_identity Bit 4 3) (stage k)
    simp only [LinearMap.add_apply, LinearMap.comp_apply, LinearMap.sub_apply,
      LinearMap.id_apply] at h
    obtain ⟨z, hz⟩ := stage_bd k
    have ht := congrArg (eval c) h
    rw [map_add, eval_bd, hz, map_sum, map_sum, map_sub, ← hs, ih] at ht
    have hh : eval (diff c) = 0 := by
      ext w
      simp [eval_single, hd]
    have he : ∀ i : Fin 5,
        eval c (homotopyAff Bit 4 3 (pushAff Bit (corners ∘ i.succAbove) 3 z)) = 0 := by
      intro i
      rw [← LinearMap.comp_apply (homotopyAff _ _ _), ← pushAff_comp_homotopyAff,
        LinearMap.comp_apply, eval_face hc]
    simp only [hh, LinearMap.zero_apply, he, Finset.sum_const_zero, add_zero] at ht
    exact (sub_eq_zero.mp ht.symm).symm

/-- A relative primitive on all sufficiently small simplices forces zero evaluation. -/
theorem vanish_of_small {c : Plot 4 → Bit} {b : Plot 3 → Bit} (hc : Relative c)
    (hd : ∀ w, diff c w = 0) (hb : Relative b) {ε : ℝ} (hε : 0 < ε)
    (h : ∀ w : Plot 4, HasMesh w ε → diff b w = c w) : c corners = 0 := by
  obtain ⟨k, hk⟩ := exists_pow_lt_of_lt_one hε (show (4 : ℝ) / (4 + 1) < 1 by norm_num)
  have hstd : HasMesh corners 1 := by
    intro i j
    rw [simplexDist_le_iff zero_le_one]
    intro l
    simp only [corners, StdSimplex.single, Finsupp.single_apply]
    split_ifs <;> norm_num
  have hmesh : ∀ w ∈ (stage k).support, HasMesh w ε := by
    intro w hw i j
    have hm := sdAff_pow_support_mesh Bit 4 4 k corners w hw 1 zero_le_one hstd i j
    exact hm.trans (by simpa using hk.le)
  have he : eval (diff b) (stage k) = eval c (stage k) := by
    suffices ∀ z : Chain 4, (∀ w ∈ z.support, HasMesh w ε) → eval (diff b) z = eval c z from
      this _ hmesh
    intro z hz
    conv_lhs => rw [← Finsupp.sum_single z]
    conv_rhs => rw [← Finsupp.sum_single z]
    rw [Finsupp.sum, map_sum, map_sum]
    refine Finset.sum_congr rfl fun w hw ↦ ?_
    rw [eval_single, eval_single, h _ (hz w hw)]
  obtain ⟨z, hz⟩ := stage_bd k
  rw [← stage_value hc hd k, ← he, ← eval_bd, hz, map_sum]
  exact Finset.sum_eq_zero fun i _ ↦ eval_face hb _ _

end TopologyByExample.OpenProblems.Resolved.Gap
