/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Kunneth.Cross

/-!
# Projection to representative cycles

A splitting of each singular complex gives a projection from the
tensor complex onto cycles. On pairs of ordinary chains its value
is an elementary tensor of chosen representatives.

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

variable (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y]
  [∀ n, Module.Projective 𝕜 (SingularHomology 𝕜 X n)]
  [∀ n, Module.Projective 𝕜 (SingularHomology 𝕜 Y n)]

/-- A splitting with the canonical projection on cycles. -/
def splitting : Split X := (Splitting.split X).choose

theorem splitting_apply (n : ℕ) (z : Z X n) :
    (splitting X).p n z.val = q X n z :=
  (Splitting.split X).choose_spec n z

/-- A linear choice of representatives. -/
def representative (n : ℕ) : SingularHomology 𝕜 X n →ₗ[𝕜] Z X n :=
  ((splitting X).i n).codRestrict _ fun x ↦ by
    cases n with
    | zero => exact cycle_zero X _
    | succ n => exact (cycle X n _).mpr ((splitting X).di n x)

theorem class_representative (n : ℕ) (x : SingularHomology 𝕜 X n) :
    q X n (representative X n x) = x := by
  rw [← splitting_apply]
  exact (splitting X).pi n x

/-- A linear choice of representatives in total chains. -/
def totalRepresentative (n : ℕ) : SingularHomology 𝕜 X n →ₗ[𝕜] Cycles (sing X) :=
  (includeCycle X n).comp (representative X n)

theorem cross_representative (i j : ℕ) (x : SingularHomology 𝕜 X i)
    (y : SingularHomology 𝕜 Y j) :
    tensorClass X Y (i + j) (totalRepresentative X i x) (totalRepresentative Y j y) =
      gradedCross X Y i j x y := by
  have h := gradedCross_apply X Y i j (representative X i x) (representative Y j y)
  rw [class_representative, class_representative] at h
  exact h.symm

/-- Retraction on the tensor complex. -/
def projection : Retraction (tensor (sing X) (sing Y)) :=
  (splitting X).retraction.tensor (splitting Y).retraction

/-- Project arbitrary tensor chains to cycles. -/
def project : V (SX X × SX Y) →ₗ[𝕜] Cycles (tensor (sing X) (sing Y)) :=
  (projection X Y).R.app.codRestrict _ (projection X Y).closed

theorem project_tens (i j : ℕ) (x : ConcreteChain 𝕜 X i) (y : ConcreteChain 𝕜 Y j) :
    project X Y (tens (incl X i x) (incl Y j y)) =
      tensorCycle (totalRepresentative X i ((splitting X).p i x))
        (totalRepresentative Y j ((splitting Y).p j y)) := by
  apply Subtype.ext
  change (tmap (splitting X).retraction.R (splitting Y).retraction.R).app _ = _
  rw [tmap_tens, Split.retraction_incl, Split.retraction_incl]
  rfl

theorem project_representative (i j : ℕ) (x : SingularHomology 𝕜 X i)
    (y : SingularHomology 𝕜 Y j) :
    project X Y (tensorCycle (totalRepresentative X i x) (totalRepresentative Y j y)).val =
      tensorCycle (totalRepresentative X i x) (totalRepresentative Y j y) := by
  have h := project_tens X Y i j ((splitting X).i i x) ((splitting Y).i j y)
  rw [Split.pi, Split.pi] at h
  exact h

theorem project_boundary (z : V (SX X × SX Y)) :
    project X Y ((tensor (sing X) (sing Y)).d z) = 0 := by
  apply Subtype.ext
  exact ((projection X Y).R.d z).symm.trans ((projection X Y).closed z)

end TopologyByExample.Kunneth
