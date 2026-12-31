/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWHopf
import Mathlib.Tactic.TypeStar

/-!
# Finite-dimensionality from bounded cap length

Filter the representatives of homology by the length of iterated left
and right caps by functionals killing the unit. Each stage is finite
dimensional provided finitely many coordinates detect primitive elements.
Indeed, the reduced diagonal of an element of the next stage has rows and
columns supported on the finite set of simplices from the previous stage.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes.Hopf.Split

-- The coefficient field varies between applications, so there is no global instance.
set_option linter.concreteInstances false

variable [Coefficients]

universe u

variable {X : Type u} [TopologicalSpace X] [HSpace X] (s : Split X)

/-- Homology representatives annihilated by all strings of the specified
length of left and right caps with functionals vanishing on the unit. -/
def capLevel : ℕ → Submodule 𝕜 (V (SX X))
  | 0 => ⊥
  | n + 1 =>
    { carrier := {x | s.P x = x ∧ ∀ u : V (SX X) →ₗ[𝕜] 𝕜, u s.U = 0 →
        cap u (s.com.app x) ∈ capLevel n ∧ capR u (s.com.app x) ∈ capLevel n}
      zero_mem' := by simp
      add_mem' := by
        rintro x y ⟨hx, h⟩ ⟨hy, h'⟩
        refine ⟨by rw [map_add, hx, hy], fun u hu ↦ ?_⟩
        simp only [map_add]
        exact ⟨Submodule.add_mem _ (h u hu).1 (h' u hu).1,
          Submodule.add_mem _ (h u hu).2 (h' u hu).2⟩
      smul_mem' := by
        rintro a x ⟨hx, h⟩
        refine ⟨by rw [map_smul, hx], fun u hu ↦ ?_⟩
        simp only [map_smul]
        exact ⟨Submodule.smul_mem _ a (h u hu).1, Submodule.smul_mem _ a (h u hu).2⟩ }

theorem mem_capLevel_succ {n : ℕ} {x : V (SX X)} :
    x ∈ s.capLevel (n + 1) ↔ s.P x = x ∧ ∀ u : V (SX X) →ₗ[𝕜] 𝕜, u s.U = 0 →
      cap u (s.com.app x) ∈ s.capLevel n ∧ capR u (s.com.app x) ∈ s.capLevel n :=
  Iff.rfl

/-- A fixed finite set of coordinates detects all primitive elements. -/
def DetectsPrimitives (T : Finset (SX X)) : Prop :=
  ∀ z, s.P z = z → s.com.app z = tens z s.U + tens s.U z →
    (∀ i ∈ T, z i = 0) → z = 0

omit [HSpace X] in
theorem finite_support_of_submodule {I : Type*} (A : Submodule 𝕜 (V I))
    [Module.Finite 𝕜 A] : ∃ T : Finset I, ∀ x ∈ A, ∀ i ∉ T, x i = 0 := by
  classical
  obtain ⟨B, hB⟩ := Submodule.FG.of_finite (N := A)
  let T := B.biUnion Finsupp.support
  have hs : A ≤ Finsupp.supported 𝕜 𝕜 (T : Set I) := by
    rw [← hB, Submodule.span_le]
    exact fun x hx ↦ (Finsupp.mem_supported 𝕜 _).mpr fun _ hi ↦
      Finset.mem_biUnion.mpr ⟨x, hx, hi⟩
  exact ⟨T, fun x hx i hi ↦ Finsupp.notMem_support_iff.mp
    fun h ↦ hi ((Finsupp.mem_supported 𝕜 _).mp (hs hx) h)⟩

omit [HSpace X] in
private theorem tens_eval {I J : Type*} (x : V I) (y : V J) (i : I) (j : J) :
    tens x y (i, j) = x i * y j := by
  classical
  induction x using lin with
  | zero => simp
  | add _ _ h g => simp [h, g, add_mul]
  | smul r _ h => simp [h, mul_assoc]
  | basis a =>
    induction y using lin with
    | zero => simp
    | add _ _ h g => simp [h, g, mul_add]
    | smul r _ h => simp [h, mul_left_comm]
    | basis b =>
      rw [tens_e]
      by_cases ha : a = i <;> by_cases hb : b = j <;>
        simp [e, ha, hb]

private def reduced : V (SX X) →ₗ[𝕜] V (SX X × SX X) :=
  s.com.app - tens s.U - tens.flip s.U

private def dual (i : SX X) : V (SX X) →ₗ[𝕜] 𝕜 :=
  Finsupp.lapply i - s.U i • aug (sing X).g

private theorem dual_unit (i : SX X) : s.dual i s.U = 0 := by
  have he : aug (sing X).g s.U = 1 := (s.aug_P _).trans aug_one
  rw [dual, LinearMap.sub_apply, Finsupp.lapply_apply, LinearMap.smul_apply, he,
    smul_eq_mul, mul_one, sub_self]

private theorem row (i j : SX X) (w : V (SX X × SX X)) :
    cap (s.dual i) w j = w (i, j) - s.U i * cap (aug (sing X).g) w j := by
  induction w using lin with
  | zero => simp
  | add _ _ h g => simp only [map_add, Finsupp.add_apply, h, g, mul_add]; abel
  | smul r _ h => simp [h, mul_sub, mul_left_comm]
  | basis p =>
    obtain ⟨a, b⟩ := p
    rw [← tens_e, tens_eval, cap_tens, cap_tens]
    simp only [dual, LinearMap.sub_apply, Finsupp.lapply_apply, LinearMap.smul_apply,
      Finsupp.smul_apply, smul_eq_mul, sub_mul, mul_assoc]

private theorem column (i j : SX X) (w : V (SX X × SX X)) :
    capR (s.dual j) w i = w (i, j) - s.U j * capR (aug (sing X).g) w i := by
  induction w using lin with
  | zero => simp
  | add _ _ h g => simp only [map_add, Finsupp.add_apply, h, g, mul_add]; abel
  | smul r _ h => simp [h, mul_sub, mul_left_comm]
  | basis p =>
    obtain ⟨a, b⟩ := p
    rw [← tens_e, tens_eval, capR_tens, capR_tens]
    simp only [dual, LinearMap.sub_apply, Finsupp.lapply_apply, LinearMap.smul_apply,
      Finsupp.smul_apply, smul_eq_mul, sub_mul, mul_assoc, mul_comm ((e b) j)]

private theorem detected {n : ℕ} {S T : Finset (SX X)} (hT : s.DetectsPrimitives T)
    (hu : ∀ i ∉ S, s.U i = 0)
    (hs : ∀ x ∈ s.capLevel n, ∀ i ∉ S, x i = 0)
    {x} (hx : x ∈ s.capLevel (n + 1)) (hz : ∀ i ∈ T, x i = 0)
    (hw : ∀ i ∈ S, ∀ j ∈ S, s.reduced x (i, j) = 0) : x = 0 := by
  obtain ⟨hp, hh⟩ := (s.mem_capLevel_succ).mp hx
  apply hT x hp _ hz
  have h : s.reduced x = 0 := by
    ext ⟨i, j⟩
    by_cases hi : i ∈ S
    · by_cases hj : j ∈ S
      · exact hw i hi j hj
      have he := hs _ (hh _ (s.dual_unit i)).1 j hj
      rw [s.row, s.second_com hp] at he
      simp [reduced, tens_eval, hu j hj, he]
    have he := hs _ (hh _ (s.dual_unit j)).2 i hi
    rw [s.column, s.first_com hp] at he
    simp [reduced, tens_eval, hu i hi, mul_comm (x i), he]
  rw [reduced, LinearMap.sub_apply, LinearMap.sub_apply, LinearMap.flip_apply,
    sub_eq_zero, sub_eq_iff_eq_add] at h
  exact h

/-- Every finite cap level is finite-dimensional when the primitives
are detected by a fixed finite set of coordinates. -/
theorem capLevel_finite {T : Finset (SX X)} (hT : s.DetectsPrimitives T) (n : ℕ) :
    Module.Finite 𝕜 (s.capLevel n) := by
  classical
  induction n with
  | zero => rw [capLevel]; infer_instance
  | succ n ih =>
    obtain ⟨R, hr⟩ := finite_support_of_submodule (s.capLevel n)
    let S := R ∪ s.U.support
    have hu (i) (hi : i ∉ S) : s.U i = 0 :=
      Finsupp.notMem_support_iff.mp fun h ↦ hi (Finset.mem_union_right _ h)
    have hs (x) (hx : x ∈ s.capLevel n) (i) (hi : i ∉ S) : x i = 0 :=
      hr x hx i fun h ↦ hi (Finset.mem_union_left _ h)
    let f : s.capLevel (n + 1) →ₗ[𝕜] (T → 𝕜) × (S × S → 𝕜) :=
      ((LinearMap.pi fun i : T ↦ Finsupp.lapply i.val).prod
        (LinearMap.pi fun ij : S × S ↦ (Finsupp.lapply (ij.1.val, ij.2.val)).comp
          s.reduced)).comp (s.capLevel (n + 1)).subtype
    refine Module.Finite.of_injective f (injective_iff_map_eq_zero _ |>.mpr ?_)
    intro x hx
    exact Subtype.ext (s.detected hT hu hs x.property
      (fun i hi ↦ congrFun (congrArg Prod.fst hx) ⟨i, hi⟩)
      (fun i hi j hj ↦ congrFun (congrArg Prod.snd hx) (⟨i, hi⟩, ⟨j, hj⟩)))

end TopologyByExample.CWComplexes.Hopf.Split
