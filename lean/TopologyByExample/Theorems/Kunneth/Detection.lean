/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Kunneth.Splitting
import Mathlib.LinearAlgebra.Isomorphisms

/-!
# Detecting products with tensor chains

Apply the inverse to the chain cross product and project to tensors
of representatives. The result depends only on the homology class.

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

section Descent

variable {M N P : Type*} [AddCommGroup M] [AddCommGroup N] [AddCommGroup P]
  [Module 𝕜 M] [Module 𝕜 N] [Module 𝕜 P]

private theorem descendMap (p : M →ₗ[𝕜] N) (hp : Surjective p) (f : M →ₗ[𝕜] P)
    (hf : ∀ x, p x = 0 → f x = 0) :
    ∃ g : N →ₗ[𝕜] P, ∀ x, g (p x) = f x := by
  have hk : LinearMap.ker p ≤ LinearMap.ker f := fun x ↦ hf x
  exact ⟨p.liftOfSurjective hp ⟨f, hk⟩, fun _ ↦ LinearMap.equivOfSurjective_apply hp hk⟩

end Descent

variable (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y]
  [∀ n, Module.Projective 𝕜 (SingularHomology 𝕜 X n)]
  [∀ n, Module.Projective 𝕜 (SingularHomology 𝕜 Y n)]

/-- Send a total cycle of the product to projected tensor chains. -/
def extractChain : V (SX (X × Y)) →ₗ[𝕜] Cycles (tensor (sing X) (sing Y)) :=
  (project X Y).comp (reverse X Y).app

theorem extractChain_boundary (w : V (SX (X × Y))) :
    extractChain X Y ((sing (X × Y)).d w) = 0 := by
  rw [extractChain, LinearMap.comp_apply, ← (reverse X Y).d, project_boundary]

/-- Restrict extraction to cycles of degree n. -/
def extractCycle (n : ℕ) : Z (X × Y) n →ₗ[𝕜] Cycles (tensor (sing X) (sing Y)) :=
  (extractChain X Y).comp ((incl (X × Y) n).comp (Z (X × Y) n).subtype)

theorem exists_extract (n : ℕ) :
    ∃ g : SingularHomology 𝕜 (X × Y) n →ₗ[𝕜] Cycles (tensor (sing X) (sing Y)),
      ∀ z, g (q (X × Y) n z) = extractCycle X Y n z := by
  refine descendMap (P := ↥(Cycles (tensor (sing X) (sing Y))))
    (q (X × Y) n) (onto (X × Y) n) (extractCycle X Y n) ?_
  intro z hz
  obtain ⟨w, hw⟩ := include_boundary _ n z hz
  change extractChain X Y (includeCycle (X × Y) n z).val = 0
  rw [← hw, extractChain_boundary]

/-- The projected tensor chain of a homology class. -/
def extract (n : ℕ) :
    SingularHomology 𝕜 (X × Y) n →ₗ[𝕜] Cycles (tensor (sing X) (sing Y)) :=
  (exists_extract X Y n).choose

theorem extract_read (n : ℕ) (z : Cycles (sing (X × Y))) (hz : z.val ∈ G (sing (X × Y)).g n) :
    extract X Y n (readClass _ n z) = extractChain X Y z.val := by
  change extract X Y n (q _ n (projectCycle _ n z)) = _
  rw [extract, (exists_extract X Y n).choose_spec]
  change extractChain X Y (includeCycle _ n (projectCycle _ n z)).val = _
  rw [include_project _ _ _ hz]

theorem extract_forward (z : Cycles (tensor (sing X) (sing Y))) :
    extractChain X Y ((forward X Y).app z.val) = project X Y z.val := by
  obtain ⟨w, hw⟩ := reverse_forward X Y (x := z.val) z.property
  have h := project_boundary X Y w
  rw [hw, map_sub, sub_eq_zero] at h
  exact h

theorem extract_cross (i j : ℕ) (x : SingularHomology 𝕜 X i) (y : SingularHomology 𝕜 Y j) :
    extract X Y (i + j) (gradedCross X Y i j x y) =
      tensorCycle (totalRepresentative X i x) (totalRepresentative Y j y) := by
  let z := tensorCycle (totalRepresentative X i x) (totalRepresentative Y j y)
  have hz : z.val ∈ G (tensor (sing X) (sing Y)).g (i + j) :=
    tens_mem _ _ (incl_mem _ _ ((splitting X).i i x)) (incl_mem _ _ ((splitting Y).i j y))
  rw [← cross_representative]
  change extract X Y (i + j) (readClass _ _ (cyclesMap (forward X Y) z)) = _
  rw [extract_read _ _ _ _ ((forward X Y).g hz)]
  exact (extract_forward X Y z).trans (project_representative X Y i j x y)

end TopologyByExample.Kunneth
