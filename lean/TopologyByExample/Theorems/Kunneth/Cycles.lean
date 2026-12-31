/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWHopfProjection

/-!
# Homology classes of total cycles

The degree projection on total singular chains takes cycles to cycles
and boundaries to boundaries. It recovers the ordinary homology class in
that degree and vanishes on cycles of other degrees.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Function

namespace TopologyByExample.Kunneth

open CWComplexes.Hopf

universe u

set_option linter.concreteInstances false

variable [ChainCoefficients]

open CWComplexes.Hopf.Splitting

/-- Total cycles, including all degree-zero chains. -/
abbrev Cycles (A : Chains.{u}) := LinearMap.ker A.d

/-- Map cycles by a chain map. -/
def cyclesMap {A B : Chains.{u}} (f : Morphism A B) : Cycles A →ₗ[𝕜] Cycles B :=
  (f.app.comp (Cycles A).subtype).codRestrict _ fun z ↦ by
    rw [LinearMap.mem_ker]
    change B.d (f.app z.val) = 0
    rw [f.d, show A.d z.val = 0 from z.property, map_zero]

variable (X : Type u) [TopologicalSpace X]

theorem proj_d (n : ℕ) (z : V (SX X)) :
    proj X n ((sing X).d z) = concreteBoundary 𝕜 X n (proj X (n + 1) z) := by
  induction z using lin with
  | zero => simp only [map_zero]
  | add a b ha hb => simp only [map_add, ha, hb]
  | smul r a ha => simp only [map_smul, ha]
  | basis z =>
    rcases z with ⟨_ | m, s⟩
    · rw [← incl_e, (sing X).d_zero (incl_mem X _ _), map_zero, proj_ne X (by omega), map_zero]
    rw [← incl_e, d_incl]
    by_cases h : n = m
    · subst m
      rw [proj_incl, proj_incl]
    rw [proj_ne X h, proj_ne X (by omega), map_zero]

/-- Degree projection restricted to cycles. -/
def projectCycle (n : ℕ) : Cycles (sing X) →ₗ[𝕜] Z X n :=
  ((proj X n).comp (Cycles (sing X)).subtype).codRestrict _ fun z ↦ by
    cases n with
    | zero => exact cycle_zero X _
    | succ n =>
      apply (cycle X n _).mpr
      change concreteBoundary 𝕜 X n (proj X (n + 1) z.val) = 0
      rw [← proj_d, show (sing X).d z.val = 0 from z.property, map_zero]

/-- Inclusion of ordinary cycles as total cycles. -/
def includeCycle (n : ℕ) : Z X n →ₗ[𝕜] Cycles (sing X) :=
  ((incl X n).comp (Z X n).subtype).codRestrict _ fun z ↦ by
    rw [LinearMap.mem_ker]
    cases n with
    | zero => exact (sing X).d_zero (incl_mem X _ _)
    | succ n =>
      change (sing X).d (incl X (n + 1) z.val) = 0
      rw [d_incl, (cycle X n _).mp z.property, map_zero]

/-- Homology class of the degree n part of a total cycle. -/
def readClass (n : ℕ) : Cycles (sing X) →ₗ[𝕜] SingularHomology 𝕜 X n :=
  (q X n).comp (projectCycle X n)

theorem readClass_include (n : ℕ) (z : Z X n) :
    readClass X n (includeCycle X n z) = q X n z :=
  congrArg (q X n) (Subtype.ext (proj_incl X n z.val))

theorem include_project (n : ℕ) (z : Cycles (sing X)) (hz : z.val ∈ G (sing X).g n) :
    includeCycle X n (projectCycle X n z) = z :=
  Subtype.ext (incl_proj X n hz)

theorem readClass_zero (n : ℕ) (z : Cycles (sing X)) {w : V (SX X)}
    (hw : (sing X).d w = z.val) : readClass X n z = 0 := by
  apply (boundary X n (projectCycle X n z)).mpr
  exact ⟨proj X (n + 1) w, (proj_d X n w).symm.trans (congrArg (proj X n) hw)⟩

theorem readClass_congr (n : ℕ) (z z' : Cycles (sing X)) {w : V (SX X)}
    (hw : (sing X).d w = z.val - z'.val) : readClass X n z = readClass X n z' := by
  rw [← sub_eq_zero, ← map_sub]
  exact readClass_zero X n _ hw

theorem include_boundary (n : ℕ) (z : Z X n) (hz : q X n z = 0) :
    ∃ w, (sing X).d w = (includeCycle X n z).val := by
  obtain ⟨x, hx⟩ := (boundary X n z).mp hz
  exact ⟨incl X _ x, (d_incl X n x).trans (congrArg (incl X n) hx)⟩

end TopologyByExample.Kunneth
