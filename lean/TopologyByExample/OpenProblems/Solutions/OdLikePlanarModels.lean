/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
public import TopologyByExample.OpenProblems.Opit2Ch18To37
/-!
# Models of simple triods and four-ods

Explicit homeomorphisms relate the planar models to the finite coordinate-axis models.
They identify the four-od instance of Lewis’s hierarchy with the Cook–Ingram–Lelek question.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

public noncomputable section

open Set Function TopologicalSpace
open TopologyByExample.OpenProblems
open Opit1GeneralContinuaAlgCp Opit2Ch18To37
namespace TopologyByExample.OpenProblems.Solutions.OdLike

namespace Od3

private abbrev K := ↥Opit1GeneralContinuaAlgCp.simpleTriodSet
private abbrev S := SimpleModSpace 3

private def signedArm (p : ℝ × ℝ) : Fin 3 → ℝ :=
  ![p.1, -p.1, p.2]

private lemma arm_le (p : K) (i : Fin 3) : signedArm p i ≤ 1 := by
  rcases p.property with h | h
  all_goals fin_cases i <;> simp [signedArm] <;> grind

private def arm (p : K) (i : Fin 3) : unitInterval :=
  ⟨max (signedArm p i) 0, le_max_right _ _, max_le (arm_le p i) zero_le_one⟩

private lemma arm_cont (i : Fin 3) : Continuous (fun p : K ↦ arm p i) := by
  apply Continuous.subtype_mk
  fin_cases i <;> dsimp [signedArm] <;> fun_prop

private def encode (p : K) : S :=
  ⟨arm p, by
    intro i j hi hj
    have hpos (k : Fin 3) (hk : arm p k ≠ 0) : 0 < signedArm p k := by
      contrapose! hk
      exact Subtype.ext (max_eq_right hk)
    have hi' := hpos i hi
    have hj' := hpos j hj
    rcases p.property with h | h
    all_goals fin_cases i <;> fin_cases j <;> simp_all [signedArm] <;> grind⟩

private def coords (a : S) : ℝ × ℝ :=
  ((a.val 0 : ℝ) - a.val 1, (a.val 2 : ℝ))

private lemma sparse (a : S) (i j : Fin 3) (h : i ≠ j) :
    (a.val i : ℝ) = 0 ∨ (a.val j : ℝ) = 0 := by
  by_contra! hn
  exact h (a.property i j (fun h ↦ hn.1 (congrArg Subtype.val h))
    (fun h ↦ hn.2 (congrArg Subtype.val h)))

private lemma decode_mem (a : S) : coords a ∈ Opit1GeneralContinuaAlgCp.simpleTriodSet := by
  change (_ ∧ _ ∧ _) ∨ (_ ∧ _ ∧ _) ∨ (_ ∧ _ ∧ _)
  dsimp [coords]
  have hb0 := (a.val 0).property
  have hb1 := (a.val 1).property
  have hs01 := sparse a 0 1 (by decide)
  have hb2 := (a.val 2).property
  have hs02 := sparse a 0 2 (by decide)
  have hs12 := sparse a 1 2 (by decide)
  grind

private def decode (a : S) : K := ⟨coords a, decode_mem a⟩

private lemma encode_decode (a : S) : encode (decode a) = a := by
  apply Subtype.ext
  funext i
  apply Subtype.ext
  have hb0 := (a.val 0).property
  have hb1 := (a.val 1).property
  have hs01 := sparse a 0 1 (by decide)
  have hb2 := (a.val 2).property
  have hs02 := sparse a 0 2 (by decide)
  have hs12 := sparse a 1 2 (by decide)
  fin_cases i <;> simp [encode, arm, signedArm, decode, coords, max_def] <;> grind

private lemma decode_encode (p : K) : decode (encode p) = p := by
  apply Subtype.ext
  apply Prod.ext
  all_goals
    rcases p.property with h | h
    all_goals simp [decode, coords, encode, arm, signedArm, max_def]; grind

/-- The planar model of the simple 3-od is homeomorphic to the coordinate-axis model. -/
def planarEquiv : ↥Opit1GeneralContinuaAlgCp.simpleTriodSet ≃ₜ SimpleModSpace 3 where
  toFun := encode
  invFun := decode
  left_inv := decode_encode
  right_inv := encode_decode
  continuous_toFun := (continuous_pi (fun i ↦ arm_cont i)).subtype_mk _
  continuous_invFun := by
    apply Continuous.subtype_mk
    unfold coords
    have h (i : Fin 3) : Continuous (fun a : S ↦ (a.val i : ℝ)) :=
      continuous_subtypeVal.comp ((continuous_apply i).comp continuous_subtypeVal)
    exact (h 0 |>.sub (h 1)).prodMk (h 2)

end Od3

namespace Od4

private abbrev K := ↥Opit1GeneralContinuaAlgCp.simpleFourOdSet
private abbrev S := SimpleModSpace 4

private def signedArm (p : ℝ × ℝ) : Fin 4 → ℝ :=
  ![p.1, -p.1, p.2, -p.2]

private lemma arm_le (p : K) (i : Fin 4) : signedArm p i ≤ 1 := by
  rcases p.property with h | h
  all_goals fin_cases i <;> simp [signedArm] <;> grind

private def arm (p : K) (i : Fin 4) : unitInterval :=
  ⟨max (signedArm p i) 0, le_max_right _ _, max_le (arm_le p i) zero_le_one⟩

private lemma arm_cont (i : Fin 4) : Continuous (fun p : K ↦ arm p i) := by
  apply Continuous.subtype_mk
  fin_cases i <;> dsimp [signedArm] <;> fun_prop

private def encode (p : K) : S :=
  ⟨arm p, by
    intro i j hi hj
    have hpos (k : Fin 4) (hk : arm p k ≠ 0) : 0 < signedArm p k := by
      contrapose! hk
      exact Subtype.ext (max_eq_right hk)
    have hi' := hpos i hi
    have hj' := hpos j hj
    rcases p.property with h | h
    all_goals fin_cases i <;> fin_cases j <;> simp_all [signedArm] <;> grind⟩

private def coords (a : S) : ℝ × ℝ :=
  ((a.val 0 : ℝ) - a.val 1, (a.val 2 : ℝ) - a.val 3)

private lemma sparse (a : S) (i j : Fin 4) (h : i ≠ j) :
    (a.val i : ℝ) = 0 ∨ (a.val j : ℝ) = 0 := by
  by_contra! hn
  exact h (a.property i j (fun h ↦ hn.1 (congrArg Subtype.val h))
    (fun h ↦ hn.2 (congrArg Subtype.val h)))

private lemma decode_mem (a : S) : coords a ∈ Opit1GeneralContinuaAlgCp.simpleFourOdSet := by
  change (_ ∧ _ ∧ _) ∨ (_ ∧ _ ∧ _)
  dsimp [coords]
  have hb0 := (a.val 0).property
  have hb1 := (a.val 1).property
  have hs01 := sparse a 0 1 (by decide)
  have hb2 := (a.val 2).property
  have hs02 := sparse a 0 2 (by decide)
  have hs12 := sparse a 1 2 (by decide)
  have hb3 := (a.val 3).property
  have hs03 := sparse a 0 3 (by decide)
  have hs13 := sparse a 1 3 (by decide)
  have hs23 := sparse a 2 3 (by decide)
  grind

private def decode (a : S) : K := ⟨coords a, decode_mem a⟩

private lemma encode_decode (a : S) : encode (decode a) = a := by
  apply Subtype.ext
  funext i
  apply Subtype.ext
  have hb0 := (a.val 0).property
  have hb1 := (a.val 1).property
  have hs01 := sparse a 0 1 (by decide)
  have hb2 := (a.val 2).property
  have hs02 := sparse a 0 2 (by decide)
  have hs12 := sparse a 1 2 (by decide)
  have hb3 := (a.val 3).property
  have hs03 := sparse a 0 3 (by decide)
  have hs13 := sparse a 1 3 (by decide)
  have hs23 := sparse a 2 3 (by decide)
  fin_cases i <;> simp [encode, arm, signedArm, decode, coords, max_def] <;> grind

private lemma decode_encode (p : K) : decode (encode p) = p := by
  apply Subtype.ext
  apply Prod.ext
  all_goals
    rcases p.property with h | h
    all_goals simp [decode, coords, encode, arm, signedArm, max_def]; grind

/-- The planar model of the simple 4-od is homeomorphic to the coordinate-axis model. -/
def planarEquiv : ↥Opit1GeneralContinuaAlgCp.simpleFourOdSet ≃ₜ SimpleModSpace 4 where
  toFun := encode
  invFun := decode
  left_inv := decode_encode
  right_inv := encode_decode
  continuous_toFun := (continuous_pi (fun i ↦ arm_cont i)).subtype_mk _
  continuous_invFun := by
    apply Continuous.subtype_mk
    unfold coords
    have h (i : Fin 4) : Continuous (fun a : S ↦ (a.val i : ℝ)) :=
      continuous_subtypeVal.comp ((continuous_apply i).comp continuous_subtypeVal)
    exact (h 0 |>.sub (h 1)).prodMk ((h 2).sub (h 3))

end Od4

/-- Composing with a target homeomorphism preserves the fibers of each approximating map. -/
theorem kLike_congr {A B X : Type} [TopologicalSpace A] [TopologicalSpace B] [MetricSpace X]
    (e : A ≃ₜ B) (h : IsKLikeContinuum A X) : IsKLikeContinuum B X := by
  refine ⟨h.1, fun ε hε ↦ ?_⟩
  obtain ⟨f, hf, hsur, hd⟩ := h.2 ε hε
  refine ⟨e ∘ f, e.continuous.comp hf, e.surjective.comp hsur, fun b x y hx hy ↦ ?_⟩
  exact hd (f x) x y rfl (e.injective (hy.trans hx.symm))

/-- The fourth level of the simple-od hierarchy gives the Cook–Ingram–Lelek example. -/
theorem hierarchy_implies_four_triod :
    LewisAtriodicNOdLikeHierarchy → CookIngramLelekAtriodicSimpleFourOdNotTriodLike := by
  intro h
  obtain ⟨X, m, ha, h4, h3⟩ := h 3 (by decide)
  exact ⟨X, m, ha, kLike_congr Od4.planarEquiv.symm h4, fun h ↦ h3 (kLike_congr Od3.planarEquiv h)⟩
assert_standard_axioms hierarchy_implies_four_triod
end TopologyByExample.OpenProblems.Solutions.OdLike
