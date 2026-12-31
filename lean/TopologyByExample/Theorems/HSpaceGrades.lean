/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWHopf
import Mathlib.Tactic.TypeStar

/-!
# Homogeneous components of primitive representatives

The representative projection and the projected diagonal preserve
total degree. Thus each homogeneous component of a primitive chain
representative is again primitive.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes.Hopf.Split

-- The coefficient field varies between applications, so there is no global instance.
set_option linter.concreteInstances false

variable [Coefficients]

universe u

section

variable {I : Type*} (g : I → ℕ) (n : ℕ)

/-- Projection of a finitely supported vector onto one homogeneous component. -/
def part : Module.End 𝕜 (V I) :=
  extend fun i ↦ if g i = n then e i else 0

theorem part_mem (x : V I) : part g n x ∈ G g n := by
  induction x using lin with
  | zero => simp
  | add _ _ h k => rw [map_add]; exact Submodule.add_mem _ h k
  | smul r _ h => rw [map_smul]; exact Submodule.smul_mem _ _ h
  | basis i =>
    rw [part, extend_e]
    split
    · rename_i h
      rw [← h]
      exact e_mem _ _
    exact Submodule.zero_mem _

theorem part_coord (x : V I) (i : I) (hi : g i = n) : part g n x i = x i := by
  classical
  induction x using lin with
  | zero => simp
  | add _ _ h k => simp [h, k]
  | smul r _ h => simp [h]
  | basis j =>
    rw [part, extend_e]
    by_cases h : j = i
    · rw [h, ite_eq_left hi]
    split <;> simp [e, h]

theorem part_grade {m : ℕ} {x : V I} (h : x ∈ G g m) :
    part g n x = if m = n then x else 0 := by
  refine glin h (by simp) (fun _ _ ha hb ↦ ?_) (fun _ _ ha ↦ ?_) (fun i hi ↦ ?_)
  · rw [map_add, ha, hb]
    split <;> simp
  · rw [map_smul, ha]
    split <;> simp
  · rw [part, extend_e, hi]

end

private theorem part_map {A B : Chains.{u}} (f : Morphism A B) (n : ℕ) (x : V A.B) :
    f.app (part A.g n x) = part B.g n (f.app x) := by
  induction x using lin with
  | zero => simp
  | add _ _ h k => simp [h, k]
  | smul r _ h => simp [h]
  | basis i =>
    rw [part_grade _ _ (e_mem _ _), part_grade _ _ (f.g (e_mem _ _))]
    split <;> simp

variable {X : Type u} [TopologicalSpace X] [HSpace X] (s : Split X)

private theorem part_primitive_tensor (n : ℕ) (x : V (SX X)) :
    part (tensor (sing X) (sing X)).g n (tens x s.U + tens s.U x) =
      tens (part (sing X).g n x) s.U + tens s.U (part (sing X).g n x) := by
  induction x using lin with
  | zero => simp
  | add _ _ h k =>
    rw [map_add (tens (I := SX X) (J := SX X)), LinearMap.add_apply, map_add (tens s.U),
      add_add_add_comm, map_add, h, k]
    simp only [map_add, LinearMap.add_apply]
    abel
  | smul r _ h =>
    rw [map_smul (tens (I := SX X) (J := SX X)), LinearMap.smul_apply, map_smul (tens s.U),
      ← smul_add, map_smul, h]
    simp only [map_smul, LinearMap.smul_apply, smul_add]
  | basis i =>
    rw [map_add, part_grade _ _ (tens_mem _ _ (e_mem _ i) s.U_mem),
      part_grade _ _ (tens_mem _ _ s.U_mem (e_mem _ i)), part_grade _ _ (e_mem _ _),
      zero_add, add_zero]
    split <;> simp

/-- Primitive representatives decompose degree by degree. -/
theorem part_primitive {z} (hp : s.P z = z)
    (hz : s.com.app z = tens z s.U + tens s.U z) (n : ℕ) :
    s.P (part (sing X).g n z) = part (sing X).g n z ∧
    s.com.app (part (sing X).g n z) =
      tens (part (sing X).g n z) s.U + tens s.U (part (sing X).g n z) := by
  refine ⟨(part_map s.retraction.R n z).trans (congrArg (part (sing X).g n) hp), ?_⟩
  rw [part_map s.com, hz, s.part_primitive_tensor]

end TopologyByExample.CWComplexes.Hopf.Split
